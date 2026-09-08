import 'package:flutter/material.dart';

class AppColor {
  AppColor._();
  static const Color primaryColor = Color(0xFFD4A373);
  static const Color backgroundColor = Color(0xFF1C1500);
  static const Color primaryTextColor = Color(0xFFF1DFD3);
  static const Color primaryBtnTextColor = Color(0xFF5B3912);
  static const Color secondaryBtnTextColor = Color(0xffB8906A);
  static const Color secondaryTextColor = Color(0xffD4C4B7);
  static const Color selectedItemColor = Color(0xFFFFDCBD);
  static const Color layoutContainer = Color(0xff281C11);
  static Color unselectedItemColor = Color(0xFFD4C4B7).withValues(alpha: 0.40);
  static Color shadowColor = Colors.white.withValues(alpha: 0.08);
  static const Color onboardingCardColor = Color(0xFF2B211B);
  static const Color defaultBorderColor = Color(0xFF5A4A3D);
  static const Color focusedBorderColor = Color(0xFFD9A66F);
  static const Color errorBorderColor = Color(0xFFC96A5B);
  static const Color focusedErrorBorderColor = Color(0xFFE07A6A);
  static const Color disabledBorderColor = Color(0xFF3D332C);
  static const Color successBorderColor = Color(0xFF78A878);
  static const Color btnTextColor = Color(0xff482904);
  static const Color primaryGold = Color(0xFFD9A66F);
  // static const Color secondaryLayoutColor = Color(0xFF281C11);
  static const Color secondaryLayoutContainerColor = Color(0xff271A10);
  static const Color chatContainer = Color(0xff261D15);

  static const Color textPrimary = Color(0xFFE8D8C8);

  static const Color textHint = Color(0xFF8F8176);

  static const Color grayBorder = Color(0xFF5A4A3D);

  static const Color disabledBorder = Color(0xFF3D332C);

  static const Color iconColor = Color(0xFFC8B8A8);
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
