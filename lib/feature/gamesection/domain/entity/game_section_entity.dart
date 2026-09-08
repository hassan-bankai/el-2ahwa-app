enum GameCategory { group, party }

class GameSectionEntity {
  final String id;
  final String title;
  final String imageUrl;
  final GameCategory category;
  final String playersCount;
  final String duration;
  final String difficulty;

  const GameSectionEntity({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.category,
    required this.playersCount,
    required this.duration,
    required this.difficulty,
  });
}
