// -----------------------------------------------------------------------------
//  Al-Qahwa  ·  Splash Screen  ·  Shared bits
// -----------------------------------------------------------------------------
//  حاجات مشتركة بين التلات أوبشنز: الألوان، المنحنيات، التوقيتات، والخلفية.
//  الملف ده مش فيه أنيميشن — هو بس اللي بيمسك "الهوية" عشان لو غيّرت لون
//  الخلفية أو سرعة الأنيميشن، تغيّرها من مكان واحد بس.
// -----------------------------------------------------------------------------

import 'dart:math' as math;

import 'package:flutter/material.dart';

// ── الهوية اللونية ───────────────────────────────────────────────────────────
/// لون خلفية السبلاش — مأخوذ حرفيًا من سكرين شوت التطبيق (#241A11).
const Color kQahwaBg = Color(0xFF241A11);

/// لون التوهّج الدافي اللي بيلمع ورا اللوجو لحظة التجميع.
const Color kQahwaGlow = Color(0xFFB8703A);

/// كريمي اللوجو — مفيد لو حبيت تحط تحته tagline.
const Color kQahwaCream = Color(0xFFF3D9AE);

// ── التوقيتات ────────────────────────────────────────────────────────────────
/// مدة طيران القطعة الواحدة من برّه لحد ما تستقر في مكانها.
const Duration kPieceFlight = Duration(milliseconds: 900);

/// امتى تبدأ "الرجّة" النهائية (بعد ما آخر قطعة تكون قرّبت توصل).
const Duration kSettleDelay = Duration(milliseconds: 1360);

/// مدة الرجّة النهائية.
const Duration kSettleDuration = Duration(milliseconds: 760);

/// المدة الكاملة للسبلاش — بعدها بيتنادى onFinished.
const Duration kSplashTotal = Duration(milliseconds: 3000);

// ── المنحنيات ────────────────────────────────────────────────────────────────
/// منحنى الطيران: بيبدأ سريع جدًا وبيفرمل بهدوء — إحساس "انفجار للداخل".
const Curve kFlyInCurve = Cubic(0.12, 0.86, 0.18, 1.0);

/// منحنى الحجم: فيه overshoot بسيط عشان القطعة "تخبط" في مكانها.
const Curve kLandCurve = Curves.easeOutBack;

// ── نسبة أبعاد اللوجو ────────────────────────────────────────────────────────
/// الكانفس الأصلي للوجو 969×992 بكسل — كل الإحداثيات في الكود متظبطة عليه.
const double kLogoAspect = 969 / 992; // width / height

// -----------------------------------------------------------------------------
//  QahwaStage
// -----------------------------------------------------------------------------
/// الحاوية اللي بتحسب مقاس صندوق اللوجو وبترسم الخلفية والتوهّج.
/// كل أوبشن بيبعتلها الـ Stack بتاع القطع في [builder].
class QahwaStage extends StatelessWidget {
  const QahwaStage({
    super.key,
    required this.builder,
    this.widthFactor = 0.76,
    this.maxWidth = 400,
    this.glow,
    this.footer,
  });

  /// بيبني محتوى صندوق اللوجو. بياخد مقاس الصندوق عشان لو احتجته.
  final Widget Function(BuildContext context, Size box) builder;

  /// عرض اللوجو كنسبة من عرض الشاشة.
  final double widthFactor;

  /// أقصى عرض للوجو (عشان ما يبقاش ضخم على التابلت).
  final double maxWidth;

  /// ويدجت التوهّج (اختياري) — بيتحط ورا اللوجو.
  final Widget? glow;

  /// أي حاجة تحت اللوجو (tagline / loader).
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    // ملحوظة: num.clamp بترجع num مش double، فبنستخدم math.min عشان
    // ما يحصلش type error عند الـ build.
    final double boxW = math.min(screen.width * widthFactor, maxWidth);
    final box = Size(boxW, boxW / kLogoAspect);

    return Scaffold(
      backgroundColor: kQahwaBg,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: box.width,
              height: box.height,
              child: Stack(
                clipBehavior: Clip.none, // مهم: القطع بتيجي من برّه الصندوق
                alignment: Alignment.center,
                children: [
                  if (glow != null) Positioned.fill(child: glow!),
                  // Positioned.fill مهم: من غيره الـ Stack اللي جوه
                  // هيتحسب مقاسه صفر لأن كل ولاده Positioned.
                  Positioned.fill(child: builder(context, box)),
                ],
              ),
            ),
            if (footer != null) ...[const SizedBox(height: 28), footer!],
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
//  QahwaGlow
// -----------------------------------------------------------------------------
/// توهّج دائري دافي ورا اللوجو. بيتعمله fade in مع الأنيميشن.
class QahwaGlow extends StatelessWidget {
  const QahwaGlow({super.key, this.scale = 1.35});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Transform.scale(
        scale: scale,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                kQahwaGlow.withValues(alpha: 0.26),
                kQahwaGlow.withValues(alpha: 0.10),
                kQahwaGlow.withValues(alpha: 0.0),
              ],
              stops: const [0.0, 0.45, 1.0],
            ),
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
//  دوال مساعدة
// -----------------------------------------------------------------------------

/// بتحوّل مركز القطعة (0..1) لـ Alignment (-1..1) عشان يبقى ده محور
/// الدوران والتكبير بتاع القطعة — كده كل قطعة بتلف حوالين نفسها مش حوالين
/// نص اللوجو.
Alignment pivotFor(double cx, double cy) => Alignment(cx * 2 - 1, cy * 2 - 1);

/// بتحسب اتجاه دخول القطعة: من نص اللوجو ناحية مكانها، متمدّد لبرّه الشاشة.
/// النتيجة بالكسور من مقاس الصندوق (نفس وحدة SlideEffect في flutter_animate).
///
/// يعني القطعة اللي مكانها تحت النص، هتدخل من تحت. واللي على الشمال، من الشمال.
/// ده اللي بيدّي إحساس "الانفجار العكسي" بدل ما كل حاجة تيجي من نفس الناحية.
Offset flyFrom(double cx, double cy, {double distance = 1.25}) {
  final dx = cx - 0.5;
  final dy = cy - 0.5;
  final len = math.sqrt(dx * dx + dy * dy);
  if (len < 1e-6) return Offset(0, -distance);
  return Offset(dx / len * distance, dy / len * distance);
}
