import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/gamesection/data/model/game_section_model.dart';
import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';
import 'package:qahwa/feature/gamesection/domain/repo/game_section_data_source_interface.dart';

@Injectable(as: GameSectionDataSourceInterface)
class GameSectionDataSourceImp implements GameSectionDataSourceInterface {
  @override
  Future<List<GameSectionEntity>> getGameSections() async {
    return const [
      GameModel(
        id: '1',
        title: 'شطرنج',
        imageUrl:
            'https://images.unsplash.com/photo-1529699211952-734e80c4d42b?w=600',
        category: GameCategory.group,
        playersCount: '2',
        duration: '15-30m',
        difficulty: 'صعب',
      ),
      GameModel(
        id: '2',
        title: 'دومينو',
        imageUrl:
            'https://images.unsplash.com/photo-1549465220-1a8b9238cd48?w=600',
        category: GameCategory.group,
        playersCount: '2-4',
        duration: '10-20m',
        difficulty: 'متوسط',
      ),
      GameModel(
        id: '3',
        title: 'Would You Rather',
        imageUrl:
            'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=600',
        category: GameCategory.party,
        playersCount: '3+',
        duration: '',
        difficulty: 'سهل',
      ),
      GameModel(
        id: '4',
        title: 'تحديات',
        imageUrl:
            'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=600',
        category: GameCategory.party,
        playersCount: '2+',
        duration: '',
        difficulty: 'متوسط',
      ),
      // ألعاب الحفلات المطابقة للصورة
      GameModel(
        id: 'party_1',
        title: 'Would You Rather',
        imageUrl:
            'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=600',
        category: GameCategory.party,
        playersCount: '3+',
        duration: '',
        difficulty: 'سهل',
      ),
      GameModel(
        id: 'party_2',
        title: 'تحديات',
        imageUrl:
            'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=600',
        category: GameCategory.party,
        playersCount: '2+',
        duration: '',
        difficulty: 'متوسط',
      ),
      GameModel(
        id: 'party_3',
        title: 'اسئلة سريعة',
        imageUrl:
            'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=600',
        category: GameCategory.party,
        playersCount: '2-10',
        duration: '',
        difficulty: 'متوسط',
      ),
    ];
  }
}
