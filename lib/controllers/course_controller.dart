import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../repositories/course_repository.dart';

enum CourseListState { initial, loading, loaded, error }

class CourseController extends ChangeNotifier {
  final CourseRepository _courseRepository;

  CourseController(this._courseRepository);

  List<CourseModel> _courses = [];
  List<CourseModel> get courses => _courses;

  CourseListState _state = CourseListState.initial;
  CourseListState get state => _state;

  bool _isActionLoading = false;
  bool get isActionLoading => _isActionLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Clear any existing action errors
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Fetch course list from API (with local storage fallback via repo)
  Future<void> fetchCourses({bool isRefresh = false}) async {
    if (!isRefresh) {
      _state = CourseListState.loading;
      _errorMessage = null;
      notifyListeners();
    }

    try {
      _courses = await _courseRepository.getCourses();
      _state = CourseListState.loaded;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _state = CourseListState.error;
    }
    notifyListeners();
  }

  // Add course (Create - POST) - Optimistic
  Future<bool> addCourse(String title, String description) async {
    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Create optimistic course (generate temp negative ID for UI consistency)
    final optimisticId = -(_courses.length + 1);
    final optimisticCourse = CourseModel(
      id: optimisticId,
      title: title,
      description: description,
      schedule: "TBD",
      primaryColor: Colors.blue,
      icon: Icons.school_rounded,
    );

    // Optimistically update UI
    _courses.insert(0, optimisticCourse);
    await _courseRepository.syncLocalState(_courses); // Save optimistic state
    notifyListeners();

    try {
      final created = await _courseRepository.createCourse(optimisticCourse);
      
      // Replace optimistic course with actual created course
      final index = _courses.indexWhere((c) => c.id == optimisticId);
      if (index != -1) {
        _courses[index] = created;
      } else {
        _courses.insert(0, created);
      }
      await _courseRepository.syncLocalState(_courses);
      
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      // Rollback
      _courses.removeWhere((c) => c.id == optimisticId);
      await _courseRepository.syncLocalState(_courses);
      
      _errorMessage = 'Failed to add course: ${e.toString().replaceAll('Exception: ', '')}';
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update course (Update - PUT) - Optimistic
  Future<bool> updateCourse(int id, String title, String description) async {
    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    final existingIndex = _courses.indexWhere((c) => c.id == id);
    if (existingIndex == -1) {
      _errorMessage = "Course not found.";
      _isActionLoading = false;
      notifyListeners();
      return false;
    }

    final originalCourse = _courses[existingIndex];
    final optimisticCourse = originalCourse.copyWith(
      title: title,
      description: description,
    );

    // Optimistically update UI
    _courses[existingIndex] = optimisticCourse;
    await _courseRepository.syncLocalState(_courses);
    notifyListeners();

    try {
      final result = await _courseRepository.updateCourse(optimisticCourse);
      
      // Update with server result, maintaining deterministic styling
      _courses[existingIndex] = result.copyWith(
        schedule: originalCourse.schedule,
        primaryColor: originalCourse.primaryColor,
        icon: originalCourse.icon,
      );
      await _courseRepository.syncLocalState(_courses);
      
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      // Rollback
      _courses[existingIndex] = originalCourse;
      await _courseRepository.syncLocalState(_courses);
      
      _errorMessage = 'Failed to update course: ${e.toString().replaceAll('Exception: ', '')}';
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete course (Delete - DELETE) - Optimistic
  Future<bool> deleteCourse(int id) async {
    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    final existingIndex = _courses.indexWhere((c) => c.id == id);
    if (existingIndex == -1) return false;

    final courseToDelete = _courses[existingIndex];

    // Optimistically remove
    _courses.removeAt(existingIndex);
    await _courseRepository.syncLocalState(_courses);
    notifyListeners();

    try {
      await _courseRepository.deleteCourse(id);
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      // Rollback
      _courses.insert(existingIndex, courseToDelete);
      await _courseRepository.syncLocalState(_courses);
      
      _errorMessage = 'Failed to delete course: ${e.toString().replaceAll('Exception: ', '')}';
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }
}
