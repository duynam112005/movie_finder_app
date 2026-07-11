import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavItem extends StatelessWidget {
  final String iconPath;
  final int index;
  final int currentPage;

  const BottomNavItem({
    super.key,
    required this.iconPath,
    required this.index,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, 24),
      child: Column(
        children: [
          SvgPicture.asset(iconPath),
          if (index == 1 || index == 2 || index == 3)
            const SizedBox(height: 6),
          Container(
            height: 6,
            width: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: currentPage == index ? Colors.white : Colors.transparent,
            ),
          ),
        ],
      ),
    );
  }
}
