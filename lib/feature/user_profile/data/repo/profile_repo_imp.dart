import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/user_profile/domain/repo/profile_data_source_interface.dart';
import 'package:qahwa/feature/user_profile/domain/repo/profile_repo_interface.dart';

@Injectable(as: ProfileRepoInterface)
class ProfileRepoImp implements ProfileRepoInterface {
  final ProfileDataSourceInterface profileDataSourceInterface;

  ProfileRepoImp(this.profileDataSourceInterface);

  @override
  Future<void> updateProfile(UserEntity userEntity) async {
    await profileDataSourceInterface.updateProfile(userEntity);
  }

  @override
  Future<void> logout() async {
    await profileDataSourceInterface.logout();
  }

  @override
  Future<UserEntity> getUserData() {
    return profileDataSourceInterface.getUserData();
  }
}
