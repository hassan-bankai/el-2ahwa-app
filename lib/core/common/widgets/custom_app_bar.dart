import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qahwa/core/theme/app_color.dart';

AppBar customAppBar({
  Key? key,
  Widget? leading,

  Widget? title,
  List<Widget>? actions,

  double? elevation,
  double? scrolledUnderElevation,

  Color? shadowColor,

  ShapeBorder? shape,
  Color? backgroundColor,

  bool? centerTitle,

  double toolbarOpacity = 1.0,
  double bottomOpacity = 1.0,
  double? toolbarHeight,
  double? leadingWidth,
  EdgeInsetsGeometry? actionsPadding,
  bool animateColor = false,
}) {
  return AppBar(
    toolbarHeight: toolbarHeight ?? 32,
    backgroundColor: backgroundColor ?? AppColor.backgroundColor,
    elevation: 0,
    scrolledUnderElevation: 0,
    leading: leading,
    title: title,
    actions: actions,
    shadowColor: shadowColor,
    shape: shape,
    centerTitle: centerTitle,
    toolbarOpacity: toolbarOpacity,
    bottomOpacity: bottomOpacity,
    leadingWidth: leadingWidth,
    actionsPadding: actionsPadding,
  );
}

Widget appBarIconButton({
  IconData? icon,
  required VoidCallback onPressed,
  FaIconData? faIcon,
}) {
  return Material(
    color: const Color(0xFF251D17),
    shape: const CircleBorder(
      side: BorderSide(color: AppColor.primaryTextColor, width: .5),
    ),
    child: InkWell(
      onTap: onPressed,
      customBorder: const CircleBorder(),
      child: SizedBox(
        width: 50,
        height: 50,
        child: faIcon != null
            ? FaIcon(faIcon, size: 25, color: AppColor.primaryTextColor)
            : Icon(icon, size: 25, color: AppColor.primaryTextColor),
      ),
    ),
  );
}
