import 'package:equatable/equatable.dart';

sealed class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object> get props => [];
}

final class OnboardingInitial extends OnboardingState {}

final class OnboardingPageChanged extends OnboardingState {
  final int index;
  const OnboardingPageChanged(this.index);
}

final class OnboardingSaving extends OnboardingState {
  const OnboardingSaving(this.hasVisited);
  final bool hasVisited;
}

final class OnboardingCompleted extends OnboardingState {}

final class OnboardingError extends OnboardingState {
  final String message;

  const OnboardingError(this.message);
}
