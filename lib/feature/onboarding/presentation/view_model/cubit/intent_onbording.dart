sealed class OnboardingIntent {}

final class IntentOnboardingPageChanged extends OnboardingIntent {
  final int index;

  IntentOnboardingPageChanged(this.index);
}

final class IntentFinishOnboarding extends OnboardingIntent {}

final class IntentIsOnboardingSeen extends OnboardingIntent {}
