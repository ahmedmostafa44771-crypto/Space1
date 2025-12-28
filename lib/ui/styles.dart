import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppStyles {
  static const TextStyle white48black = TextStyle(
    color: AppColors.white,
    fontSize: 48,
    fontWeight: FontWeight.w900,
  );
  static const TextStyle white20semiBold = TextStyle(
    color: AppColors.white,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle white24bold = TextStyle(
    color: AppColors.white,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle white16light = TextStyle(
    color: AppColors.white,
    fontSize: 16,
    fontWeight: FontWeight.w300,
  );
  static const TextStyle white16bold = TextStyle(
    color: AppColors.white,
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );
}
