import 'package:flutter/material.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/storage/local/shared_pref/shared_pref_helper.dart';
import 'package:qahwa/core/di/service_locator.dart';
import 'package:qahwa/core/routing/app_router.dart';
import 'package:qahwa/core/storage/storage_key.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPref.init();
  await configureDependencies();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: AppRoutes.loginRoute,
      //initialRoute:
      //SharedPref.getBool(StorageKey.isOnboardingSeen)
      //  ? AppRoutes.loginRoute
      // : AppRoutes.onboardingRoute,
      theme: ThemeData(scaffoldBackgroundColor: AppColor.backgroundColor),
    );
  }
}
