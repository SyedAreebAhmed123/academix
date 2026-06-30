import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/auth_controller.dart';
import 'controllers/course_controller.dart';
import 'services/course_service.dart';
import 'services/local_storage_service.dart';
import 'repositories/course_repository.dart';
import 'views/splash_screen.dart';
import 'views/theme/app_theme.dart';

void main() {
  final courseService = CourseService();
  final localStorageService = LocalStorageService();
  final courseRepository = CourseRepository(courseService, localStorageService);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => CourseController(courseRepository)),
      ],
      child: const AcademixApp(),
    ),
  );
}

class AcademixApp extends StatelessWidget {
  const AcademixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Academix',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
