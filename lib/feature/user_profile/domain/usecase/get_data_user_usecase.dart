import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/user_profile/domain/repo/profile_repo_interface.dart';

@injectable
class GetDataUserUsecase {
  final ProfileRepoInterface profileRepoInterface;

  GetDataUserUsecase({required this.profileRepoInterface});

  Future<UserEntity> invoke() async {
    return await profileRepoInterface.getUserData();
  }
}
