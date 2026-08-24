import 'package:flutter/material.dart';
import 'package:qahwa/core/constant/app_assets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [Image.asset(AppAssets.onboardingImage1)]),
    );
  }
}
