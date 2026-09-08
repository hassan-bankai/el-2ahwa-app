import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';
import 'package:qahwa/feature/gamesection/domain/repo/game_section_data_source_interface.dart';
import 'package:qahwa/feature/gamesection/domain/repo/game_section_repo_interface.dart';

@Injectable(as: GameSectionRepoInterface)
class GameSectionRepoImp implements GameSectionRepoInterface {
  final GameSectionDataSourceInterface _dataSource;

  GameSectionRepoImp(this._dataSource);

  @override
  Future<List<GameSectionEntity>> getGameSections() {
    return _dataSource.getGameSections();
  }
}
