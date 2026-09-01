import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_text_form_field.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/core/utils/validator.dart';

class LoginTextFormFieldSection extends StatelessWidget {
  const LoginTextFormFieldSection({super.key, this.email, this.password});
  final TextEditingController? email;
  final TextEditingController? password;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .end,
      children: [
        Text(
          AppStrings.userNameOrEmail,
          style: appTheme.textTheme.labelMedium?.copyWith(fontWeight: .w300),
        ),
        verticalSpace(8),
        CustomTextFormField(
          controller: email,
          validator: Validator.validateEmail,
          hintText: AppStrings.userNameOrEmail,
          keyboardType: TextInputType.emailAddress,
          action: TextInputAction.next,
          suffixWidget: const Icon(
            LucideIcons.userRound,
            color: AppColor.secondaryTextColor,
            weight: 2,
          ),
        ),
        verticalSpace(16),
        Text(
          AppStrings.password,
          style: appTheme.textTheme.labelMedium?.copyWith(fontWeight: .w300),
        ),
        verticalSpace(8),
        CustomTextFormField(
          isPassword: true,
          controller: password,
          validator: Validator.validatePassword,
          hintText: AppStrings.enterPassword,
          keyboardType: TextInputType.visiblePassword,
          action: TextInputAction.done,
          suffixWidget: const Icon(
            LucideIcons.lock,
            weight: 2,
            color: AppColor.secondaryTextColor,
          ),
        ),
      ],
    );
  }
}
