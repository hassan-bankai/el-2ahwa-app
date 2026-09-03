import 'package:injectable/injectable.dart';
import 'package:qahwa/feature/user_profile/domain/repo/profile_repo_interface.dart';

@injectable
class LogoutUsecase {
  final ProfileRepoInterface profileRepoInterface;

  LogoutUsecase({required this.profileRepoInterface});

  Future<void> invoke() async {
    await profileRepoInterface.logout();
  }
}
