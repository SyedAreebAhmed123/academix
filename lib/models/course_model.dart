import 'package:flutter/material.dart';

class CourseModel {
  final int? id;
  final String title;
  final String description;
  final String schedule;
  final Color primaryColor;
  final IconData icon;

  CourseModel({
    this.id,
    required this.title,
    required this.description,
    required this.schedule,
    required this.primaryColor,
    required this.icon,
  });

  CourseModel copyWith({
    int? id,
    String? title,
    String? description,
    String? schedule,
    Color? primaryColor,
    IconData? icon,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      schedule: schedule ?? this.schedule,
      primaryColor: primaryColor ?? this.primaryColor,
      icon: icon ?? this.icon,
    );
  }

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    final colors = [Colors.blue, Colors.green, Colors.orange, Colors.purple, Colors.red];
    final icons = [Icons.computer, Icons.brush, Icons.analytics, Icons.camera, Icons.business];
    final int id = json['id'] ?? 0;
    
    return CourseModel(
      id: id == 0 ? null : id,
      title: json['title'] ?? '',
      description: json['body'] ?? '',
      schedule: "Mon/Wed 10:00 AM",
      primaryColor: colors[id % colors.length],
      icon: icons[id % icons.length],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'body': description,
      'userId': 1,
    };
  }
}
