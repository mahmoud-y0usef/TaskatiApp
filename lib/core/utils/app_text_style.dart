import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:taskati/core/utils/app_colors.dart';

class AppTextStyle {
  static TextStyle fontStyle20Bold = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static TextStyle fontStyle13Grey = TextStyle(
    fontSize: 13,
    color: AppColors.third,
  );

  static TextStyle fontStyle17White = TextStyle(
    fontSize: 17,
    color: AppColors.second,
  );
}
