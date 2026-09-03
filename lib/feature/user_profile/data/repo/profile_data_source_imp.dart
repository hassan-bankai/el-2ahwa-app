import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/core/model/user/user_model.dart';
import 'package:qahwa/core/network/firebase/firebase_auth_service.dart';
import 'package:qahwa/core/network/firebase/firebase_cloud_service.dart';
import 'package:qahwa/feature/user_profile/domain/repo/profile_data_source_interface.dart';

@Injectable(as: ProfileDataSourceInterface)
class ProfileDataSourceImp implements ProfileDataSourceInterface {
  final FirebaseAuthService _firebaseAuthService;
  final FirestoreService _firestoreService;

  ProfileDataSourceImp(this._firebaseAuthService, this._firestoreService);
  @override
  Future<void> updateProfile(UserEntity userEntity) async {
    final user = _firebaseAuthService.currentUser;
    if (user == null) {
      throw Exception('User is not logged in');
    }
    final data = await _firestoreService.getUser(user.uid);
    if (data == null) {
      throw Exception('User data not found');
    }

    await _firestoreService.updateUser(
      uid: user.uid,
      name: userEntity.displayName,
      image: userEntity.photoUrl,
    );
  }

  @override
  Future<void> logout() async {
    await _firebaseAuthService.logOut();
  }

  @override
  Future<UserEntity> getUserData() async {
    final user = _firebaseAuthService.currentUser;
    if (user == null) {
      throw Exception('User is not logged in');
    }
    final data = await _firestoreService.getUser(user.uid);
    if (data == null) {
      throw Exception('User data not found');
    }
    final userModel = UserModel.fromJson(data);

    return userModel.toEntity();
  }
}
