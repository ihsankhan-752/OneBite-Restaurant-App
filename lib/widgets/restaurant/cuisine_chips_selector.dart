import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_text_styles.dart';

class CuisineChipsSelector extends StatefulWidget {
  final List<String> availableCuisines;
  final Function(List<String>) onSelectionChanged;

  const CuisineChipsSelector({
    super.key,
    required this.availableCuisines,
    required this.onSelectionChanged,
  });

  @override
  State<CuisineChipsSelector> createState() => CuisineChipsSelectorState();
}

class CuisineChipsSelectorState extends State<CuisineChipsSelector> {
  final List<String> _selectedCuisines = [];

  void _toggleCuisine(String cuisine) {
    setState(() {
      if (_selectedCuisines.contains(cuisine)) {
        _selectedCuisines.remove(cuisine);
      } else {
        _selectedCuisines.add(cuisine);
      }
    });
    widget.onSelectionChanged(_selectedCuisines);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.cuisineLabel,
          style: AppTextStyles.inputLabel,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: widget.availableCuisines.map((cuisine) {
            final isSelected = _selectedCuisines.contains(cuisine);
            return GestureDetector(
              onTap: () => _toggleCuisine(cuisine),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: 1,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withAlpha(50),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  cuisine,
                  style: AppTextStyles.bodyText.copyWith(
                    color: isSelected ? AppColors.background : AppColors.textPrimary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
