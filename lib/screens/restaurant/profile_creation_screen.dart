import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/restaurant/cuisine_chips_selector.dart';
import '../../widgets/restaurant/opening_hours_picker.dart';
import '../../widgets/restaurant/profile_logo_uploader.dart';
import '../../widgets/restaurant/profile_submit_button.dart';
import '../../widgets/restaurant/restaurant_text_field.dart';

class ProfileCreationScreen extends StatefulWidget {
  const ProfileCreationScreen({super.key});

  @override
  State<ProfileCreationScreen> createState() => ProfileCreationScreenState();
}

class ProfileCreationScreenState extends State<ProfileCreationScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  String? _selectedLogoPath;
  List<String> _selectedCuisines = [];
  TimeOfDay _openTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _closeTime = const TimeOfDay(hour: 22, minute: 0);

  final List<String> _availableCuisines = [
    'Italian',
    'Chinese',
    'Mexican',
    'Indian',
    'American',
    'Japanese',
    'Fast Food',
    'Desserts',
    'Healthy',
    'Bakery',
  ];

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    addressController.dispose();
    super.dispose();
  }

  void _handleSaveProfile() {
    if (formKey.currentState?.validate() ?? false) {
      if (_selectedCuisines.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppStrings.cuisineRequired),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      final timeStr =
          '${_openTime.format(context)} - ${_closeTime.format(context)}';
      final logoStatus = _selectedLogoPath != null ? 'Uploaded' : 'Not set';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Profile Saved Successfully!\nName: ${nameController.text}\nHours: $timeStr\nLogo: $logoStatus',
          ),
          backgroundColor: AppColors.success,
          duration: const Duration(seconds: 4),
        ),
      );
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          } else {
            Navigator.of(context).pushReplacementNamed('/dashboard');
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  AppStrings.profileTitle,
                  style: AppTextStyles.headerTitle,
                ),
                const SizedBox(height: 6),
                const Text(
                  AppStrings.profileSubtitle,
                  style: AppTextStyles.headerSubtitle,
                ),
                const SizedBox(height: 28),
                ProfileLogoUploader(
                  onLogoChanged: (logoPath) {
                    _selectedLogoPath = logoPath;
                  },
                ),
                const SizedBox(height: 24),
                RestaurantTextField(
                  controller: nameController,
                  labelText: AppStrings.restaurantNameLabel,
                  hintText: AppStrings.restaurantNameHint,
                  prefixIcon: Icons.restaurant,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppStrings.restaurantNameRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                RestaurantTextField(
                  controller: descriptionController,
                  labelText: AppStrings.descriptionLabel,
                  hintText: AppStrings.descriptionHint,
                  prefixIcon: Icons.description_outlined,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppStrings.descriptionRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                RestaurantTextField(
                  controller: addressController,
                  labelText: AppStrings.addressLabel,
                  hintText: AppStrings.addressHint,
                  prefixIcon: Icons.location_on_outlined,
                  maxLines: 2,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return AppStrings.addressRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                CuisineChipsSelector(
                  availableCuisines: _availableCuisines,
                  onSelectionChanged: (selected) {
                    _selectedCuisines = selected;
                  },
                ),
                const SizedBox(height: 24),
                OpeningHoursPicker(
                  onHoursChanged: (open, close) {
                    _openTime = open;
                    _closeTime = close;
                  },
                ),
                const SizedBox(height: 36),
                ProfileSubmitButton(
                  text: AppStrings.saveProfileButton,
                  onPressed: _handleSaveProfile,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
