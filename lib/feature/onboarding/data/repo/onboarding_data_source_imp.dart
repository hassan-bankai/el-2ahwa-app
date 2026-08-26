import 'package:injectable/injectable.dart';
import 'package:qahwa/core/storage/local/shared_pref/shared_pref_helper.dart';
import 'package:qahwa/core/storage/storage_key.dart';

import 'package:qahwa/feature/onboarding/domain/repo/onboarding_data_source_interface.dart';

@Injectable(as: OnboardingDataSourceInterface)
class OnboardingDataSourceImp implements OnboardingDataSourceInterface {
  @override
  bool isOnboardingSeen() {
    return SharedPref.getBool(StorageKey.isOnboardingSeen);
  }

  @override
  Future<void> saveOnboardingSeen() async {
    await SharedPref.saveBool(StorageKey.isOnboardingSeen, true);
  }
}
