import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_repo_interface.dart';

@injectable
class GoogleLoginUsecase {
  final LoginRepoInterface _repo;
  GoogleLoginUsecase(this._repo);
  Future<UserCredential> invoke() {
    return _repo.googleLogin();
  }
}
