// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

import '../../feature/auth/app_section/presentation/view_model/cubit/navigation_bar_cubit.dart'
    as _i607;
import '../../feature/auth/login/data/repo/login_data_source_imp.dart' as _i246;
import '../../feature/auth/login/data/repo/login_repo_imp.dart' as _i678;
import '../../feature/auth/login/domain/repo/login_data_souce_interface.dart'
    as _i583;
import '../../feature/auth/login/domain/repo/login_repo_interface.dart'
    as _i671;
import '../../feature/auth/login/domain/usecase/forget_password_usecase.dart'
    as _i124;
import '../../feature/auth/login/domain/usecase/google_login_usecase.dart'
    as _i1006;
import '../../feature/auth/login/domain/usecase/login_usecase.dart' as _i248;
import '../../feature/auth/login/presentation/view_model/cubit/login_cubit.dart'
    as _i843;
import '../../feature/auth/register/data/repo/sign_up_data_source_imp.dart'
    as _i147;
import '../../feature/auth/register/data/repo/sign_up_repo_imp.dart' as _i507;
import '../../feature/auth/register/domain/repo/sign_up_data_source_interface.dart'
    as _i50;
import '../../feature/auth/register/domain/repo/sign_up_repo_interface.dart'
    as _i923;
import '../../feature/auth/register/domain/usecase/save_data_usecase.dart'
    as _i787;
import '../../feature/auth/register/domain/usecase/sign_up_usecase.dart'
    as _i51;
import '../../feature/auth/register/presentation/view_model/cubit/sign_up_cubit.dart'
    as _i478;
import '../../feature/chats/data/group_chats_data_source_imp.dart' as _i964;
import '../../feature/chats/data/group_chats_repo_imp.dart' as _i947;
import '../../feature/chats/domain/repo/group_chats_data_source_interface.dart'
    as _i734;
import '../../feature/chats/domain/repo/group_chats_repo_interface.dart'
    as _i801;
import '../../feature/chats/domain/usecase/delete_message_usecase.dart'
    as _i452;
import '../../feature/chats/domain/usecase/get_group_messages_usecase.dart'
    as _i1012;
import '../../feature/chats/domain/usecase/get_read_status_usecase.dart'
    as _i403;
import '../../feature/chats/domain/usecase/mark_message_as_read_usecase.dart'
    as _i881;
import '../../feature/chats/domain/usecase/send_group_message_usecase.dart'
    as _i341;
import '../../feature/chats/presentation/view_model/cubit/message_cubit.dart'
    as _i375;
import '../../feature/onboarding/data/repo/onboarding_data_source_imp.dart'
    as _i938;
import '../../feature/onboarding/data/repo/onboarding_repo_imp.dart' as _i959;
import '../../feature/onboarding/domain/repo/onboarding_data_source_interface.dart'
    as _i996;
import '../../feature/onboarding/domain/repo/onboarding_repo_interface.dart'
    as _i441;
import '../../feature/onboarding/domain/usecase/is_onboarding_seen_usecase.dart'
    as _i474;
import '../../feature/onboarding/domain/usecase/save_onboarding_seen_usecase.dart'
    as _i553;
import '../../feature/onboarding/presentation/view_model/cubit/onboarding_cubit.dart'
    as _i348;
import '../../feature/user_profile/data/repo/profile_data_source_imp.dart'
    as _i905;
import '../../feature/user_profile/data/repo/profile_repo_imp.dart' as _i346;
import '../../feature/user_profile/domain/repo/profile_data_source_interface.dart'
    as _i399;
import '../../feature/user_profile/domain/repo/profile_repo_interface.dart'
    as _i557;
import '../../feature/user_profile/domain/usecase/get_data_user_usecase.dart'
    as _i150;
import '../../feature/user_profile/domain/usecase/logout_usecase.dart' as _i309;
import '../../feature/user_profile/domain/usecase/update_profile_usecase.dart'
    as _i189;
import '../../feature/user_profile/presentation/view_model/cubit/profile_cubit.dart'
    as _i992;
import '../network/cloudinary/cloudinary_services.dart' as _i92;
import '../network/firebase/firebase_auth_service.dart' as _i499;
import '../network/firebase/firebase_cloud_service.dart' as _i106;
import 'service_locator.dart' as _i105;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    final networkModule = _$NetworkModule();
    gh.factory<_i607.NavigationBarCubit>(() => _i607.NavigationBarCubit());
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i116.GoogleSignIn>(() => firebaseModule.googleSignIn);
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => firebaseModule.firebaseFirestore,
    );
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio);
    gh.factory<_i996.OnboardingDataSourceInterface>(
      () => _i938.OnboardingDataSourceImp(),
    );
    gh.factory<_i734.GroupChatsDataSourceInterface>(
      () => _i964.GroupChatsDataSourceImpl(
        firestore: gh<_i974.FirebaseFirestore>(),
        auth: gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.factory<_i92.CloudinaryService>(
      () => _i92.CloudinaryService(gh<_i361.Dio>()),
    );
    gh.factory<_i801.GroupChatsRepoInterface>(
      () => _i947.GroupChatsRepoImpl(
        dataSource: gh<_i734.GroupChatsDataSourceInterface>(),
      ),
    );
    gh.factory<_i452.DeleteMessageUseCase>(
      () => _i452.DeleteMessageUseCase(
        repository: gh<_i801.GroupChatsRepoInterface>(),
      ),
    );
    gh.factory<_i1012.GetGroupMessagesUseCase>(
      () => _i1012.GetGroupMessagesUseCase(
        repository: gh<_i801.GroupChatsRepoInterface>(),
      ),
    );
    gh.factory<_i403.GetReadStatusUseCase>(
      () => _i403.GetReadStatusUseCase(
        repository: gh<_i801.GroupChatsRepoInterface>(),
      ),
    );
    gh.factory<_i881.MarkMessageAsReadUseCase>(
      () => _i881.MarkMessageAsReadUseCase(
        repository: gh<_i801.GroupChatsRepoInterface>(),
      ),
    );
    gh.factory<_i341.SendGroupMessageUseCase>(
      () => _i341.SendGroupMessageUseCase(
        repository: gh<_i801.GroupChatsRepoInterface>(),
      ),
    );
    gh.factory<_i441.OnboardingRepoInterface>(
      () => _i959.OnboardingRepoImp(gh<_i996.OnboardingDataSourceInterface>()),
    );
    gh.factory<_i499.FirebaseAuthService>(
      () => _i499.FirebaseAuthService(
        gh<_i59.FirebaseAuth>(),
        gh<_i116.GoogleSignIn>(),
      ),
    );
    gh.factory<_i106.FirestoreService>(
      () => _i106.FirestoreService(gh<_i974.FirebaseFirestore>()),
    );
    gh.factory<_i375.MessageCubit>(
      () => _i375.MessageCubit(
        getGroupMessagesUseCase: gh<_i1012.GetGroupMessagesUseCase>(),
        sendGroupMessageUseCase: gh<_i341.SendGroupMessageUseCase>(),
        firebaseAuthService: gh<_i499.FirebaseAuthService>(),
      ),
    );
    gh.factory<_i583.LoginDataSourceInterface>(
      () => _i246.LoginDataSourceImp(
        gh<_i499.FirebaseAuthService>(),
        gh<_i106.FirestoreService>(),
      ),
    );
    gh.factory<_i474.IsOnboardingSeenUseCase>(
      () => _i474.IsOnboardingSeenUseCase(gh<_i441.OnboardingRepoInterface>()),
    );
    gh.factory<_i553.SaveOnboardingSeenUseCase>(
      () =>
          _i553.SaveOnboardingSeenUseCase(gh<_i441.OnboardingRepoInterface>()),
    );
    gh.factory<_i50.SignUpDataSourceInterface>(
      () => _i147.SignUpDataSourceImp(
        gh<_i499.FirebaseAuthService>(),
        gh<_i106.FirestoreService>(),
      ),
    );
    gh.factory<_i399.ProfileDataSourceInterface>(
      () => _i905.ProfileDataSourceImp(
        gh<_i499.FirebaseAuthService>(),
        gh<_i106.FirestoreService>(),
      ),
    );
    gh.factory<_i671.LoginRepoInterface>(
      () => _i678.LoginRepoImp(gh<_i583.LoginDataSourceInterface>()),
    );
    gh.factory<_i557.ProfileRepoInterface>(
      () => _i346.ProfileRepoImp(gh<_i399.ProfileDataSourceInterface>()),
    );
    gh.factory<_i150.GetDataUserUsecase>(
      () => _i150.GetDataUserUsecase(
        profileRepoInterface: gh<_i557.ProfileRepoInterface>(),
      ),
    );
    gh.factory<_i309.LogoutUsecase>(
      () => _i309.LogoutUsecase(
        profileRepoInterface: gh<_i557.ProfileRepoInterface>(),
      ),
    );
    gh.factory<_i189.UpdateProfileUsecase>(
      () => _i189.UpdateProfileUsecase(
        profileRepoInterface: gh<_i557.ProfileRepoInterface>(),
      ),
    );
    gh.factory<_i124.ForgetPasswordUseCase>(
      () => _i124.ForgetPasswordUseCase(gh<_i671.LoginRepoInterface>()),
    );
    gh.factory<_i1006.GoogleLoginUsecase>(
      () => _i1006.GoogleLoginUsecase(gh<_i671.LoginRepoInterface>()),
    );
    gh.factory<_i923.SignUpRepoInterface>(
      () => _i507.SignUpRepoImp(gh<_i50.SignUpDataSourceInterface>()),
    );
    gh.factory<_i248.LoginUseCase>(
      () => _i248.LoginUseCase(gh<_i671.LoginRepoInterface>()),
    );
    gh.factory<_i348.OnboardingCubit>(
      () => _i348.OnboardingCubit(
        gh<_i553.SaveOnboardingSeenUseCase>(),
        gh<_i474.IsOnboardingSeenUseCase>(),
      ),
    );
    gh.factory<_i992.ProfileCubit>(
      () => _i992.ProfileCubit(
        gh<_i150.GetDataUserUsecase>(),
        gh<_i189.UpdateProfileUsecase>(),
        gh<_i309.LogoutUsecase>(),
        cloudinaryService: gh<_i92.CloudinaryService>(),
      ),
    );
    gh.factory<_i787.SaveUserDataUseCase>(
      () => _i787.SaveUserDataUseCase(gh<_i923.SignUpRepoInterface>()),
    );
    gh.factory<_i51.SignUpUseCase>(
      () => _i51.SignUpUseCase(gh<_i923.SignUpRepoInterface>()),
    );
    gh.factory<_i843.LoginCubit>(
      () => _i843.LoginCubit(
        gh<_i248.LoginUseCase>(),
        gh<_i1006.GoogleLoginUsecase>(),
        gh<_i124.ForgetPasswordUseCase>(),
      ),
    );
    gh.factory<_i478.SignUpCubit>(
      () => _i478.SignUpCubit(gh<_i51.SignUpUseCase>()),
    );
    return this;
  }
}

class _$FirebaseModule extends _i105.FirebaseModule {}

class _$NetworkModule extends _i105.NetworkModule {}
