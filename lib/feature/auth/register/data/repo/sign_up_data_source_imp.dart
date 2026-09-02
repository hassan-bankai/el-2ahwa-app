import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/core/model/user/user_model.dart';
import 'package:qahwa/core/network/firebase/firebase_auth_service.dart';
import 'package:qahwa/core/network/firebase/firebase_cloud_service.dart';
import 'package:qahwa/feature/auth/register/domain/entity/sign_up_entity.dart';
import 'package:qahwa/feature/auth/register/domain/repo/sign_up_data_source_interface.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpDataSourceInterface)
class SignUpDataSourceImp implements SignUpDataSourceInterface {
  final FirebaseAuthService _firebaseAuthService;
  final FirestoreService _firestoreService;

  SignUpDataSourceImp(this._firebaseAuthService, this._firestoreService);

  @override
  Future<UserEntity> signUp(SignUpEntity params) async {
    final credential = await _firebaseAuthService
        .createUserWithEmailAndPassword(
          email: params.email,
          password: params.password,
        );

    final user = credential.user;

    if (user == null) {
      throw Exception('User creation failed');
    }

    final userModel = UserModel(
      uid: user.uid,
      displayName: params.userName,
      email: user.email ?? params.email,
      photoUrl: '',
      status: 'active',
      level: 0,
      gamesPlayed: 0,
      gamesWon: 0,
      createdAt: DateTime.now(),
      lastSeen: DateTime.now(),
    );

    return userModel.toEntity();
  }

  @override
  Future<void> saveUserData(UserEntity params) async {
    await _firestoreService.createUser(user: params);
  }
}
