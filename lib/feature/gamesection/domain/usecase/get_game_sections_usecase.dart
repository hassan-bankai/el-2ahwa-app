import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';
import 'package:qahwa/feature/gamesection/domain/repo/game_section_repo_interface.dart';

@injectable
class GetGameSectionsUseCase {
  final GameSectionRepoInterface _repo;

  GetGameSectionsUseCase(this._repo);

  Future<List<GameSectionEntity>> invoke() {
    return _repo.getGameSections();
  }
}
