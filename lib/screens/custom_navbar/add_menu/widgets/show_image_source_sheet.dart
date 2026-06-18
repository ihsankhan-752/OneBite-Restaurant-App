import 'package:flutter/material.dart';
import 'package:onebite/screens/custom_navbar/add_menu/widgets/source_option_widget.dart';

void showImageSourceSheet(
  BuildContext context,
  Function() onCameraTap,
  Function() onGalleryTap,
) {
  showModalBottomSheet(
    context: context,
    backgroundColor: const Color(0xFF2C2C2E),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF48484A),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Select Image Source',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SourceOption(
                    icon: Icons.camera_alt_rounded,
                    label: 'Camera',
                    onTap: onCameraTap,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SourceOption(
                    icon: Icons.photo_library_rounded,
                    label: 'Gallery',
                    onTap: onGalleryTap,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
