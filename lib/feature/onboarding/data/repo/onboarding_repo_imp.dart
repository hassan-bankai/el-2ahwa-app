import 'package:injectable/injectable.dart';

import 'package:qahwa/feature/onboarding/domain/repo/onboarding_data_source_interface.dart';
import 'package:qahwa/feature/onboarding/domain/repo/onboarding_repo_interface.dart';

@Injectable(as: OnboardingRepoInterface)
class OnboardingRepoImp implements OnboardingRepoInterface {
  final OnboardingDataSourceInterface onboardingDataSourceInterface;
  OnboardingRepoImp(this.onboardingDataSourceInterface);
  @override
  bool isOnboardingSeen() {
    return onboardingDataSourceInterface.isOnboardingSeen();
  }

  @override
  Future<void> saveOnboardingSeen() async {
    return onboardingDataSourceInterface.saveOnboardingSeen();
  }
}
