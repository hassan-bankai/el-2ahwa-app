import 'package:firebase_auth/firebase_auth.dart';
import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';

abstract interface class LoginRepoInterface {
  Future<UserCredential> login(LoginEntity entity);
  Future<UserCredential> googleLogin();
  Future<void> forgetPassword(String email);
}
