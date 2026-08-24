import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/onboarding/domain/usecase/is_onboarding_seen_usecase.dart';
import 'package:qahwa/feature/onboarding/domain/usecase/save_onboarding_seen_usecase.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/intent_onbording.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/onboarding_state.dart';

@injectable
class OnboardingCubitCubit extends Cubit<OnboardingState> {
  OnboardingCubitCubit(
    this.saveOnboardingSeenUseCase,
    this.isOnboardingSeenUseCase,
  ) : super(OnboardingInitial());
  final SaveOnboardingSeenUseCase saveOnboardingSeenUseCase;
  final IsOnboardingSeenUseCase isOnboardingSeenUseCase;
  int currentPageIndex = 0;
  void changePage(int index) {
    currentPageIndex = index;
    emit(OnboardingPageChanged(index));
  }

  Future<void> _finishOnboarding() async {
    emit(OnboardingSaving(true));
    try {
      await saveOnboardingSeenUseCase.invoke();
      emit(OnboardingCompleted());
    } catch (e) {
      emit(OnboardingError(e.toString()));
    }
  }

  Future<void> _isOnboardingSeen() async {
    // emit(OnboardingSaving(true));
    try {
      var isSeen = isOnboardingSeenUseCase.invoke();
      emit(OnboardingSaving(isSeen));
      // emit(OnboardingCompleted());
    } catch (e) {
      emit(OnboardingError(e.toString()));
    }
  }

  void intent(OnboardingIntent intent) {
    switch (intent) {
      case IntentOnboardingPageChanged():
        changePage(intent.index);
      case IntentFinishOnboarding():
        _finishOnboarding();
      case IntentIsOnboardingSeen():
        _isOnboardingSeen();
    }
  }
}
