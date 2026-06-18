import 'package:flutter/material.dart';
import 'package:onebite/screens/custom_navbar/custom_navbar_screen.dart';
import 'package:provider/provider.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/order_controller.dart';
import '../../utils/custom_msg.dart';
import '../../widgets/auth/auth_logo_header.dart';
import '../../widgets/auth/auth_switch_prompt.dart';
import '../../widgets/auth/auth_text_field.dart';
import '../../widgets/buttons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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
                  AppStrings.loginTitle,
                  style: AppTextStyles.headerTitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  AppStrings.loginSubtitle,
                  style: AppTextStyles.headerSubtitle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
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
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Forgot Password clicked'),
                          backgroundColor: AppColors.surfaceLight,
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(50, 30),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      AppStrings.forgotPassword,
                      style: AppTextStyles.textButton,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                Consumer<AuthController>(
                  builder: (context, authController, child) {
                    return PrimaryButton(
                      text: authController.isLoading
                          ? "Please Wait...."
                          : AppStrings.loginButton,
                      onPressed: () async {
                        final orderController = context
                            .read<RestaurantOrderController>();

                        await authController.login(
                          email: emailController.text,
                          password: passwordController.text,
                        );

                        if (!context.mounted) return;

                        if (authController.errorMessage != null &&
                            authController.errorMessage!.isNotEmpty) {
                          showCustomMsg(context, authController.errorMessage!);
                          return;
                        }

                        if (authController.restaurantProfile != null) {
                          orderController.connectSocket(
                            authController.restaurantProfile!.id,
                          );
                        }

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CustomNavbarScreen(),
                          ),
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 24),
                AuthSwitchPrompt(
                  promptText: AppStrings.noAccountText,
                  linkText: AppStrings.registerLink,
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed('/register');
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
