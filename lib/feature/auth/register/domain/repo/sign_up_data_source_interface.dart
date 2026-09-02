import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/auth/register/domain/entity/sign_up_entity.dart';

abstract interface class SignUpDataSourceInterface {
  Future<UserEntity> signUp(SignUpEntity params);
  Future<void> saveUserData(UserEntity params);
}
