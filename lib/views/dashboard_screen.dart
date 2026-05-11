import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import 'theme/app_theme.dart';
import 'login_screen.dart';
import 'course_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _logout(BuildContext context) {
    final authController = Provider.of<AuthController>(context, listen: false);
    authController.logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AuthController>(context);
    final displayName = controller.currentUser?.firstName ?? "Student";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Academix", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => _logout(context),
            tooltip: "Logout",
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppTheme.primary.withOpacity(0.1),
                  child: const Icon(Icons.person_rounded, color: AppTheme.primary, size: 35),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hello, $displayName!",
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      "Welcome to your dashboard",
                      style: TextStyle(color: AppTheme.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40),
            
            const Text(
              "Your Subjects",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            _buildSubjectCard(
              context,
              title: "Mobile App Development",
              description: "Learn to build cross-platform applications using Flutter and modern frameworks.",
              icon: Icons.smartphone_rounded,
              color: Colors.blue,
              schedule: "Mon, Wed • 10:00 AM",
            ),
            const SizedBox(height: 16),
            _buildSubjectCard(
              context,
              title: "Software Re-engineering",
              description: "Study techniques for analyzing and transforming legacy software systems.",
              icon: Icons.auto_fix_high_rounded,
              color: Colors.purple,
              schedule: "Tue, Thu • 02:00 PM",
            ),
            const SizedBox(height: 16),
            _buildSubjectCard(
              context,
              title: "Management Information Systems (MIS)",
              description: "Understand the strategic role of information systems in business management.",
              icon: Icons.business_rounded,
              color: Colors.orange,
              schedule: "Fri • 09:00 AM",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required String schedule,
  }) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CourseDetailScreen(
                title: title,
                description: description,
                schedule: schedule,
                primaryColor: color,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      schedule,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
