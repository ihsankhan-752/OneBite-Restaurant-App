import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';

class ProfileLogoUploader extends StatefulWidget {
  final Function(String?) onLogoChanged;

  const ProfileLogoUploader({
    super.key,
    required this.onLogoChanged,
  });

  @override
  State<ProfileLogoUploader> createState() => ProfileLogoUploaderState();
}

class ProfileLogoUploaderState extends State<ProfileLogoUploader> {
  String? _selectedLogoPath;

  void _pickLogo() {
    setState(() {
      // Simulation of uploading logo by toggling state
      if (_selectedLogoPath == null) {
        _selectedLogoPath = 'assets/images/logo.png';
      } else {
        _selectedLogoPath = null;
      }
    });
    widget.onLogoChanged(_selectedLogoPath);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.uploadLogoLabel,
          style: AppTextStyles.inputLabel,
        ),
        const SizedBox(height: 8),
        Center(
          child: GestureDetector(
            onTap: _pickLogo,
            child: Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _selectedLogoPath != null ? AppColors.primary : AppColors.border,
                  width: 1.5,
                ),
                boxShadow: _selectedLogoPath != null
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withAlpha(40),
                          blurRadius: 15,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: _selectedLogoPath != null
                  ? Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Image.asset(
                              _selectedLogoPath!,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 4,
                          bottom: 4,
                          child: Container(
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(6),
                            child: const Icon(
                              Icons.edit,
                              color: AppColors.background,
                              size: 14,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_photo_alternate_outlined,
                          color: AppColors.textSecondary.withAlpha(150),
                          size: 36,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.uploadLogoPrompt,
                          style: AppTextStyles.bodyText.copyWith(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
