import 'package:flutter/material.dart';
import 'package:qahwa/core/routing/app_routes.dart';

class AnimatedSplashScreen extends StatefulWidget {
  const AnimatedSplashScreen({super.key});

  @override
  State<AnimatedSplashScreen> createState() => _AnimatedSplashScreenState();
}

class _AnimatedSplashScreenState extends State<AnimatedSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  // =========================
  // Animations
  // =========================

  late final Animation<Offset> _coffeeSplashAnimation;
  late final Animation<Offset> _textAnimation;
  late final Animation<Offset> _coffeeCupAnimation;
  late final Animation<Offset> _chessAnimation;
  late final Animation<Offset> _dominoAnimation;
  late final Animation<Offset> _smallCupAnimation;

  late final Animation<double> _textScaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );

    // =========================
    // Coffee splash
    // From top
    // =========================

    _coffeeSplashAnimation =
        Tween<Offset>(begin: const Offset(0, -1.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.45, curve: Curves.easeOutBack),
          ),
        );

    // =========================
    // Text
    // From top
    // =========================

    _textAnimation = Tween<Offset>(begin: const Offset(0, -2), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.20, 0.65, curve: Curves.easeOutBack),
          ),
        );

    _textScaleAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.20, 0.65, curve: Curves.easeOutBack),
      ),
    );

    // =========================
    // Small coffee cup
    // From left
    // =========================

    _smallCupAnimation =
        Tween<Offset>(begin: const Offset(-2, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.35, 0.70, curve: Curves.easeOutBack),
          ),
        );

    // =========================
    // Chess
    // From right
    // =========================

    _chessAnimation = Tween<Offset>(begin: const Offset(2, 0), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.40, 0.75, curve: Curves.easeOutBack),
          ),
        );

    // =========================
    // Coffee cup
    // From bottom
    // =========================

    _coffeeCupAnimation =
        Tween<Offset>(begin: const Offset(0, 2), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.45, 0.80, curve: Curves.easeOutBack),
          ),
        );

    // =========================
    // Domino
    // From bottom
    // =========================

    _dominoAnimation =
        Tween<Offset>(begin: const Offset(0, 2), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.55, 0.90, curve: Curves.easeOutBack),
          ),
        );

    // =========================
    // Start
    // =========================

    _controller.forward();

    // =========================
    // Navigate after animation
    // =========================

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (!mounted) return;

        Navigator.pushReplacementNamed(context, AppRoutes.onboardingRoute);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ==========================================================
  // Animated Positioned Image
  // ==========================================================

  Widget _animatedImage({
    required Animation<Offset> animation,
    required String asset,
    required double width,
  }) {
    return SlideTransition(
      position: animation,
      child: Image.asset(asset, width: width, fit: BoxFit.contain),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF251A11),
      body: Center(
        child: AspectRatio(
          aspectRatio: 1728 / 960,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final height = constraints.maxHeight;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  // =================================================
                  // 1. COFFEE SPLASH
                  // Original:
                  // x ≈ 460 → 1210
                  // y ≈ 30 → 480
                  // =================================================
                  Positioned(
                    left: width * 0.265,
                    top: height * 0.03,
                    width: width * 0.435,
                    child: _animatedImage(
                      animation: _coffeeSplashAnimation,
                      asset: 'assets/images/splash/coffee.png',
                      width: width * 0.435,
                    ),
                  ),

                  // =================================================
                  // 2. QAHWA TEXT
                  // Original:
                  // x ≈ 270 → 1580
                  // y ≈ 300 → 790
                  // =================================================
                  Positioned(
                    left: width * 0.156,
                    top: height * 0.31,
                    width: width * 0.758,
                    child: ScaleTransition(
                      scale: _textScaleAnimation,
                      child: _animatedImage(
                        animation: _textAnimation,
                        asset: 'assets/images/splash/qahwa_text.png',
                        width: width * 0.758,
                      ),
                    ),
                  ),

                  // =================================================
                  // 3. SMALL CUP - LEFT
                  // Original:
                  // x ≈ 230 → 430
                  // y ≈ 570 → 850
                  // =================================================
                  Positioned(
                    left: width * 0.13,
                    top: height * 0.58,
                    width: width * 0.12,
                    child: _animatedImage(
                      animation: _smallCupAnimation,
                      asset: 'assets/images/splash/small_cup.png',
                      width: width * 0.12,
                    ),
                  ),

                  // =================================================
                  // 4. COFFEE CUP
                  // Original:
                  // x ≈ 570 → 850
                  // y ≈ 540 → 800
                  // =================================================
                  Positioned(
                    left: width * 0.33,
                    top: height * 0.55,
                    width: width * 0.17,
                    child: _animatedImage(
                      animation: _coffeeCupAnimation,
                      asset: 'assets/images/splash/coffee.png',
                      width: width * 0.17,
                    ),
                  ),

                  // =================================================
                  // 5. CHESS
                  // Original:
                  // x ≈ 850 → 1280
                  // y ≈ 540 → 800
                  // =================================================
                  Positioned(
                    left: width * 0.49,
                    top: height * 0.55,
                    width: width * 0.25,
                    child: _animatedImage(
                      animation: _chessAnimation,
                      asset: 'assets/images/splash/chess.png',
                      width: width * 0.25,
                    ),
                  ),

                  // =================================================
                  // 6. DOMINO
                  // Original:
                  // x ≈ 700 → 1450
                  // y ≈ 690 → 850
                  // =================================================
                  Positioned(
                    left: width * 0.405,
                    top: height * 0.72,
                    width: width * 0.435,
                    child: _animatedImage(
                      animation: _dominoAnimation,
                      asset: 'assets/images/splash/domino.png',
                      width: width * 0.435,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
