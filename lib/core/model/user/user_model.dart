import 'package:cloud_firestore/cloud_firestore.dart';

import 'user_entity.dart';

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

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String? ?? '',
      displayName: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      photoUrl: json['image'] as String? ?? '',
      status: json['status'] as String? ?? 'active',
      level: (json['level'] as num?)?.toInt() ?? 0,
      gamesPlayed: (json['gamesPlayed'] as num?)?.toInt() ?? 0,
      gamesWon: (json['gamesWon'] as num?)?.toInt() ?? 0,
      createdAt: _timestampToDateTime(json['createdAt']),
      lastSeen: _timestampToDateTime(json['lastSeen']),
    );
  }

  static DateTime _timestampToDateTime(dynamic value) {
    if (value is Timestamp) {
      return value.toDate();
    }

    if (value is DateTime) {
      return value;
    }

    return DateTime.now();
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': displayName,
      'email': email,
      'image': photoUrl,
      'status': status,
      'level': level,
      'gamesPlayed': gamesPlayed,
      'gamesWon': gamesWon,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastSeen': Timestamp.fromDate(lastSeen),
    };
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
}
