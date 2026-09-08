import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';
import 'package:qahwa/feature/gamesection/domain/usecase/get_game_sections_usecase.dart';
import 'package:qahwa/feature/gamesection/presentation/view_model/cubit/game_section_intent.dart';

part 'game_section_state.dart';

@injectable
class GameSectionCubit extends Cubit<GameSectionState> {
  final GetGameSectionsUseCase _getGameSectionsUseCase;

  GameSectionCubit(this._getGameSectionsUseCase) : super(GameSectionInitial());

  Future<void> handleIntent(GameSectionIntent intent) async {
    switch (intent) {
      case GetGameSectionsIntent():
        await getGameSections();
    }
  }

  Future<void> getGameSections() async {
    emit(GameSectionLoading());

    try {
      final gameSections = await _getGameSectionsUseCase.invoke();
      final group = gameSections
          .where((game) => game.category == GameCategory.group)
          .toList();
      final party = gameSections
          .where((game) => game.category == GameCategory.party)
          .toList();
      emit(GameSectionSuccess(groupSections: group, partySections: party));
    } catch (e) {
      emit(GameSectionFailure(e.toString()));
    }
  }
}
