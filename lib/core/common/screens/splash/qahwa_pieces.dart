// -----------------------------------------------------------------------------
//  Al-Qahwa · Splash · جدول القطع المنفصلة (Option A و Option B)
// -----------------------------------------------------------------------------
//  الملف ده هو "لوحة التحكم" بتاعة الأوبشنين A و B.
//  كل عنصر ليه ٣ أرقام بس تظبطهم:
//
//      cx / cy      →  مكان مركز العنصر جوه صندوق اللوجو (0..1)
//      widthFactor  →  عرض العنصر كنسبة من عرض الصندوق
//
//  الأرقام اللي تحت دي أنا ظبطتها بمقارنة بصرية مع اللوجو الأصلي، فهي
//  قريبة جدًا بس مش مطابقة 100% — لأن الصور المنفصلة اللي بعتهالي
//  مرسومة كل واحدة لوحدها بنِسَب مختلفة عن اللوجو المجمّع.
//  (لو عايز تطابق 100% من غير تظبيط، استخدم Option C.)
// -----------------------------------------------------------------------------

import 'package:flutter/material.dart';

import 'qahwa_common.dart';

class QahwaPiece {
  const QahwaPiece({
    required this.asset,
    required this.cx,
    required this.cy,
    required this.widthFactor,
    required this.srcW,
    required this.srcH,
    required this.spin,
    required this.startScale,
    required this.delayMs,
  });

  final String asset;

  /// مركز العنصر جوه صندوق اللوجو (0 = يسار/فوق، 1 = يمين/تحت).
  final double cx, cy;

  /// عرض العنصر كنسبة من عرض الصندوق.
  final double widthFactor;

  /// مقاس الصورة الأصلي بالبكسل — بيستخدم لحساب الارتفاع من العرض.
  final double srcW, srcH;

  /// الدوران الابتدائي بالـ turns (1.0 = لفّة كاملة).
  final double spin;

  /// الحجم الابتدائي.
  final double startScale;

  /// تأخير الدخول بالملي ثانية.
  final int delayMs;

  /// ارتفاع العنصر كنسبة من ارتفاع الصندوق (محسوب من نسبة الصورة).
  double get heightFactor => widthFactor * (srcH / srcW) * kLogoAspect;

  /// إزاحة البداية بوحدة SlideEffect (كسور من مقاس *العنصر نفسه*).
  /// عشان كده بنقسم على نسبة العنصر: القطعة الصغيّرة محتاجة إزاحة أكبر
  /// بالنسبة لنفسها عشان تقطع نفس المسافة على الشاشة.
  Offset get slideFrom {
    final d = flyFrom(cx, cy, distance: 1.30);
    return Offset(d.dx / widthFactor, d.dy / heightFactor);
  }

  Rect rectIn(Size box) {
    final w = widthFactor * box.width;
    final h = w * (srcH / srcW);
    return Rect.fromCenter(
      center: Offset(cx * box.width, cy * box.height),
      width: w,
      height: h,
    );
  }
}

// ── الجدول ───────────────────────────────────────────────────────────────────
//  الترتيب هنا = ترتيب الرسم (الأول = ورا).
const List<QahwaPiece> kQahwaPieces = [
  QahwaPiece(
    asset: 'assets/splash/elements/text.png',
    cx: 0.545,
    cy: 0.238,
    widthFactor: 0.820,
    srcW: 900,
    srcH: 427,
    spin: -0.11,
    startScale: 0.58,
    delayMs: 430,
  ),
  QahwaPiece(
    asset: 'assets/splash/elements/chess.png',
    cx: 0.705,
    cy: 0.615,
    widthFactor: 0.520,
    srcW: 489,
    srcH: 446,
    spin: 0.15,
    startScale: 0.45,
    delayMs: 90,
  ),
  QahwaPiece(
    asset: 'assets/splash/elements/juice.png',
    cx: 0.862,
    cy: 0.447,
    widthFactor: 0.195,
    srcW: 137,
    srcH: 214,
    spin: -0.17,
    startScale: 0.42,
    delayMs: 260,
  ),
  QahwaPiece(
    asset: 'assets/splash/elements/cup.png',
    cx: 0.268,
    cy: 0.555,
    widthFactor: 0.445,
    srcW: 259,
    srcH: 325,
    spin: 0.18,
    startScale: 0.50,
    delayMs: 340,
  ),
  QahwaPiece(
    asset: 'assets/splash/elements/tea.png',
    cx: 0.088,
    cy: 0.678,
    widthFactor: 0.155,
    srcW: 114,
    srcH: 128,
    spin: -0.22,
    startScale: 0.40,
    delayMs: 180,
  ),
  QahwaPiece(
    asset: 'assets/splash/elements/dominoes.png',
    cx: 0.545,
    cy: 0.818,
    widthFactor: 0.800,
    srcW: 579,
    srcH: 193,
    spin: 0.20,
    startScale: 0.44,
    delayMs: 0,
  ),
];
