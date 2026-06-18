import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';

class ApprovalBadgeCard extends StatelessWidget {
  final bool isApproved;

  const ApprovalBadgeCard({
    super.key,
    required this.isApproved,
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
                  color: isApproved ? AppColors.success.withAlpha(20) : AppColors.primary.withAlpha(20),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isApproved ? Icons.verified_user_outlined : Icons.pending_actions_outlined,
                  color: isApproved ? AppColors.success : AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.approvalStatusLabel,
                    style: AppTextStyles.inputLabel,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isApproved ? 'Your restaurant is live!' : 'Awaiting administrator review',
                    style: AppTextStyles.bodyText.copyWith(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isApproved ? AppColors.success.withAlpha(30) : AppColors.primary.withAlpha(30),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: isApproved ? AppColors.success : AppColors.primary,
                width: 1,
              ),
            ),
            child: Text(
              isApproved ? AppStrings.approvalApproved : AppStrings.approvalPending,
              style: AppTextStyles.bodyTextBold.copyWith(
                color: isApproved ? AppColors.success : AppColors.primary,
                fontSize: 11,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
