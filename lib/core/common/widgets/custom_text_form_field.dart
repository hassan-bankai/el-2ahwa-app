import 'package:flutter/material.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    this.controller,
    this.isPassword = false,
    this.hintText,
    this.validator,
    this.onChanged,
    this.onEditingComplete,
    this.onTap,
    this.keyboardType,
    this.suffixWidget,
    this.prefixIcon,
    this.prefix,
    this.action,
    this.focusNode,
    this.borderRadius,
  });

  final TextEditingController? controller;
  final bool isPassword;
  final String? hintText;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final void Function()? onEditingComplete;
  final void Function()? onTap;
  final TextInputType? keyboardType;
  final Widget? suffixWidget;
  final Widget? prefixIcon;
  final Widget? prefix;
  final TextInputAction? action;
  final FocusNode? focusNode;
  final BorderRadius? borderRadius;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool obscureText;

  @override
  void initState() {
    super.initState();
    obscureText = widget.isPassword;
  }

  void _toggleObscureText() {
    setState(() {
      obscureText = !obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,

      onChanged: (text) {
        widget.onChanged?.call(text);
      },

      onEditingComplete: widget.onEditingComplete,
      onTap: widget.onTap,

      obscureText: obscureText,
      keyboardType: widget.keyboardType,
      textInputAction: widget.action ?? TextInputAction.next,
      focusNode: widget.focusNode,

      autovalidateMode: AutovalidateMode.onUserInteraction,

      cursorColor: AppColor.primaryGold,

      style: TextStyle(
        fontSize: AppSpacing.x2,
        fontWeight: FontWeight.w500,
        color: AppColor.textPrimary,
      ),

      textAlignVertical: TextAlignVertical.center,
      textAlign: .right,

      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xff221A13),

        hintText: widget.hintText,

        hintStyle: appTheme.textTheme.displaySmall?.copyWith(
          fontSize: 18,
          color: Color(0xff7B6F65),
        ),

        errorMaxLines: 4,

        errorStyle: const TextStyle(
          color: AppColor.errorBorderColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),

        prefixIcon: widget.isPassword
            ? GestureDetector(
                onTap: _toggleObscureText,
                child: Icon(
                  obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 25,
                  color: AppColor.iconColor,
                ),
              )
            : widget.prefixIcon,
        prefix: widget.prefix,

        suffixIcon: widget.suffixWidget,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 14,
        ),

        // Default
        border: outlineInputBorder(color: AppColor.grayBorder, width: 1),

        // Enabled
        enabledBorder: outlineInputBorder(color: AppColor.grayBorder, width: 1),

        // Focus
        focusedBorder: outlineInputBorder(
          color: AppColor.primaryGold,
          width: 1.8,
        ),

        // Error
        errorBorder: outlineInputBorder(
          color: AppColor.errorBorderColor,
          width: 1.2,
        ),

        // Focus + Error
        focusedErrorBorder: outlineInputBorder(
          color: AppColor.focusedErrorBorderColor,
          width: 1.8,
        ),

        // Disabled
        disabledBorder: outlineInputBorder(
          color: AppColor.disabledBorder,
          width: 1,
        ),
      ),
    );
  }

  OutlineInputBorder outlineInputBorder({
    required Color color,
    required double width,
  }) {
    return OutlineInputBorder(
      borderRadius: widget.borderRadius ?? BorderRadius.circular(10),

      borderSide: BorderSide(color: color, width: width),
    );
  }
}
