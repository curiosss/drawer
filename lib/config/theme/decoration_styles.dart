import 'package:flutter/material.dart';

import 'app_colors.dart';

class DecorationStyles {
  static BoxDecoration borderDecorWhite = BoxDecoration(
    borderRadius: BorderRadius.circular(4),
    border: Border.all(width: 1, color: AppColors.grey3),
    color: Colors.white,
  );

  static BoxDecoration borderDecor = BoxDecoration(
    borderRadius: BorderRadius.circular(6),
    border: Border.all(width: 1, color: AppColors.grey3),
  );

  static const LinearGradient redBrown80Gradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xccCD090C),
      Color(0xccEF5400),
    ],
  );
}
