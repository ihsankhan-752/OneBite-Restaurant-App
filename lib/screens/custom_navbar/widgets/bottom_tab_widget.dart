import 'package:flutter/material.dart';

class BottomTabWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color activeColor;
  final bool isActive;
  final Function()? onPressed;

  const BottomTabWidget({
    super.key,
    required this.title,
    required this.icon,
    this.onPressed,
    required this.activeColor,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: activeColor, size: 22),

          const SizedBox(height: 3),

          Text(
            title,
            style: TextStyle(
              color: activeColor,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
