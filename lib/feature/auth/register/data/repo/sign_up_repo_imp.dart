import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/auth/register/domain/entity/sign_up_entity.dart';
import 'package:qahwa/feature/auth/register/domain/repo/sign_up_data_source_interface.dart';
import 'package:qahwa/feature/auth/register/domain/repo/sign_up_repo_interface.dart';

@Injectable(as: SignUpRepoInterface)
class SignUpRepoImp implements SignUpRepoInterface {
  final SignUpDataSourceInterface _dataSource;

  SignUpRepoImp(this._dataSource);

  @override
  Future<UserEntity> signUp(SignUpEntity params) async {
    final user = await _dataSource.signUp(params);
    await _dataSource.saveUserData(user);
    return user;
  }

  @override
  Future<void> saveUserData(UserEntity params) async {
    await _dataSource.saveUserData(params);
  }
}
