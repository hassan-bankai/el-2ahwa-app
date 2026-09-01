// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;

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
import '../network/firebase/firebase_auth_service.dart' as _i499;
import 'service_locator.dart' as _i105;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i116.GoogleSignIn>(() => firebaseModule.googleSignIn);
    gh.factory<_i996.OnboardingDataSourceInterface>(
      () => _i938.OnboardingDataSourceImp(),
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
    gh.factory<_i474.IsOnboardingSeenUseCase>(
      () => _i474.IsOnboardingSeenUseCase(gh<_i441.OnboardingRepoInterface>()),
    );
    gh.factory<_i553.SaveOnboardingSeenUseCase>(
      () =>
          _i553.SaveOnboardingSeenUseCase(gh<_i441.OnboardingRepoInterface>()),
    );
    gh.factory<_i583.LoginDataSourceInterface>(
      () => _i246.LoginDataSourceImp(gh<_i499.FirebaseAuthService>()),
    );
    gh.factory<_i348.OnboardingCubit>(
      () => _i348.OnboardingCubit(
        gh<_i553.SaveOnboardingSeenUseCase>(),
        gh<_i474.IsOnboardingSeenUseCase>(),
      ),
    );
    gh.factory<_i671.LoginRepoInterface>(
      () => _i678.LoginRepoImp(gh<_i583.LoginDataSourceInterface>()),
    );
    gh.factory<_i124.ForgetPasswordUseCase>(
      () => _i124.ForgetPasswordUseCase(gh<_i671.LoginRepoInterface>()),
    );
    gh.factory<_i1006.GoogleLoginUsecase>(
      () => _i1006.GoogleLoginUsecase(gh<_i671.LoginRepoInterface>()),
    );
    gh.factory<_i248.LoginUseCase>(
      () => _i248.LoginUseCase(gh<_i671.LoginRepoInterface>()),
    );
    gh.factory<_i843.LoginCubit>(
      () => _i843.LoginCubit(
        gh<_i248.LoginUseCase>(),
        gh<_i1006.GoogleLoginUsecase>(),
        gh<_i124.ForgetPasswordUseCase>(),
      ),
    );
    return this;
  }
}

class _$FirebaseModule extends _i105.FirebaseModule {}
