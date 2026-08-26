import 'package:flutter/material.dart';
import 'package:qahwa/core/theme/app_color.dart';

abstract class AppDecoration {
  AppDecoration._();
  static BoxDecoration commonBtnDecoration = BoxDecoration(
    borderRadius: .circular(16),
    color: AppColor.primaryColor,
    boxShadow: [
      BoxShadow(
        color: Colors.white,
        blurRadius: 8,
        spreadRadius: 1,
        offset: Offset(0.5, 1),
      ),
    ],
  );
}
