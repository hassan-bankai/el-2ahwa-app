import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'qahwa_common.dart';

class _Shard {
  const _Shard({
    required this.asset,
    required this.cx,
    required this.cy,
    required this.spin,
    required this.startScale,
    required this.delayMs,
  });

  /// مسار الـ PNG.
  final String asset;

  /// مركز العنصر جوه الكانفس (0..1). دي متقاسة من الأصول نفسها،
  /// وبتستخدم في حاجتين: محور الدوران، واتجاه الدخول.
  final double cx, cy;

  /// الدوران الابتدائي بالـ turns (لفّة كاملة = 1.0). ±0.15 ≈ ±54°.
  final double spin;

  /// الحجم الابتدائي. أصغر = إحساس إن القطعة جاية من بعيد.
  final double startScale;

  /// تأخير دخول القطعة بالملي ثانية (الـ stagger).
  final int delayMs;

  Alignment get pivot => pivotFor(cx, cy);
  Offset get from => flyFrom(cx, cy, distance: 1.30);
}

/// ترتيب الرسم من ورا لقدّام. الترتيب مش بيأثر على الفريم الأخير
/// (لأن الطبقات مش متداخلة) — بس بيأثر أثناء الطيران.
const List<_Shard> _shards = [
  _Shard(
    asset: 'assets/splash/layers/text.png',
    cx: 0.5449,
    cy: 0.2389,
    spin: -0.11,
    startScale: 0.58,
    delayMs: 430,
  ),
  _Shard(
    asset: 'assets/splash/layers/chess.png',
    cx: 0.6981,
    cy: 0.5993,
    spin: 0.15,
    startScale: 0.45,
    delayMs: 90,
  ),
  _Shard(
    asset: 'assets/splash/layers/juice.png',
    cx: 0.8540,
    cy: 0.4299,
    spin: -0.17,
    startScale: 0.42,
    delayMs: 260,
  ),
  _Shard(
    asset: 'assets/splash/layers/cup.png',
    cx: 0.2528,
    cy: 0.5378,
    spin: 0.18,
    startScale: 0.50,
    delayMs: 340,
  ),
  _Shard(
    asset: 'assets/splash/layers/tea.png',
    cx: 0.1006,
    cy: 0.6784,
    spin: -0.22,
    startScale: 0.40,
    delayMs: 180,
  ),
  _Shard(
    asset: 'assets/splash/layers/dominoes.png',
    cx: 0.5433,
    cy: 0.8140,
    spin: 0.20,
    startScale: 0.44,
    delayMs: 0,
  ),
];

// -----------------------------------------------------------------------------
//  الويدجت
// -----------------------------------------------------------------------------
class QahwaSplashLayers extends StatefulWidget {
  const QahwaSplashLayers({
    super.key,
    this.onFinished,
    this.motionBlur = true,
    this.widthFactor = 0.76,
    this.maxWidth = 400,
    this.footer,
  });

  /// بيتنادى بعد ما الأنيميشن يخلص — حط فيه الـ navigation.
  final VoidCallback? onFinished;

  /// blur خفيف على القطعة وهي طايرة (motion blur). اقفله لو الأداء بايظ
  /// على أجهزة ضعيفة — ImageFiltered على 6 طبقات مش رخيص.
  final bool motionBlur;

  final double widthFactor;
  final double maxWidth;
  final Widget? footer;

  @override
  State<QahwaSplashLayers> createState() => _QahwaSplashLayersState();
}

class _QahwaSplashLayersState extends State<QahwaSplashLayers> {
  bool _ready = false;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_ready) return;
    // بنحمّل كل الصور في الميموري الأول. من غير الخطوة دي أول فريم بيبقى
    // فاضي والقطع بتـ"نطّ" ظاهرة فجأة وهي في نص الطريق.
    Future.wait(
      _shards.map((s) => precacheImage(AssetImage(s.asset), context)),
    ).whenComplete(() {
      if (!mounted) return;
      setState(() => _ready = true);
      _timer = Timer(kSplashTotal, () => widget.onFinished?.call());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return QahwaStage(
      widthFactor: widget.widthFactor,
      maxWidth: widget.maxWidth,
      footer: widget.footer,
      glow: !_ready
          ? const SizedBox.shrink()
          : const QahwaGlow()
                .animate()
                .fadeIn(delay: 820.ms, duration: 620.ms, curve: Curves.easeOut)
                .then()
                .fade(begin: 1, end: 0.35, delay: 900.ms, duration: 900.ms),
      builder: (context, box) {
        if (!_ready) return const SizedBox.shrink();
        return _buildShards();
      },
    );
  }

  Widget _buildShards() {
    final stack = Stack(
      clipBehavior: Clip.none,
      children: [for (final s in _shards) _shardWidget(s)],
    );

    // الرجّة النهائية: نبضة حجم واحدة على اللوجو كله لما كل القطع تستقر،
    // بعدها لمعة shimmer بتمر على اللوجو.
    return stack
        .animate()
        .custom(
          delay: kSettleDelay,
          duration: kSettleDuration,
          curve: Curves.easeOut,
          builder: (_, value, child) => Transform.scale(
            scale: 1 + math.sin(value * math.pi) * 0.05,
            child: child,
          ),
        )
        .shimmer(
          delay: kSettleDelay + 80.ms,
          duration: 1000.ms,
          angle: 0.55,
          color: Colors.white.withValues(alpha: 0.28),
        );
  }

  Widget _shardWidget(_Shard s) {
    var anim =
        Image.asset(
              s.asset,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.medium,
            )
            .animate(delay: Duration(milliseconds: s.delayMs))
            // 1) الطيران من برّه الشاشة لمكانها. الإزاحة بالكسور من مقاس الصندوق.
            .slide(
              begin: s.from,
              end: Offset.zero,
              duration: kPieceFlight,
              curve: kFlyInCurve,
            )
            // 2) الدوران حوالين مركز القطعة نفسها (مش نص اللوجو) — ده اللي
            //    بيخلّي كل عنصر يتقلب حوالين نفسه وهو داخل.
            .rotate(
              begin: s.spin,
              end: 0,
              alignment: s.pivot,
              duration: kPieceFlight,
              curve: kFlyInCurve,
            )
            // 3) التكبير مع overshoot بسيط عشان القطعة "تخبط" في مكانها.
            .scaleXY(
              begin: s.startScale,
              end: 1,
              alignment: s.pivot,
              duration: kPieceFlight,
              curve: kLandCurve,
            )
            .fadeIn(duration: 280.ms, curve: Curves.easeOut);

    if (widget.motionBlur) {
      anim = anim.blurXY(
        begin: 9,
        end: 0,
        duration: kPieceFlight * 0.8,
        curve: Curves.easeOutCubic,
      );
    }

    return Positioned.fill(child: anim);
  }
}
