import 'package:flutter/material.dart';
import 'package:movie_finder_app/core/app_colors.dart';

class AppGradient {
  static final Gradient gradientPrimary = LinearGradient(
    colors: [
     AppColors.darkSlateBlue,
      AppColors.deepViolet,
    ],
  );

  static final Gradient gradientTextFieldAndBottomNavi = LinearGradient(
    colors: [
      AppColors.slateViolet.withValues(alpha: 0.3),
      AppColors.skyBlueCyan.withValues(alpha: 0.3)
    ]
  );

  static final Gradient darkFadeGradient = LinearGradient(
    colors: [
      AppColors.richBlack,
      AppColors.richBlack.withValues(alpha: 0)
    ],
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
  );

  static final Gradient gradientSubPage= LinearGradient(
    colors: [
      AppColors.skyBlue.withValues(alpha: 0.5),
      AppColors.purple.withValues(alpha: 0.1),
    ]
  );

  static final Gradient gradientTag = LinearGradient(
    colors: [
      AppColors.softViolet.withValues(alpha: 0.3),
      AppColors.babyBlue.withValues(alpha: 0.3),
    ]
  );

}
