import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';

class StatusToggleCard extends StatelessWidget {
  final bool isOpen;
  final ValueChanged<bool> onToggle;

  const StatusToggleCard({
    super.key,
    required this.isOpen,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: isOpen ? AppColors.success.withAlpha(20) : AppColors.error.withAlpha(20),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isOpen ? Icons.check_circle_outline : Icons.do_not_disturb_on_outlined,
                  color: isOpen ? AppColors.success : AppColors.error,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.outletStatusLabel,
                    style: AppTextStyles.inputLabel,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        height: 8,
                        width: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isOpen ? AppColors.success : AppColors.error,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        isOpen ? AppStrings.statusOpen : AppStrings.statusClosed,
                        style: AppTextStyles.bodyTextBold.copyWith(
                          color: isOpen ? AppColors.success : AppColors.error,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Switch(
            value: isOpen,
            onChanged: onToggle,
            activeThumbColor: AppColors.success,
            activeTrackColor: AppColors.success.withAlpha(100),
            inactiveThumbColor: AppColors.textSecondary,
            inactiveTrackColor: AppColors.border,
          ),
        ],
      ),
    );
  }
}
