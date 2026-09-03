import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_repo_interface.dart';

@injectable
class ForgetPasswordUseCase {
  final LoginRepoInterface _repo;
  ForgetPasswordUseCase(this._repo);
  Future<void> invoke(String email) {
    return _repo.forgetPassword(email);
  }
}
