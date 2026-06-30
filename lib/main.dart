import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/auth_controller.dart';
import 'controllers/course_controller.dart';
import 'views/splash_screen.dart';
import 'views/theme/app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => CourseController()),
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
