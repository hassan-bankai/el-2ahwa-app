import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/auth/register/domain/repo/sign_up_repo_interface.dart';

@injectable
class SaveUserDataUseCase {
  final SignUpRepoInterface _repo;
  SaveUserDataUseCase(this._repo);
  Future<void> invoke(UserEntity params) {
    return _repo.saveUserData(params);
  }
}
