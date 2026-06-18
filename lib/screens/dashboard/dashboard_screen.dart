import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/dashboard/approval_badge_card.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/restaurant_info_card.dart';
import '../../widgets/dashboard/status_toggle_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  bool _isOpen = true;
  bool _isApproved = false;

  final List<String> _dummyCuisines = [
    AppStrings.dummyCuisine1,
    AppStrings.dummyCuisine2,
    AppStrings.dummyCuisine3,
  ];

  void _toggleStatus(bool value) {
    setState(() {
      _isOpen = value;
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isOpen ? 'Outlet is now open for orders' : 'Outlet is now closed',
        ),
        backgroundColor: _isOpen ? AppColors.success : AppColors.error,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _toggleApproval() {
    setState(() {
      _isApproved = !_isApproved;
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isApproved
              ? 'Preview: Status set to APPROVED'
              : 'Preview: Status set to PENDING',
        ),
        backgroundColor: AppColors.primary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DashboardHeader(),
              const SizedBox(height: 24),
              RestaurantInfoCard(
                name: AppStrings.dummyName,
                address: AppStrings.dummyAddress,
                cuisines: _dummyCuisines,
                hours: AppStrings.dummyHours,
              ),
              const SizedBox(height: 20),
              StatusToggleCard(isOpen: _isOpen, onToggle: _toggleStatus),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: _toggleApproval,
                behavior: HitTestBehavior.opaque,
                child: ApprovalBadgeCard(isApproved: _isApproved),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'Tap the approval card to toggle Pending/Approved states',
                  style: AppTextStyles.bodyText.copyWith(
                    fontSize: 11,
                    color: AppColors.textMuted,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              const SizedBox(height: 36),
              OutlinedButton.icon(
                onPressed: () {
                  // Navigate to Profile Setup to review details
                  Navigator.of(context).pushNamed('/profile_creation');
                },
                icon: const Icon(
                  Icons.edit,
                  color: AppColors.primary,
                  size: 18,
                ),
                label: const Text(
                  'Edit Restaurant Profile',
                  style: AppTextStyles.textButton,
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.primary),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  // Logout
                  Navigator.of(context).pushReplacementNamed('/login');
                },
                child: Text(
                  'Log Out',
                  style: AppTextStyles.bodyTextBold.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
