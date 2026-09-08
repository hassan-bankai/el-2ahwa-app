// ignore_for_file: unused_import

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/storage/local/shared_pref/shared_pref_helper.dart';
import 'package:qahwa/core/di/service_locator.dart';
import 'package:qahwa/core/routing/app_router.dart';
import 'package:qahwa/core/storage/storage_key.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/core/utils/app_bloc_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await SharedPref.init();
  await Firebase.initializeApp();
  await GoogleSignIn.instance.initialize(
    serverClientId:
        '168879166944-kp35phpg7ffcf7pkl3bmuuuatons5qfj.apps.googleusercontent.com',
  );
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: AppRoutes.gameSectionRoute,
      // initialRoute: SharedPref.getBool(StorageKey.isOnboardingSeen)
      //     ? FirebaseAuth.instance.currentUser == null
      //           ? AppRoutes.loginRoute
      //           : AppRoutes.testRoute
      //     : AppRoutes.onboardingRoute,
      theme: appTheme,
    );
  }
}
