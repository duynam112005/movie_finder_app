import 'package:flutter/material.dart';

import '../../../core/app_gradients.dart';
import '../../../core/app_image_paths.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';

class BottomNavigationBarSection extends StatefulWidget {
  const BottomNavigationBarSection({super.key});

  @override
  State<BottomNavigationBarSection> createState() => _BottomNavigationBarSectionState();
}

class _BottomNavigationBarSectionState extends State<BottomNavigationBarSection> {
  int _currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: AppGradient.gradientPrimary),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppGradient.gradientTextFieldAndBottomNavi,
          border: Border(top: BorderSide(width: 1, color: Colors.white.withValues(alpha: 0.2))),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          onTap: (index) {
            setState(() {
              _currentPage = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: BottomNavItem(
                iconPath: AppImagePaths.iconHome,
                index: 0,
                currentPage: _currentPage,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: BottomNavItem(
                iconPath: AppImagePaths.iconFavourite,
                index: 1,
                currentPage: _currentPage,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: BottomNavItem(
                iconPath: AppImagePaths.iconTicket,
                index: 2,
                currentPage: _currentPage,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: BottomNavItem(
                iconPath: AppImagePaths.iconAccount,
                index: 3,
                currentPage: _currentPage,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: BottomNavItem(
                iconPath: AppImagePaths.iconShuffle,
                index: 4,
                currentPage: _currentPage,
              ),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}
