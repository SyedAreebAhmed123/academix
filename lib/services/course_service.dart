import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/course_model.dart';

class CourseService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // Fetch all courses (represented by posts in JSONPlaceholder)
  Future<List<CourseModel>> fetchCourses() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/posts'));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        // We take the first 15 courses for a clean, curated dashboard experience
        final List<dynamic> subset = jsonList.take(15).toList();
        return subset.map((json) => CourseModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load courses from server (Status: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Network error: Failed to connect to server. Please check your internet connection.');
    }
  }

  // Create a new course
  Future<CourseModel> createCourse(CourseModel course) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/posts'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode(course.toJson()),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CourseModel.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to create course on server (Status: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Network error: Failed to send course data to server.');
    }
  }

  // Update an existing course
  Future<CourseModel> updateCourse(CourseModel course) async {
    if (course.id == null) {
      throw Exception('Cannot update a course without a valid ID.');
    }
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/posts/${course.id}'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode(course.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CourseModel.fromJson(jsonResponse);
      } else {
        throw Exception('Failed to update course on server (Status: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Network error: Failed to update course data on server.');
    }
  }

  // Delete a course
  Future<bool> deleteCourse(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$_baseUrl/posts/$id'),
      );

      if (response.statusCode == 200 || response.statusCode == 204) {
        return true;
      } else {
        throw Exception('Failed to delete course on server (Status: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Network error: Failed to send delete request to server.');
    }
  }
}
