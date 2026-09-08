import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';

class ChatTextFormField extends StatelessWidget {
  const ChatTextFormField({
    this.emojiOnTap,
    super.key,
    this.controller,
    this.sendOnTap,
    this.gameOnTap,
  });
  final TextEditingController? controller;
  final void Function()? sendOnTap;
  final void Function()? gameOnTap;
  final void Function()? emojiOnTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.allX2,
      width: .infinity,
      decoration: BoxDecoration(
        color: AppColor.chatContainer,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: TextFormField(
        minLines: 1,
        maxLines: 3,

        style: appTheme.textTheme.labelMedium?.copyWith(
          fontSize: 18,
          fontWeight: .w400,
        ),
        textAlign: .right,
        decoration: InputDecoration(
          contentPadding: .symmetric(
            vertical: AppSpacing.x1,
            horizontal: AppSpacing.x1,
          ),
          hintStyle: appTheme.textTheme.labelMedium?.copyWith(
            fontSize: 18,
            fontWeight: .w400,
          ),
          hintText: '...اكتب رسالتك',
          filled: true,
          fillColor: Color(0xff3D332B),
          suffixIcon: InkWell(
            onTap: emojiOnTap,
            child: Icon(LucideIcons.smile, color: AppColor.primaryColor),
          ),
          prefixIcon: SizedBox(
            width: 80,
            child: Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                InkWell(
                  onTap: sendOnTap,
                  child: Icon(
                    LucideIcons.sendHorizontal,
                    color: AppColor.primaryColor,
                  ),
                ),
                InkWell(
                  onTap: gameOnTap,
                  child: Icon(
                    LucideIcons.gamepad2600,
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }
}
