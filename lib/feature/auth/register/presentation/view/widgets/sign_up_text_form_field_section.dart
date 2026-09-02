import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_text_form_field.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/core/utils/validator.dart';

class SignUpTextFormFieldSection extends StatelessWidget {
  const SignUpTextFormFieldSection({
    super.key,
    this.email,
    this.password,
    this.name,
    this.passwordConfirm,
  });
  final TextEditingController? email;
  final TextEditingController? password;
  final TextEditingController? name;
  final TextEditingController? passwordConfirm;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .end,
      children: [
        Text(
          AppStrings.signUpUserName,
          style: appTheme.textTheme.labelMedium?.copyWith(fontWeight: .w300),
        ),
        verticalSpace(8),
        CustomTextFormField(
          controller: name,
          validator: Validator.validateName,
          hintText: AppStrings.enterSignUpUserName,
          keyboardType: TextInputType.name,
          action: TextInputAction.next,
          suffixWidget: const Icon(
            LucideIcons.userRound,
            color: AppColor.secondaryTextColor,
            weight: 2,
          ),
        ),
        verticalSpace(16),
        Text(
          AppStrings.emailLabel,
          style: appTheme.textTheme.labelMedium?.copyWith(fontWeight: .w300),
        ),
        verticalSpace(8),
        CustomTextFormField(
          controller: email,
          validator: Validator.validateEmail,
          hintText: AppStrings.enterEmail,
          keyboardType: TextInputType.emailAddress,
          action: TextInputAction.next,
          suffixWidget: const Icon(
            LucideIcons.mail,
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
        verticalSpace(16),
        Text(
          AppStrings.confirmPassword,
          style: appTheme.textTheme.labelMedium?.copyWith(fontWeight: .w300),
        ),
        verticalSpace(8),
        CustomTextFormField(
          isPassword: true,
          controller: passwordConfirm,
          validator: (_) => Validator.validateConfirmPassword(
            passwordConfirm?.text,
            password?.text,
          ),
          hintText: AppStrings.enterConfirmPassword,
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
