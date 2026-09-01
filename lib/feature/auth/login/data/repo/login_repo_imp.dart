import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/auth/login/data/repo/login_data_source_imp.dart';
import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_repo_interface.dart';

@Injectable(as: LoginRepoInterface)
class LoginRepoImp implements LoginRepoInterface {
  final LoginDataSourceImp _loginDataSourceImp;
  LoginRepoImp(this._loginDataSourceImp);
  @override
  Future<UserCredential> login(LoginEntity entity) {
    return _loginDataSourceImp.login(entity);
  }

  @override
  Future<UserCredential> googleLogin() => _loginDataSourceImp.googleLogin();

  @override
  Future<void> forgetPassword(String email) =>
      _loginDataSourceImp.forgetPassword(email);
}
