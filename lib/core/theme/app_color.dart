import 'package:flutter/material.dart';

class AppColor {
  static const Color primaryColor = Color(0xFFD4A373);
  static const Color backgroundColor = Color(0xFF1C1500);
  static const Color primaryTextColor = Color(0xFFF1DFD3);
  static const Color primaryBtnTextColor = Color(0xFF5B3912);
  static const Color secondaryBtnTextColor = Color(0xffB8906A);
  static const Color selectedItemColor = Color(0xFFFFDCBD);
  static Color unselectedItemColor = Color(0xFFD4C4B7).withValues(alpha: 0.40);
  static Color shadowColor = Colors.white.withValues(alpha: 0.08);
  static Color onboardingCardColor = Color(0xFF2B211B);
  static RadialGradient backgroundGradient({
    AlignmentGeometry center = Alignment.center,
    double radius = 0.8,
  }) {
    return RadialGradient(
      center: center,
      radius: radius,
      colors: [
        primaryColor.withValues(alpha: 0.05), // 5%
        primaryColor.withValues(alpha: 0.0), // 0%
      ],
      stops: const [0.0, 1.0],
    );
  }
}
