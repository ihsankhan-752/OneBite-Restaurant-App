import 'package:flutter/material.dart';
import 'package:onebite/screens/custom_navbar/widgets/bottom_tab_widget.dart';
import 'package:onebite/utils/lists.dart';

import '../../constants/app_colors.dart';

class CustomNavbarScreen extends StatefulWidget {
  const CustomNavbarScreen({super.key});

  @override
  State<CustomNavbarScreen> createState() => _CustomNavbarScreenState();
}

class _CustomNavbarScreenState extends State<CustomNavbarScreen> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 78,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BottomTabWidget(
              title: "Menu",
              icon: Icons.restaurant_menu,
              isActive: _currentIndex == 0,
              activeColor: _currentIndex == 0
                  ? AppColors.primary
                  : Colors.white54,
              onPressed: () {
                setState(() => _currentIndex = 0);
              },
            ),

            BottomTabWidget(
              title: "Orders",
              icon: Icons.shopping_bag_outlined,
              isActive: _currentIndex == 1,
              activeColor: _currentIndex == 1
                  ? AppColors.primary
                  : Colors.white54,
              onPressed: () {
                setState(() => _currentIndex = 1);
              },
            ),

            BottomTabWidget(
              title: "Add Menu",
              icon: Icons.add_box_rounded,
              isActive: _currentIndex == 2,
              activeColor: _currentIndex == 2
                  ? AppColors.primary
                  : Colors.white54,
              onPressed: () {
                setState(() => _currentIndex = 2);
              },
            ),

            BottomTabWidget(
              title: "Profile",
              icon: Icons.person_outline_rounded,
              isActive: _currentIndex == 3,
              activeColor: _currentIndex == 3
                  ? AppColors.primary
                  : Colors.white54,
              onPressed: () {
                setState(() => _currentIndex = 3);
              },
            ),
          ],
        ),
      ),
      body: screens[_currentIndex],
    );
  }
}
