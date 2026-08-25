import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/feature/onboarding/data/model/onboading_data_list.dart';
import 'package:qahwa/feature/onboarding/presentation/view/widgets/custom_page_view.dart';
import 'package:qahwa/feature/onboarding/presentation/view/widgets/title_and_description_section.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/intent_onbording.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/onboarding_cubit.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/onboarding_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return BlocListener<OnboardingCubit, OnboardingState>(
          listener: (context, state) {
            if (state is OnboardingCompleted) {
              Navigator.pushReplacementNamed(context, AppRoutes.testRoute);
            }
          },

          child: Scaffold(
            backgroundColor: const Color(0xFF1A120B),
            body: SafeArea(
              child: Padding(
                padding: AppSpacing.allX2,
                child: Column(
                  children: [
                    CustomPageView(pageController: _pageController),

                    BlocBuilder<OnboardingCubit, OnboardingState>(
                      builder: (context, state) {
                        final cubit = context.read<OnboardingCubit>();

                        final currentIndex = state is OnboardingPageChanged
                            ? state.index
                            : cubit.currentPageIndex;

                        return TitleAndDescWidget(
                          pageController: _pageController,
                          currentIndex: currentIndex,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class PageViewW extends StatelessWidget {
  const PageViewW({super.key, required this._pageController});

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
                    color: const Color(0xFF2B211B),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                      width: 1,
                    ),
                  ),
                  padding: AppSpacing.allX1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Image.asset(
                      onboardingList[index].image,
                      fit: BoxFit.cover,
                    ),
                  ).zoomIn(delay: const Duration(milliseconds: 500)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
