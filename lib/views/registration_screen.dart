import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../models/enums.dart';
import '../utils/validators/app_validators.dart';
import 'theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _RegistrationScreenBody();
  }
}

class _RegistrationScreenBody extends StatelessWidget {
  const _RegistrationScreenBody();

  void _handleRegister(BuildContext context) async {
    final authController = Provider.of<AuthController>(context, listen: false);
    final success = await authController.register();
    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authController.successMessage ?? 'Registration Successful!'),
          backgroundColor: AppTheme.successColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Future.delayed(const Duration(seconds: 2), () {
        if (context.mounted) {
          authController.clearForm(); 
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        }
      });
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
              constraints: const BoxConstraints(maxWidth: 450),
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
                          "Create your student account",
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  Form(
                    key: controller.registerFormKey,
                    onChanged: controller.validateRegisterForm,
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
                          const SizedBox(height: 20),
                        ],
                        
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("First Name", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: controller.firstNameController,
                                    decoration: const InputDecoration(hintText: "John"),
                                    validator: (v) => AppValidators.requiredFieldValidator(v, "First Name"),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text("Last Name", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: controller.lastNameController,
                                    decoration: const InputDecoration(hintText: "Doe"),
                                    validator: (v) => AppValidators.requiredFieldValidator(v, "Last Name"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        const Text("Email Address", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: controller.emailController,
                          decoration: const InputDecoration(
                            hintText: "john.doe@example.com",
                            prefixIcon: Icon(Icons.email_outlined, size: 20),
                          ),
                          validator: AppValidators.emailValidator,
                        ),
                        const SizedBox(height: 20),

                        const Text("Gender", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<Gender>(
                          isExpanded: true,
                          value: controller.selectedGender,
                          items: Gender.values.map((g) => DropdownMenuItem(value: g, child: Text(g.name[0].toUpperCase() + g.name.substring(1)))).toList(),
                          onChanged: controller.setGender,
                          decoration: const InputDecoration(hintText: "Select Gender"),
                          validator: (v) => v == null ? 'Gender is required' : null,
                        ),
                        const SizedBox(height: 20),

                        const Text("Password", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: controller.passwordController,
                          obscureText: !controller.isPasswordVisible,
                          decoration: InputDecoration(
                            hintText: "Create a strong password",
                            prefixIcon: const Icon(Icons.lock_outline_rounded, size: 20),
                            suffixIcon: IconButton(
                              icon: Icon(controller.isPasswordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 20),
                              onPressed: controller.togglePasswordVisibility,
                            ),
                          ),
                          validator: AppValidators.passwordValidator,
                        ),
                        const SizedBox(height: 20),

                        const Text("Confirm Password", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: controller.confirmPasswordController,
                          obscureText: !controller.isPasswordVisible,
                          decoration: const InputDecoration(
                            hintText: "Repeat password",
                            prefixIcon: Icon(Icons.lock_reset_rounded, size: 20),
                          ),
                          validator: (v) => AppValidators.confirmPasswordValidator(v, controller.passwordController.text),
                        ),
                        const SizedBox(height: 32),

                        ElevatedButton(
                          onPressed: controller.isRegisterFormValid ? () => _handleRegister(context) : null,
                          child: controller.authState == AppState.loading
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Text("Create Account"),
                        ),
                        
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account? ", style: TextStyle(color: AppTheme.textSecondary)),
                            GestureDetector(
                              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                              child: const Text("Login", style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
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
