import 'package:qahwa/core/model/user/user_entity.dart';

abstract interface class ProfileRepoInterface {
  Future<void> updateProfile(UserEntity userEntity);
  Future<void> logout();
  Future<UserEntity> getUserData();
}
