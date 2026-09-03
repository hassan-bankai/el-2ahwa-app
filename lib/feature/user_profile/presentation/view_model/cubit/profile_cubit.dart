import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:qahwa/core/model/user/user_entity.dart';
import 'package:qahwa/feature/user_profile/domain/usecase/get_data_user_usecase.dart';
import 'package:qahwa/feature/user_profile/domain/usecase/logout_usecase.dart';
import 'package:qahwa/feature/user_profile/domain/usecase/update_profile_usecase.dart';
import 'package:qahwa/feature/user_profile/presentation/view_model/cubit/profile_intent.dart';

part 'profile_state.dart';

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final GetDataUserUsecase _getDataUserUsecase;
  final UpdateProfileUsecase _updateProfileUsecase;
  final LogoutUsecase _logoutUsecase;

  ProfileCubit(
    this._getDataUserUsecase,
    this._updateProfileUsecase,
    this._logoutUsecase,
  ) : super(ProfileInitial());

  Future<void> handleIntent(ProfileIntent intent) async {
    switch (intent) {
      case GetUserDataIntent():
        await getUserData();

      case EditProfileIntent():
        await editProfile(intent);

      case LogoutIntent():
        await logout();
    }
  }

  Future<void> getUserData() async {
    emit(GetUserDataLoading());

    try {
      final userEntity = await _getDataUserUsecase.invoke();

      emit(GetUserDataSuccess(userEntity: userEntity));
    } catch (e) {
      emit(GetUserDataFailure(message: e.toString()));
    }
  }

  Future<void> editProfile(EditProfileIntent intent) async {
    emit(EditProfileLoading());

    try {
      final currentUser = await _getDataUserUsecase.invoke();

      final updatedUser = UserEntity(
        uid: currentUser.uid,
        displayName: intent.name,
        email: intent.email,
        photoUrl: intent.image,
        status: currentUser.status,
        level: currentUser.level,
        gamesPlayed: currentUser.gamesPlayed,
        gamesWon: currentUser.gamesWon,
        createdAt: currentUser.createdAt,
        lastSeen: currentUser.lastSeen,
      );

      await _updateProfileUsecase.invoke(updatedUser);

      emit(EditProfileSuccess(userEntity: updatedUser));
    } catch (e) {
      emit(EditProfileFailure(message: e.toString()));
    }
  }

  Future<void> logout() async {
    emit(LogoutLoading());

    try {
      await _logoutUsecase.invoke();

      emit(LogoutSuccess());
    } catch (e) {
      emit(LogoutFailure(message: e.toString()));
    }
  }
}
