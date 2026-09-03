import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_data_souce_interface.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_repo_interface.dart';

@Injectable(as: LoginRepoInterface)
class LoginRepoImp implements LoginRepoInterface {
  final LoginDataSourceInterface _loginDataSource;
  LoginRepoImp(this._loginDataSource);
  @override
  Future<UserCredential> login(LoginEntity entity) {
    return _loginDataSource.login(entity);
  }

  @override
  Future<UserCredential> googleLogin() => _loginDataSource.googleLogin();

  @override
  Future<void> forgetPassword(String email) =>
      _loginDataSource.forgetPassword(email);
}
