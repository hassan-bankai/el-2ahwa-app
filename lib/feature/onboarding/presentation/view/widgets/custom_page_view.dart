import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/theme/app_color.dart';

import 'package:qahwa/feature/onboarding/data/model/onboading_data_list.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/intent_onbording.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/onboarding_cubit.dart';

class CustomPageView extends StatelessWidget {
  const CustomPageView({super.key, required this._pageController});

  final PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        onPageChanged: (value) {
          context.read<OnboardingCubit>().intent(
            IntentOnboardingPageChanged(value),
          );
        },
        controller: _pageController,
        itemCount: onboardingList.length,
        itemBuilder: (context, index) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final width = MediaQuery.sizeOf(context).width;
              final height = MediaQuery.sizeOf(context).height;

              return Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.x1),
                child: Container(
                  width: width * 0.90,
                  height: height * 0.40,

                  decoration: BoxDecoration(
                    color: AppColor.onboardingCardColor,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(color: AppColor.shadowColor, width: 1),
                  ),
                  padding: AppSpacing.allX1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Image.asset(
                      onboardingList[index].image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
