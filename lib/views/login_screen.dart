import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../models/enums.dart';
import '../utils/validators/app_validators.dart';
import 'theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'dashboard_screen.dart';
import 'registration_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LoginScreenBody();
  }
}

class _LoginScreenBody extends StatelessWidget {
  const _LoginScreenBody();

  void _handleLogin(BuildContext context) async {
    final authController = Provider.of<AuthController>(context, listen: false);
    final success = await authController.login();
    if (success && context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AuthController>(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.school_rounded, color: AppTheme.primary, size: 40),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Academix",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Welcome back! Please login to continue.",
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),
                  
                  Form(
                    key: controller.loginFormKey,
                    onChanged: controller.validateLoginForm,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (controller.errorMessage != null) ...[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.errorColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.error_outline, color: AppTheme.errorColor, size: 20),
                                const SizedBox(width: 8),
                                Expanded(child: Text(controller.errorMessage!, style: const TextStyle(color: AppTheme.errorColor, fontSize: 13))),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],

                        const Text("Email Address", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: controller.emailController,
                          decoration: const InputDecoration(
                            hintText: "Enter your email",
                            prefixIcon: Icon(Icons.email_outlined, size: 20),
                          ),
                          validator: AppValidators.emailValidator,
                        ),
                        const SizedBox(height: 24),

                        const Text("Password", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: controller.passwordController,
                          obscureText: !controller.isPasswordVisible,
                          decoration: InputDecoration(
                            hintText: "Enter your password",
                            prefixIcon: const Icon(Icons.lock_outline_rounded, size: 20),
                            suffixIcon: IconButton(
                              icon: Icon(controller.isPasswordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 20),
                              onPressed: controller.togglePasswordVisibility,
                            ),
                          ),
                          validator: AppValidators.passwordValidator,
                        ),
                        const SizedBox(height: 16),

                        Row(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: Checkbox(
                                value: controller.rememberMe,
                                onChanged: controller.toggleRememberMe,
                                activeColor: AppTheme.primary,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              "Remember Me",
                              style: TextStyle(
                                fontSize: 14,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () {},
                              child: const Text("Forgot?", style: TextStyle(color: AppTheme.primary, fontSize: 14)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),

                        ElevatedButton(
                          onPressed: controller.isLoginFormValid ? () => _handleLogin(context) : null,
                          child: controller.authState == AppState.loading
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Text("Login"),
                        ),
                        
                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? ", style: TextStyle(color: AppTheme.textSecondary)),
                            GestureDetector(
                              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const RegistrationScreen())),
                              child: const Text("Register", style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
