import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/onboarding/domain/repo/onboarding_repo_interface.dart';

@injectable
class IsOnboardingSeenUseCase {
  final OnboardingRepoInterface _onboardingRepoInterface;
  IsOnboardingSeenUseCase(this._onboardingRepoInterface);
  bool invoke() {
    return _onboardingRepoInterface.isOnboardingSeen();
  }
}
