import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/feature/onboarding/presentation/view/widgets/custom_page_view.dart';
import 'package:qahwa/feature/onboarding/presentation/view/widgets/title_and_description_section.dart';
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
              Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
            }
          },

          child: Scaffold(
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
