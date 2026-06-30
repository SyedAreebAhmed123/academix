import '../models/course_model.dart';
import '../services/course_service.dart';
import '../services/local_storage_service.dart';
import 'package:flutter/foundation.dart';

class CourseRepository {
  final CourseService _courseService;
  final LocalStorageService _localStorageService;

  CourseRepository(this._courseService, this._localStorageService);

  // Fetch from API, fallback to local storage
  Future<List<CourseModel>> getCourses() async {
    try {
      final courses = await _courseService.fetchCourses();
      // On success, cache them locally
      await _localStorageService.saveCourses(courses);
      return courses;
    } catch (e) {
      debugPrint("API fetch failed, falling back to local storage: $e");
      final localCourses = await _localStorageService.getCourses();
      if (localCourses != null && localCourses.isNotEmpty) {
        return localCourses;
      }
      // If we don't have local data either, throw the original error
      throw Exception("Unable to load courses. Please check your internet connection.");
    }
  }

  // Create course via API
  Future<CourseModel> createCourse(CourseModel course) async {
    return await _courseService.createCourse(course);
  }

  // Update course via API
  Future<CourseModel> updateCourse(CourseModel course) async {
    return await _courseService.updateCourse(course);
  }

  // Delete course via API
  Future<bool> deleteCourse(int id) async {
    return await _courseService.deleteCourse(id);
  }

  // Helper method to forcefully sync local storage state (used in optimistic updates)
  Future<void> syncLocalState(List<CourseModel> courses) async {
    await _localStorageService.saveCourses(courses);
  }
}
