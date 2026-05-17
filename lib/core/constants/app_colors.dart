import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const primaryIndigo = Color(0xFF4F46E5);
  static const primaryIndigoDark = Color(0xFF3525CD);

  // Background Colors
  static const backgroundLight = Color(0xFFF8F9FA);
  static const backgroundWhite = Color(0xFFFFFFFF);
  static const cardBackground = Color(0xFFFFFFFF);
  static const cardBorder = Color(0xFFE1E3E4);

  // Text Colors
  static const textPrimary = Color(0xFF191C1D);
  static const textSecondary = Color(0xFF464555);
  static const textTertiary = Color(0xFF777587);
  static const textPlaceholder = Color(0xB2464555);

  // Category Colors
  static const categoryWorkBackground = Color(0xFFD9DFF5);
  static const categoryWorkText = Color(0xFF5C6274);

  static const categoryIdeasBackground = Color(0xFFE2DFFF);
  static const categoryIdeasText = Color(0xFF3323CC);
  static const categoryIdeasBorder = Color(0x334F46E5);

  static const categoryPersonalBackground = Color(0xFFFFE4E1);
  static const categoryPersonalText = Color(0xFFA52A2A);

  // Other Colors
  static const divider = Color(0x4DC7C4D8);
  static const addButtonBorder = Color(0xFFC7C4D8);

  // Shadow
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: primaryIndigo.withValues(alpha: 0.08),
          offset: const Offset(0, 4),
          blurRadius: 10,
        ),
      ];
}
