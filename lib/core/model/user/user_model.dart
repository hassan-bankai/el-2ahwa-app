import 'package:json_annotation/json_annotation.dart';
import 'user_entity.dart';

part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.displayName,
    required super.email,
    required super.photoUrl,
    required super.status,
    required super.level,
    required super.gamesPlayed,
    required super.gamesWon,
    required super.createdAt,
    required super.lastSeen,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  @override
  UserModel copyWith({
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
    return UserModel(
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

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      uid: entity.uid,
      displayName: entity.displayName,
      email: entity.email,
      photoUrl: entity.photoUrl,
      status: entity.status,
      level: entity.level,
      gamesPlayed: entity.gamesPlayed,
      gamesWon: entity.gamesWon,
      createdAt: entity.createdAt,
      lastSeen: entity.lastSeen,
    );
  }
  UserEntity toEntity() {
    return UserEntity(
      uid: uid,
      displayName: displayName,
      email: email,
      photoUrl: photoUrl,
      status: status,
      level: level,
      gamesPlayed: gamesPlayed,
      gamesWon: gamesWon,
      createdAt: createdAt,
      lastSeen: lastSeen,
    );
  }
}
