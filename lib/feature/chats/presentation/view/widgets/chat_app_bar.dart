import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_app_bar.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';

PreferredSizeWidget? chatAppBar({
  required void Function() arrowLeftOnTap,
  required String title,
  required String status,
  required void Function() settingsOnTap,
  required String imageUrl,
}) {
  return customAppBar(
    // centerTitle: true,
    title: Row(
      children: [
        CircleAvatar(
          radius: 20,
          child: imageUrl.isNotEmpty
              ? CachedNetworkImage(imageUrl: imageUrl)
              : Icon(Icons.person, color: AppColor.backgroundColor, size: 30),
        ),
        hSpace1,
        Column(
          children: [
            Text(
              title,
              style: appTheme.textTheme.labelMedium?.copyWith(
                fontSize: 20,
                fontWeight: .w600,
              ),
            ),
            Text(
              status,
              style: appTheme.textTheme.labelMedium?.copyWith(
                fontSize: 12,
                fontWeight: .w600,
              ),
            ),
          ],
        ),
      ],
    ),
    toolbarHeight: 40,
    actions: [
      appBarIconButton(icon: LucideIcons.settings, onPressed: settingsOnTap),
    ],
    leading: appBarIconButton(
      icon: LucideIcons.arrowLeft,
      onPressed: arrowLeftOnTap,
    ),
  );
}
