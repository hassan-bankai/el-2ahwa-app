// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  uid: json['uid'] as String,
  displayName: json['displayName'] as String,
  email: json['email'] as String,
  photoUrl: json['photoUrl'] as String,
  status: json['status'] as String,
  level: (json['level'] as num).toInt(),
  gamesPlayed: (json['gamesPlayed'] as num).toInt(),
  gamesWon: (json['gamesWon'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  lastSeen: DateTime.parse(json['lastSeen'] as String),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'uid': instance.uid,
  'displayName': instance.displayName,
  'email': instance.email,
  'photoUrl': instance.photoUrl,
  'status': instance.status,
  'level': instance.level,
  'gamesPlayed': instance.gamesPlayed,
  'gamesWon': instance.gamesWon,
  'createdAt': instance.createdAt.toIso8601String(),
  'lastSeen': instance.lastSeen.toIso8601String(),
};
