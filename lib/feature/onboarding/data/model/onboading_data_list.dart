import 'package:qahwa/core/constant/app_assets.dart';
import 'package:qahwa/core/constant/app_titles.dart';
import 'onboarding_model.dart';

class OnboadingDataList {
  final List<OnboardingModel> onboardingList = [
    OnboardingModel(
      image: AppAssets.onboardingImage1,
      title: AppTitles.onboardingTitle1,
      description: AppDescriptions.onboardingDescription1,
    ),
    OnboardingModel(
      image: AppAssets.onboardingImage3,
      title: AppTitles.onboardingTitle2,
      description: AppDescriptions.onboardingDescription2,
    ),
    OnboardingModel(
      image: AppAssets.onboardingImage2,
      title: AppTitles.onboardingTitle3,
      description: AppDescriptions.onboardingDescription3,
    ),
  ];
}
