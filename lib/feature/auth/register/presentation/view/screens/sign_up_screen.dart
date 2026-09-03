import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_app_bar.dart';
import 'package:qahwa/core/common/widgets/custom_btn_widget.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/core/utils/app_dialog.dart';
import 'package:qahwa/core/utils/app_toastfication.dart';
import 'package:qahwa/feature/auth/register/presentation/view/widgets/sign_up_text_form_field_section.dart';
import 'package:qahwa/feature/auth/register/presentation/view_model/cubit/sign_up_cubit.dart';
import 'package:qahwa/feature/auth/register/presentation/view_model/cubit/sign_up_intent.dart';
import 'package:toastification/toastification.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController passwordConfirm;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: 'hassan amr');
    emailController = TextEditingController(text: 'hassan11@gmail.com');
    passwordController = TextEditingController(text: 'hassanAMR@123');
    passwordConfirm = TextEditingController(text: 'hassanAMR@123');
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpLoading) {
            AppDialogs.showLoadingDialog(context);
            return;
          }
          if (state is SignUpSuccess) {
            Navigator.pop(context);
            AppToast.showToast(
              context: context,
              title: AppStrings.successRegisterToastMessage,
              description: AppStrings.successRegisterMessage,
              type: ToastificationType.success,
            );
            Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
          }
          if (state is SignUpFailure) {
            Navigator.pop(context);
            AppToast.showToast(
              context: context,
              title: AppStrings.errorTitle,
              description: state.message,
              type: ToastificationType.error,
            );
          }
        },
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.x2),
              child: Column(
                children: [
                  customAppBar(
                    centerTitle: true,
                    title: Text(
                      AppStrings.signUpTitle,
                      style: appTheme.textTheme.labelMedium?.copyWith(
                        fontSize: 20,
                        fontWeight: .w600,
                      ),
                    ),
                    leading: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        LucideIcons.arrowLeft,
                        color: AppColor.primaryTextColor,
                      ),
                    ),
                  ),

                  verticalSpace(8),
                  Text(
                    AppStrings.signUpMessage,
                    style: appTheme.textTheme.labelMedium,
                  ),
                  verticalSpace(32),
                  Container(
                    width: .infinity,
                    padding: AppSpacing.allX3,
                    decoration: BoxDecoration(
                      color: AppColor.layoutContainer,
                      border: Border.all(color: AppColor.shadowColor, width: 2),
                      borderRadius: BorderRadius.circular(AppSpacing.x3),
                    ),
                    child: Column(
                      crossAxisAlignment: .end,
                      children: [
                        SignUpTextFormFieldSection(
                          name: nameController,
                          email: emailController,
                          password: passwordController,
                          passwordConfirm: passwordConfirm,
                        ),

                        verticalSpace(AppSpacing.x3),
                        CustomBtnWidget(
                          onPressed: () {
                            if (!formKey.currentState!.validate()) return;
                            context.read<SignUpCubit>().intent(
                              SignUpSubmitted(
                                userName: nameController.text,
                                email: emailController.text,
                                password: passwordController.text,
                                confirmPassword: passwordConfirm.text,
                              ),
                            );
                          },
                          child: Text(
                            AppStrings.signUp,
                            style: appTheme.textTheme.labelMedium?.copyWith(
                              color: AppColor.btnTextColor,
                              fontWeight: .w500,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        verticalSpace(AppSpacing.x3),
                        Text.rich(
                          TextSpan(
                            text: AppStrings.haveAnAccount,
                            style: appTheme.textTheme.labelMedium?.copyWith(
                              fontSize: 14,
                            ),

                            children: [
                              TextSpan(
                                text: AppStrings.loginBtn,
                                style: appTheme.textTheme.labelMedium?.copyWith(
                                  fontSize: 14,
                                  color: Color(0xffF2BE8C),
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.loginRoute,
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
