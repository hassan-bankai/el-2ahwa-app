import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/onboarding/domain/repo/onboarding_repo_interface.dart';

@injectable
class SaveOnboardingSeenUseCase {
  final OnboardingRepoInterface _onboardingRepoInterface;
  SaveOnboardingSeenUseCase(this._onboardingRepoInterface);
  Future<void> invoke() async {
    await _onboardingRepoInterface.saveOnboardingSeen();
  }
}
