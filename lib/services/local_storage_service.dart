import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/course_model.dart';

class LocalStorageService {
  static const String _coursesKey = 'cached_courses';

  Future<void> saveCourses(List<CourseModel> courses) async {
    final prefs = await SharedPreferences.getInstance();
    final String coursesJson = jsonEncode(courses.map((c) => c.toJson()).toList());
    await prefs.setString(_coursesKey, coursesJson);
  }

  Future<List<CourseModel>?> getCourses() async {
    final prefs = await SharedPreferences.getInstance();
    final String? coursesJson = prefs.getString(_coursesKey);

    if (coursesJson != null) {
      final List<dynamic> decoded = jsonDecode(coursesJson);
      return decoded.map((json) => CourseModel.fromJson(json)).toList();
    }
    return null;
  }

  Future<void> clearCourses() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_coursesKey);
  }
}
