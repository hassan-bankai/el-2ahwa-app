class UserEntity {
  final String uid;
  final String displayName;
  final String email;
  final String photoUrl;
  final String status;
  final int level;
  final int gamesPlayed;
  final int gamesWon;
  final DateTime createdAt;
  final DateTime lastSeen;

  const UserEntity({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.photoUrl,
    required this.status,
    required this.level,
    required this.gamesPlayed,
    required this.gamesWon,
    required this.createdAt,
    required this.lastSeen,
  });

  UserEntity copyWith({
    String? uid,
    String? displayName,
    String? email,
    String? photoUrl,
    String? status,
    int? level,
    int? gamesPlayed,
    int? gamesWon,
    DateTime? createdAt,
    DateTime? lastSeen,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      status: status ?? this.status,
      level: level ?? this.level,
      gamesPlayed: gamesPlayed ?? this.gamesPlayed,
      gamesWon: gamesWon ?? this.gamesWon,
      createdAt: createdAt ?? this.createdAt,
      lastSeen: lastSeen ?? this.lastSeen,
    );
  }
}
