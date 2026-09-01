import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/core/network/firebase/firebase_auth_service.dart';
import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_data_souce_interface.dart';

@Injectable(as: LoginDataSourceInterface)
class LoginDataSourceImp implements LoginDataSourceInterface {
  final FirebaseAuthService _firebaseAuthService;
  LoginDataSourceImp(this._firebaseAuthService);
  @override
  Future<UserCredential> login(LoginEntity entity) async {
    try {
      return await _firebaseAuthService.loginWithEmailAndPassword(
        email: entity.email,
        password: entity.password,
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<UserCredential> googleLogin() async {
    try {
      return await _firebaseAuthService.signInWithGoogle();
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<void> forgetPassword(String email) async {
    try {
      await _firebaseAuthService.forgotPassword(email: email);
    } catch (e) {
      throw Exception(e);
    }
  }
}
