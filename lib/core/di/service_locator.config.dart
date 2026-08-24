// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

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

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i996.OnboardingDataSourceInterface>(
      () => _i938.OnboardingDataSourceImp(),
    );
    gh.factory<_i441.OnboardingRepoInterface>(
      () => _i959.OnboardingRepoImp(gh<_i996.OnboardingDataSourceInterface>()),
    );
    gh.factory<_i474.IsOnboardingSeenUseCase>(
      () => _i474.IsOnboardingSeenUseCase(gh<_i441.OnboardingRepoInterface>()),
    );
    gh.factory<_i553.SaveOnboardingSeenUseCase>(
      () =>
          _i553.SaveOnboardingSeenUseCase(gh<_i441.OnboardingRepoInterface>()),
    );
    gh.factory<_i348.OnboardingCubitCubit>(
      () => _i348.OnboardingCubitCubit(
        gh<_i553.SaveOnboardingSeenUseCase>(),
        gh<_i474.IsOnboardingSeenUseCase>(),
      ),
    );
    return this;
  }
}
