import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_decoration.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/feature/onboarding/data/model/onboading_data_list.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/onboarding_cubit.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/intent_onbording.dart';

class BtnSection extends StatelessWidget {
  const BtnSection({
    super.key,
    required this.currentIndex,
    required this._pageController,
  });

  final int currentIndex;
  final PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CommonBtn(
          title: AppStrings.skip,
          onTap: () {
            context.read<OnboardingCubit>().intent(IntentFinishOnboarding());
            Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
          },
          color: AppColor.backgroundColor,

          textColor: AppColor.secondaryBtnTextColor,
          boxShadow: [],
        ),
        Spacer(),
        CommonBtn(
          boxShadow: AppDecoration.commonBtnDecoration.boxShadow,
          title: currentIndex == onboardingList.length - 1
              ? AppStrings.start
              : AppStrings.next,
          onTap: () {
            final isLastPage = currentIndex == onboardingList.length - 1;

            final cubit = context.read<OnboardingCubit>();

            if (isLastPage) {
              cubit.intent(IntentFinishOnboarding());

              Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
              return;
            }

            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
        ),
      ],
    );
  }
}

class CommonBtn extends StatelessWidget {
  final Function()? onTap;
  final List<BoxShadow>? boxShadow;
  final String title;
  final Color? color;
  final Color? textColor;
  const CommonBtn({
    super.key,
    required this.title,
    this.onTap,
    this.boxShadow,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,

        child: Container(
          alignment: .center,
          height: 50,
          decoration: AppDecoration.commonBtnDecoration.copyWith(
            boxShadow: boxShadow,
            color: color ?? AppColor.primaryColor,
          ),
          child: Text(
            title,
            textAlign: .center,
            style: appTheme.textTheme.displayMedium?.copyWith(
              color: textColor ?? AppColor.primaryBtnTextColor,
            ),
          ),
        ),
      ),
    );
  }
}
