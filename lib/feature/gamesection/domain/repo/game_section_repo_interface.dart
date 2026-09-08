import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';

abstract interface class GameSectionRepoInterface {
  Future<List<GameSectionEntity>> getGameSections();
}
