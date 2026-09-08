import 'package:flutter/material.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/common/screens/splash/qahwa_splash_c_layers.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return QahwaSplashLayers(
      motionBlur: false,
      widthFactor: 1.0,
      maxWidth: 380,
      footer: null,
      onFinished: () {
        Navigator.pushReplacementNamed(context, AppRoutes.onboardingRoute);
      },
    );
  }
}
