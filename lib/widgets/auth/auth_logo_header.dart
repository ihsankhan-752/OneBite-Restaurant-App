import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';

class AuthLogoHeader extends StatelessWidget {
  const AuthLogoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
            border: Border.all(
              color: AppColors.primary.withAlpha(128),
              width: 2.0,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withAlpha(50),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          padding: const EdgeInsets.all(16.0),
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              // Fallback if image asset is not yet loaded or missing
              return const Icon(
                Icons.restaurant_menu,
                color: AppColors.primary,
                size: 48,
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          AppStrings.appName,
          style: AppTextStyles.logoTitle,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        const Text(
          AppStrings.appSubtitle,
          style: AppTextStyles.logoSubtitle,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
