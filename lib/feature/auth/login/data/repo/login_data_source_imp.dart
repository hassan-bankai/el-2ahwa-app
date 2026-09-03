import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_model.dart';
import 'package:qahwa/core/network/firebase/firebase_auth_service.dart';
import 'package:qahwa/core/network/firebase/firebase_cloud_service.dart';
import 'package:qahwa/feature/auth/login/domain/entity/login_entity.dart';
import 'package:qahwa/feature/auth/login/domain/repo/login_data_souce_interface.dart';

@Injectable(as: LoginDataSourceInterface)
class LoginDataSourceImp implements LoginDataSourceInterface {
  final FirebaseAuthService _firebaseAuthService;
  final FirestoreService _firestoreService;

  LoginDataSourceImp(this._firebaseAuthService, this._firestoreService);

  @override
  Future<UserCredential> login(LoginEntity entity) async {
    try {
      return await _firebaseAuthService.loginWithEmailAndPassword(
        email: entity.email,
        password: entity.password,
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<UserCredential> googleLogin() async {
    try {
      final credential = await _firebaseAuthService.signInWithGoogle();

      final user = credential.user;

      if (user == null) {
        throw Exception('Google sign in failed');
      }

      final exists = await _firestoreService.userExists(user.uid);

      if (!exists) {
        final userModel = UserModel(
          uid: user.uid,
          displayName: user.displayName ?? '',
          email: user.email ?? '',
          photoUrl: user.photoURL ?? '',
          status: 'active',
          level: 0,
          gamesPlayed: 0,
          gamesWon: 0,
          createdAt: DateTime.now(),
          lastSeen: DateTime.now(),
        );

        await _firestoreService.createUser(user: userModel.toEntity());
      }

      return credential;
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<void> forgetPassword(String email) async {
    try {
      await _firebaseAuthService.forgotPassword(email: email);
    } catch (e) {
      throw Exception(e);
    }
  }
}
