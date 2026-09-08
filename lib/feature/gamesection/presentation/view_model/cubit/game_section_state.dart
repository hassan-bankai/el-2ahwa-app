part of 'game_section_cubit.dart';

sealed class GameSectionState extends Equatable {
  const GameSectionState();

  @override
  List<Object?> get props => [];
}

final class GameSectionInitial extends GameSectionState {}

final class GameSectionLoading extends GameSectionState {}

final class GameSectionSuccess extends GameSectionState {
  final List<GameSectionEntity> groupSections;
  final List<GameSectionEntity> partySections;

  const GameSectionSuccess({
    required this.groupSections,
    required this.partySections,
  });

  @override
  List<Object?> get props => [groupSections, partySections];
}

final class GameSectionFailure extends GameSectionState {
  final String message;

  const GameSectionFailure(this.message);

  @override
  List<Object?> get props => [message];
}
