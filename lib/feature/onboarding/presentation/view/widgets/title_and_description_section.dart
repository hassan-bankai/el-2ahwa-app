import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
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
            activeDotColor: const Color(0xffF2BE8C),
            dotColor: const Color(0xff3D332B),
          ),
        ),

        verticalSpace(AppSpacing.x3),

        Text(
          onboardingList[currentIndex].title,
          style: GoogleFonts.ibmPlexSansArabic(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: const Color(0xffF2BE8C),
          ),
          textAlign: .center,
        ),
        verticalSpace(20),
        Container(
          margin: EdgeInsets.symmetric(horizontal: AppSpacing.x2),
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.x3),
          child: Text(
            onboardingList[currentIndex].description,
            style: GoogleFonts.ibmPlexSansArabic(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 18,
            ),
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
