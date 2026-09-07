part of 'profile_cubit.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

final class ProfileInitial extends ProfileState {}

final class GetUserDataLoading extends ProfileState {}

final class GetUserDataSuccess extends ProfileState {
  final UserEntity userEntity;

  const GetUserDataSuccess({required this.userEntity});

  @override
  List<Object?> get props => [userEntity];
}

final class GetUserDataFailure extends ProfileState {
  final String message;

  const GetUserDataFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

final class EditProfileLoading extends ProfileState {}

final class EditProfileSuccess extends ProfileState {
  final UserEntity userEntity;

  const EditProfileSuccess({required this.userEntity});

  @override
  List<Object?> get props => [userEntity];
}

final class EditProfileFailure extends ProfileState {
  final String message;

  const EditProfileFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

final class LogoutLoading extends ProfileState {}

final class LogoutSuccess extends ProfileState {}

final class LogoutFailure extends ProfileState {
  final String message;

  const LogoutFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
