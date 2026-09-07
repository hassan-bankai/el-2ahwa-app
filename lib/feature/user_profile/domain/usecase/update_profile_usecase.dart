import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/user_profile/domain/repo/profile_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateProfileUsecase {
  final ProfileRepoInterface profileRepoInterface;

  UpdateProfileUsecase({required this.profileRepoInterface});

  Future<void> invoke(UserEntity userEntity) async {
    await profileRepoInterface.updateProfile(userEntity);
  }
}
