import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_btn_widget.dart';
import 'package:qahwa/core/common/widgets/custom_text_form_field.dart';
import 'package:qahwa/core/constant/app_assets.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/core/utils/app_dialog.dart';
import 'package:qahwa/core/utils/app_toastfication.dart';
import 'package:qahwa/core/utils/validator.dart';
import 'package:qahwa/feature/auth/login/presentation/view_model/cubit/login_cubit.dart';
import 'package:qahwa/feature/auth/login/presentation/view_model/cubit/login_intent.dart';
import 'package:toastification/toastification.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 32,
        backgroundColor: AppColor.backgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            LucideIcons.arrowLeft,
            color: AppColor.primaryTextColor,
          ),
        ),
      ),
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginLoading) {
            AppDialogs.showLoadingDialog(context);
            return;
          }
          if (state is LoginSuccess) {
            Navigator.pop(context);
            AppToast.showToast(
              context: context,
              title: AppStrings.successTitle,
              description: AppStrings.forgetPasswordSuccess,
              type: ToastificationType.success,
            );
            Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
          }
          if (state is LoginFailure) {
            Navigator.pop(context);
            AppToast.showToast(
              context: context,
              title: AppStrings.errorTitle,
              description: state.message,
              type: ToastificationType.error,
            );
          }
        },
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Container(
                height: 150,
                alignment: Alignment.center,
                child: Image.asset(AppAssets.logoImage),
              ),
              Text(
                AppStrings.forgetPasswordTitle,
                style: appTheme.textTheme.labelMedium?.copyWith(
                  fontSize: 20,
                  fontWeight: .w600,
                ),
              ),
              verticalSpace(8),
              Text(
                AppStrings.forgetPasswordDescription,
                textAlign: TextAlign.end,
                style: appTheme.textTheme.labelMedium?.copyWith(fontSize: 14),
              ),
              verticalSpace(AppSpacing.x3),
              CustomTextFormField(
                controller: email,
                validator: Validator.validateEmail,
                hintText: AppStrings.enterEmail,
                keyboardType: TextInputType.emailAddress,
                action: TextInputAction.done,
                suffixWidget: const Icon(
                  LucideIcons.mailOpen,
                  color: AppColor.secondaryTextColor,
                  weight: 2,
                ),
              ),
              verticalSpace(AppSpacing.x3),
              CustomBtnWidget(
                onPressed: () {
                  if (!formKey.currentState!.validate()) return;
                  context.read<LoginCubit>().intent(
                    ForgotPasswordSubmitted(email: email.text),
                  );
                },
                child: Text(
                  AppStrings.done,
                  style: appTheme.textTheme.labelMedium?.copyWith(
                    color: AppColor.btnTextColor,
                    fontWeight: .w500,
                    fontSize: 20,
                  ),
                ),
              ),
              verticalSpace(AppSpacing.x2),
            ],
          ),
        ),
      ),
    );
  }
}
