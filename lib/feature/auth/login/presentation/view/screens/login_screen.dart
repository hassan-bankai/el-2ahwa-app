import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qahwa/core/common/widgets/custom_btn_widget.dart';
import 'package:qahwa/core/common/widgets/custom_divider.dart';
import 'package:qahwa/core/constant/app_assets.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/core/utils/app_dialog.dart';
import 'package:qahwa/core/utils/app_toastfication.dart';
import 'package:qahwa/feature/auth/login/presentation/view/widgets/login_text_form_field_section.dart';
import 'package:qahwa/feature/auth/login/presentation/view_model/cubit/login_cubit.dart';
import 'package:qahwa/feature/auth/login/presentation/view_model/cubit/login_intent.dart';
import 'package:toastification/toastification.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginLoading) {
            AppDialogs.showLoadingDialog(context);
            return;
          }
          if (state is LoginSuccess) {
            Navigator.pop(context);
            Navigator.pushReplacementNamed(context, AppRoutes.profileRoute);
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
        child: Padding(
          padding: EdgeInsets.only(
            top: AppSpacing.x4,
            right: AppSpacing.x2,
            left: AppSpacing.x2,
            bottom: AppSpacing.x2,
          ),
          child: SingleChildScrollView(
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
                    AppStrings.welcomeMessage,
                    style: appTheme.textTheme.labelMedium?.copyWith(
                      fontSize: 20,
                      fontWeight: .w600,
                    ),
                  ),
                  verticalSpace(AppSpacing.x3),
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
                        LoginTextFormFieldSection(
                          email: emailController,
                          password: passwordController,
                        ),
                        verticalSpace(8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.forgetPasswordRoute,
                              );
                            },
                            child: Text(
                              AppStrings.forgetPassword,
                              style: appTheme.textTheme.labelMedium?.copyWith(
                                fontWeight: .w500,
                              ),
                            ),
                          ),
                        ),
                        verticalSpace(16),
                        CustomBtnWidget(
                          onPressed: () {
                            if (!formKey.currentState!.validate()) return;
                            context.read<LoginCubit>().intent(
                              LoginSubmitted(
                                email: emailController.text,
                                password: passwordController.text,
                              ),
                            );
                          },
                          child: Text(
                            AppStrings.loginBtn,
                            style: appTheme.textTheme.labelMedium?.copyWith(
                              color: AppColor.btnTextColor,
                              fontWeight: .w500,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        verticalSpace(AppSpacing.x2),
                        CustomDivider(),
                        verticalSpace(AppSpacing.x2),
                        CustomBtnWidget(
                          onPressed: () {
                            context.read<LoginCubit>().intent(
                              GoogleLoginPressed(),
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColor.layoutContainer,
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                color: AppColor.primaryTextColor,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.x1,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              SvgPicture.asset(AppAssets.googleLogo),
                              Text(
                                AppStrings.loginWithGoogle,
                                style: appTheme.textTheme.labelMedium,
                              ),
                            ],
                          ),
                        ),
                        verticalSpace(AppSpacing.x3),
                        Text.rich(
                          TextSpan(
                            text: AppStrings.dontHaveAccount,
                            style: appTheme.textTheme.labelMedium?.copyWith(
                              fontSize: 14,
                            ),

                            children: [
                              TextSpan(
                                text: AppStrings.signUp,
                                style: appTheme.textTheme.labelMedium?.copyWith(
                                  fontSize: 14,
                                  color: Color(0xffF2BE8C),
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.signUpRoute,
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
