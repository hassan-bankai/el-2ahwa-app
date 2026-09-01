import 'package:flutter/material.dart';
import 'package:qahwa/core/theme/app_decoration.dart';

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
