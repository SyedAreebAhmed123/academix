import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../services/course_service.dart';

enum CourseListState { initial, loading, loaded, error }

class CourseController extends ChangeNotifier {
  final CourseService _courseService = CourseService();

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

  // Fetch course list from API
  Future<void> fetchCourses() async {
    _state = CourseListState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _courses = await _courseService.fetchCourses();
      _state = CourseListState.loaded;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _state = CourseListState.error;
    }
    notifyListeners();
  }

  // Add course (Create - POST)
  Future<bool> addCourse(String title, String description) async {
    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Create a temporary course model with default fields for styling.
      // The API returns the fields we post.
      final newCourse = CourseModel(
        title: title,
        description: description,
        schedule: "TBD",
        primaryColor: Colors.blue,
        icon: Icons.school_rounded,
      );

      final created = await _courseService.createCourse(newCourse);
      
      // Since JSONPlaceholder doesn't actually save the data but returns the created object,
      // we prepend the returned course to our local in-memory list for instant UI updates.
      _courses.insert(0, created);
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update course (Update - PUT)
  Future<bool> updateCourse(int id, String title, String description) async {
    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Find the existing course to preserve its styling (color, schedule, icon)
      final existingIndex = _courses.indexWhere((c) => c.id == id);
      if (existingIndex == -1) {
        throw Exception("Course with ID $id not found in memory.");
      }

      final existingCourse = _courses[existingIndex];
      final updatedCourse = existingCourse.copyWith(
        title: title,
        description: description,
      );

      final result = await _courseService.updateCourse(updatedCourse);
      
      // Update in local memory list
      _courses[existingIndex] = result.copyWith(
        // Keep the deterministic UI style parameters from local state, 
        // as the PUT request resets color/schedule/icon parameters
        schedule: existingCourse.schedule,
        primaryColor: existingCourse.primaryColor,
        icon: existingCourse.icon,
      );
      
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete course (Delete - DELETE)
  Future<bool> deleteCourse(int id) async {
    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _courseService.deleteCourse(id);
      
      // Remove from local memory list
      _courses.removeWhere((c) => c.id == id);
      _isActionLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isActionLoading = false;
      notifyListeners();
      return false;
    }
  }
}
