import 'package:flutter/material.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';

/// Decorative food artwork beside the chip's localized allergen name.
class MerchantAllergenIcon extends StatelessWidget {
  /// Draws [item] independently of installed emoji fonts.
  const new(this.item, {super.key});

  /// The ingredient illustrated by this chip.
  final MerchantOfferAllergen item;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: const Size.square(18), painter: _FoodPainter(item));
}

class _FoodPainter extends CustomPainter {
  const new(this.item);

  final MerchantOfferAllergen item;

  @override
  void paint(Canvas canvas, Size size) {
    switch (item) {
      case MerchantOfferAllergen.wheat:
        _wheat(canvas);
      case MerchantOfferAllergen.milk:
        _milk(canvas);
      case MerchantOfferAllergen.egg:
        _egg(canvas);
      case MerchantOfferAllergen.peanut:
        _peanut(canvas);
      case MerchantOfferAllergen.soy:
        _soy(canvas);
      case MerchantOfferAllergen.seafood:
        _fish(canvas);
    }
  }

  Paint _outline() => Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..color = const Color(0xFF263D34);

  void _wheat(Canvas canvas) {
    final stem = Path()
      ..moveTo(6, 17)
      ..cubicTo(0, 2, 10, -2, 15, 8);
    final leaves = Path()
      ..addPolygon(const [Offset(6, 16), Offset(1, 11), Offset(1, 6)], true)
      ..addPolygon(const [Offset(5, 16), Offset(7, 9), Offset(11, 6)], true);
    final green = _outline();
    canvas
      ..drawPath(leaves, green)
      ..drawPath(stem, green);
    final grain = _outline();
    for (final ear in const [
      Rect.fromLTRB(5, 1, 9, 3.5),
      Rect.fromLTRB(6, 3, 8, 7),
      Rect.fromLTRB(10, 1, 13, 3.5),
      Rect.fromLTRB(9, 4, 11, 8),
      Rect.fromLTRB(13, 3, 16, 6),
      Rect.fromLTRB(12, 6, 14.5, 10),
      Rect.fromLTRB(15, 7, 17, 11),
    ]) {
      canvas.drawOval(ear, grain);
    }
  }

  void _milk(Canvas canvas) {
    final glass = Path()
      ..addPolygon(const [
        Offset(3.5, 3),
        Offset(14.5, 3),
        Offset(13, 16),
        Offset(5, 16),
      ], true);
    const rim = Rect.fromLTRB(3.5, 1.5, 14.5, 4.5);
    final edge = _outline();
    canvas
      ..drawPath(glass, edge)
      ..drawOval(rim, edge)
      ..drawLine(const Offset(4, 8), const Offset(14, 8), edge);
  }

  void _egg(Canvas canvas) {
    final egg = Path()
      ..moveTo(9, 1)
      ..cubicTo(3, 1, -1, 17, 9, 17)
      ..cubicTo(19, 17, 15, 1, 9, 1);
    canvas.drawPath(egg, _outline());
  }

  void _peanut(Canvas canvas) {
    final shell = _outline();
    final ridges = _outline();
    canvas
      ..drawOval(const Rect.fromLTRB(7, 1, 16, 11), shell)
      ..drawOval(const Rect.fromLTRB(2, 7, 12, 17), shell)
      ..drawLine(const Offset(4, 13), const Offset(11, 4), ridges)
      ..drawLine(const Offset(7, 15), const Offset(14, 6), ridges)
      ..drawLine(const Offset(8, 5), const Offset(13, 9), ridges)
      ..drawLine(const Offset(5, 9), const Offset(10, 13), ridges);
  }

  void _soy(Canvas canvas) {
    final pod = Path()
      ..moveTo(1, 16)
      ..cubicTo(1, 8, 9, 1, 17, 1)
      ..cubicTo(16, 9, 9, 16, 1, 16);
    canvas.drawPath(pod, _outline());
    final bean = _outline();
    for (final center in const [Offset(5, 12), Offset(9, 9), Offset(13, 5)]) {
      canvas.drawCircle(center, 2, bean);
    }
  }

  void _fish(Canvas canvas) {
    final tail = Path()
      ..addPolygon(const [Offset(11, 9), Offset(17, 4), Offset(17, 14)], true);
    const body = Rect.fromLTRB(1, 4, 14, 14);
    canvas
      ..drawPath(tail, _outline())
      ..drawOval(body, _outline())
      ..drawCircle(const Offset(4, 8), 1, Paint());
  }

  @override
  bool shouldRepaint(_FoodPainter oldDelegate) => item != oldDelegate.item;
}
