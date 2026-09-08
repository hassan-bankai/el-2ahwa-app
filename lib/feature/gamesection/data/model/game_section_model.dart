import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';

class GameModel extends GameSectionEntity {
  const GameModel({
    required super.id,
    required super.title,
    required super.imageUrl,
    required super.category,
    required super.playersCount,
    required super.duration,
    required super.difficulty,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      id: json['id'],
      title: json['title'],
      imageUrl: json['image_url'],
      category: json['category'] == 'party'
          ? GameCategory.party
          : GameCategory.group,
      playersCount: json['players_count'],
      duration: json['duration'],
      difficulty: json['difficulty'],
    );
  }
}
