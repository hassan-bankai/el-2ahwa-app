import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/auth/register/domain/entity/sign_up_entity.dart';
import 'package:qahwa/feature/auth/register/domain/repo/sign_up_repo_interface.dart';

@injectable
class SignUpUseCase {
  final SignUpRepoInterface _repo;

  SignUpUseCase(this._repo);

  Future<UserEntity> invoke(SignUpEntity params) {
    return _repo.signUp(params);
  }
}
