import 'package:flutter/material.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/feature/onboarding/data/model/onboading_data_list.dart';
import 'package:qahwa/feature/onboarding/presentation/view/widgets/btn_section.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class TitleAndDescWidget extends StatelessWidget {
  const TitleAndDescWidget({
    super.key,
    required this._pageController,
    required this.currentIndex,
  });

  final PageController _pageController;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SmoothPageIndicator(
          controller: _pageController,
          count: onboardingList.length,
          effect: ExpandingDotsEffect(
            dotWidth: 10,
            dotHeight: 10,
            activeDotColor: AppColor.primaryColor,
            dotColor: AppColor.onboardingCardColor,
          ),
        ),

        verticalSpace(AppSpacing.x3),

        Text(
          onboardingList[currentIndex].title,
          style: appTheme.textTheme.labelLarge,
          textAlign: .center,
        ),
        verticalSpace(20),
        Container(
          margin: EdgeInsets.symmetric(horizontal: AppSpacing.x2),
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.x3),
          child: Text(
            onboardingList[currentIndex].description,
            style: appTheme.textTheme.labelSmall,
            textAlign: TextAlign.center,
          ),
        ),
        verticalSpace(20),
        BtnSection(currentIndex: currentIndex, pageController: _pageController),
        verticalSpace(20),
      ],
    );
  }
}
