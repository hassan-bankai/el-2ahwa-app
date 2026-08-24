import 'package:flutter/material.dart';
import 'package:qahwa/core/theme/app_color.dart';

ThemeData appTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColor.primaryColor,
      foregroundColor: AppColor.primaryButtonTextColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      maximumSize: Size(double.infinity, 56),
      minimumSize: Size(double.infinity, 32),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColor.primaryButtonTextColor,
    ),
  ),
  splashFactory: NoSplash.splashFactory,
  scaffoldBackgroundColor: AppColor.backgroundColor,
  appBarTheme: AppBarTheme(
    backgroundColor: AppColor.backgroundColor,
    titleTextStyle: TextStyle(
      color: Color(0xFFFFDCBD),
      fontSize: 24,
      fontWeight: FontWeight.w700,
    ),
  ),
  textTheme: TextTheme(
    /// Log In Text
    displayMedium: TextStyle(
      color: Color(0xFFD4C4B7),
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),

    /// Large Headlines
    displayLarge: TextStyle(
      color: AppColor.primaryTextColor,
      fontSize: 48,
      fontWeight: FontWeight.w700,
    ),

    /// Games Title
    titleSmall: TextStyle(
      color: AppColor.primaryTextColor,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),

    /// Main Headlines
    titleMedium: TextStyle(
      color: AppColor.primaryTextColor,
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ),
  ),
  // inputDecorationTheme: InputDecorationTheme(
  //   fillColor: Color(0xFFFFFFFF),
  //   filled: true,
  //   focusColor: Color(0xFFD1DAD6),
  //   border: OutlineInputBorder(
  //     borderRadius: BorderRadius.zero,
  //     borderSide: BorderSide(color: Color(0xFFD1DAD6)),
  //   ),
  //   focusedBorder: OutlineInputBorder(
  //     borderRadius: BorderRadius.zero,
  //     borderSide: BorderSide(color: Color(0xFFD1DAD6)),
  //   ),
  //   enabledBorder: OutlineInputBorder(
  //     borderRadius: BorderRadius.zero,
  //     borderSide: BorderSide(color: Color(0xFFD1DAD6)),
  //   ),
  //   errorBorder: OutlineInputBorder(
  //     borderRadius: BorderRadius.zero,
  //     borderSide: BorderSide(color: Colors.red, width: 1),
  //   ),
  //   hintStyle: TextStyle(
  //     color: Color(0xFF363636),
  //     fontSize: 16,
  //     fontWeight: FontWeight.w400,
  //   ),
  // ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF1E150F).withValues(alpha: 0.5),
    hintStyle: const TextStyle(
      color: Color(0xFF8C827A),
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
    prefixIconColor: const Color(0xFFD4C4B7),
    suffixIconColor: const Color(0xFFD4C4B7),

    // الحدود في الحالة الافتراضية
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: const BorderSide(color: Color(0xFF3D3025), width: 1),
    ),

    // الحدود في حالة التمكين (غير مضغوط عليه)
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: BorderSide(
        color: const Color(0xFFD4C4B7).withValues(alpha: 0.25),
        width: 1,
      ),
    ),

    // الحدود عند الضغط والكتابة (Focus)
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: const BorderSide(color: Color(0xFFD4A373), width: 1.2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: const BorderSide(color: Color(0xFFE57373), width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.0),
      borderSide: const BorderSide(color: Color(0xFFE57373), width: 1.2),
    ),

    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColor.backgroundColor,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColor.selectedItemColor,
    unselectedItemColor: AppColor.unselectedItemColor,
    showUnselectedLabels: true,
  ),
);
