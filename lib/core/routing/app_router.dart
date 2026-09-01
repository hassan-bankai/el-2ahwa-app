import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/di/service_locator.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/feature/auth/login/presentation/view/screens/forget_password_screen.dart';
import 'package:qahwa/feature/auth/login/presentation/view/screens/login_screen.dart';
import 'package:qahwa/feature/auth/login/presentation/view_model/cubit/login_cubit.dart';

import 'package:qahwa/feature/onboarding/presentation/view/screens/onboarding_screen.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/onboarding_cubit.dart';
import 'package:qahwa/test.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboardingRoute:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => serviceLocator<OnboardingCubit>(),
            child: const OnboardingScreen(),
          ),
        );
      case AppRoutes.loginRoute:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => serviceLocator<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case AppRoutes.forgetPasswordRoute:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => serviceLocator<LoginCubit>(),
            child: const ForgetPasswordScreen(),
          ),
        );
      default:
        return MaterialPageRoute(builder: (context) => const TestScreen());
    }
  }
}
