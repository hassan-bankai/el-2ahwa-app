import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/common/screens/splash/splash_screen.dart';
import 'package:qahwa/core/di/service_locator.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/feature/auth/app_section/presentation/view/screens/app_section.dart';
import 'package:qahwa/feature/auth/app_section/presentation/view_model/cubit/navigation_bar_cubit.dart';
import 'package:qahwa/feature/auth/login/presentation/view/screens/forget_password_screen.dart';
import 'package:qahwa/feature/auth/login/presentation/view/screens/login_screen.dart';
import 'package:qahwa/feature/auth/login/presentation/view_model/cubit/login_cubit.dart';
import 'package:qahwa/feature/auth/register/presentation/view/screens/sign_up_screen.dart';
import 'package:qahwa/feature/auth/register/presentation/view_model/cubit/sign_up_cubit.dart';
import 'package:qahwa/feature/chats/presentation/view/screens/chat_screen.dart';
import 'package:qahwa/feature/chats/presentation/view_model/cubit/message_cubit.dart';
import 'package:qahwa/feature/onboarding/presentation/view/screens/onboarding_screen.dart';
import 'package:qahwa/feature/onboarding/presentation/view_model/cubit/onboarding_cubit.dart';
import 'package:qahwa/feature/user_profile/presentation/view/screens/profile_screen.dart';
import 'package:qahwa/feature/user_profile/presentation/view/screens/update_profile.dart';
import 'package:qahwa/feature/user_profile/presentation/view_model/cubit/profile_cubit.dart';
import 'package:qahwa/feature/user_profile/presentation/view_model/cubit/profile_intent.dart';
import 'package:qahwa/test.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboardingRoute:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) => serviceLocator<OnboardingCubit>(),
            child: const OnboardingScreen(),
          ),
        );

      case AppRoutes.loginRoute:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) => serviceLocator<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );

      case AppRoutes.forgetPasswordRoute:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) => serviceLocator<LoginCubit>(),
            child: const ForgetPasswordScreen(),
          ),
        );
      case AppRoutes.signUpRoute:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) => serviceLocator<SignUpCubit>(),
            child: const SignUpScreen(),
          ),
        );

      case AppRoutes.profileRoute:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) =>
                serviceLocator<ProfileCubit>()
                  ..handleIntent(GetUserDataIntent()),
            child: const ProfileScreen(),
          ),
        );
      case AppRoutes.updateProfileRoute:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) => serviceLocator<ProfileCubit>(),
            child: const UpdateProfileScreen(),
          ),
        );
      case AppRoutes.splashRoute:
        return _fadeRoute(settings, const SplashScreen());
      case AppRoutes.chatRoute:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) => serviceLocator<MessageCubit>(),
            child: const ChatScreen(),
          ),
        );
      case AppRoutes.appSection:
        return _fadeRoute(
          settings,
          BlocProvider(
            create: (context) => serviceLocator<NavigationBarCubit>(),
            child: const AppSection(),
          ),
        );
      default:
        return _fadeRoute(settings, const TestScreen());
    }
  }

  static PageRouteBuilder _fadeRoute(RouteSettings settings, Widget page) {
    return PageRouteBuilder(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 200),
      reverseTransitionDuration: const Duration(milliseconds: 200),

      pageBuilder: (context, animation, secondaryAnimation) {
        return page;
      },

      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        );
      },
    );
  }
}
