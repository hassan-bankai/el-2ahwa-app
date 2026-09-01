import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_repo_interface.dart';

@injectable
class LoginUseCase {
  final LoginRepoInterface _loginRepoInterface;
  LoginUseCase(this._loginRepoInterface);

  Future<UserCredential> invoke(LoginEntity entity) {
    return _loginRepoInterface.login(entity);
  }
}
