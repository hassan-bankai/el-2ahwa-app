import 'package:flutter/material.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_decoration.dart';
// import 'package:qahwa/core/theme/app_theme.dart';

class CustomBtnWidget extends StatelessWidget {
  const CustomBtnWidget({
    this.child,
    this.onPressed,
    this.style,
    super.key,
    this.width,
    this.height,
  });

  final Widget? child;
  final VoidCallback? onPressed;
  final ButtonStyle? style;
  final double? width, height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 50,
      child: FilledButton(
        onPressed: onPressed,
        style: style ?? AppDecoration.btnStyle,

        child: child,
      ),
    );
  }
}

class CommonBtn extends StatelessWidget {
  final Function()? onTap;
  final List<BoxShadow>? boxShadow;

  final Color? color;

  final Widget? child;
  const CommonBtn({
    super.key,

    this.child,
    this.onTap,
    this.boxShadow,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        alignment: .center,
        width: double.infinity,
        height: 50,
        decoration: AppDecoration.commonBtnDecoration.copyWith(
          boxShadow: boxShadow,
          color: color ?? AppColor.primaryColor,
        ),
        child: child,
      ),
    );
  }
}
