import 'package:flutter/material.dart';
import 'package:onebite/controllers/auth_controller.dart';
import 'package:onebite/utils/custom_msg.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/auth/auth_logo_header.dart';
import '../../widgets/auth/auth_switch_prompt.dart';
import '../../widgets/auth/auth_text_field.dart';
import '../../widgets/buttons.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AuthLogoHeader(),
                const SizedBox(height: 32),
                const Text(
                  AppStrings.registerTitle,
                  style: AppTextStyles.headerTitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  AppStrings.title,
                  style: AppTextStyles.headerSubtitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                AuthTextField(
                  controller: nameController,
                  labelText: AppStrings.emailLabel,
                  hintText: 'Zayqa Mahal',
                  prefixIcon: Icons.restaurant,
                ),
                const SizedBox(height: 20),
                AuthTextField(
                  controller: emailController,
                  labelText: AppStrings.emailLabel,
                  hintText: 'owner@onebite.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                AuthTextField(
                  controller: passwordController,
                  labelText: AppStrings.passwordLabel,
                  hintText: '••••••••',
                  prefixIcon: Icons.lock_outline,
                  isPassword: true,
                ),

                const SizedBox(height: 32),
                Consumer<AuthController>(
                  builder: (context, authController, child) {
                    return PrimaryButton(
                      text: authController.isLoading
                          ? "Please Wait...."
                          : AppStrings.registerButton,
                      onPressed: () async {
                        await authController.signUp(
                          name: nameController.text,
                          email: emailController.text,
                          password: passwordController.text,
                        );

                        if (!context.mounted) return;
                        if (authController.errorMessage != null &&
                            authController.errorMessage!.isNotEmpty) {
                          showCustomMsg(context, authController.errorMessage!);

                          return;
                        }

                        showCustomMsg(context, "Account Created");
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),
                AuthSwitchPrompt(
                  promptText: AppStrings.hasAccountText,
                  linkText: AppStrings.loginLink,
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed('/login');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
