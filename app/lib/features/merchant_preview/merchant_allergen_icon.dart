import 'package:flutter/material.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_ingredients_draft.dart';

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

  void _wheat(Canvas canvas) {
    final stem = Path()
      ..moveTo(6, 17)
      ..cubicTo(0, 2, 10, -2, 15, 8);
    final leaves = Path()
      ..addPolygon(const [Offset(6, 16), Offset(1, 11), Offset(1, 6)], true)
      ..addPolygon(const [Offset(5, 16), Offset(7, 9), Offset(11, 6)], true);
    final green = Paint()
      ..color = const Color(0xFF71812D)
      ..strokeWidth = 1;
    canvas
      ..drawPath(leaves, green)
      ..drawPath(stem, green..style = PaintingStyle.stroke);
    final grain = Paint()..color = const Color(0xFFE2A231);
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
    final edge = Paint()
      ..color = const Color(0xFF859BA3)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    canvas
      ..drawPath(glass, Paint()..color = const Color(0xFFDBE9EC))
      ..drawPath(glass, edge)
      ..drawOval(rim, Paint()..color = Colors.white)
      ..drawOval(rim, edge)
      ..drawPath(
        Path()..addPolygon(const [
          Offset(5, 6),
          Offset(13, 6),
          Offset(12, 14),
          Offset(6, 14),
        ], true),
        Paint()..color = const Color(0xFFFFFEF4),
      );
  }

  void _egg(Canvas canvas) {
    const shell = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFFAEE), Color(0xFFF3D9BB), Color(0xFFBB8866)],
    );
    final egg = Path()
      ..moveTo(9, 1)
      ..cubicTo(3, 1, -1, 17, 9, 17)
      ..cubicTo(19, 17, 15, 1, 9, 1);
    canvas.drawPath(egg, Paint()..shader = shell.createShader(egg.getBounds()));
  }

  void _peanut(Canvas canvas) {
    final shell = Paint()..color = const Color(0xFFD99040);
    final ridges = Paint()
      ..color = const Color(0xFF994E21)
      ..strokeWidth = 1;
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
    canvas.drawPath(pod, Paint()..color = const Color(0xFF56882D));
    final bean = Paint()..color = const Color(0xFFB9DA54);
    for (final center in const [Offset(5, 12), Offset(9, 9), Offset(13, 5)]) {
      canvas.drawCircle(center, 2, bean);
    }
  }

  void _fish(Canvas canvas) {
    final tail = Path()
      ..addPolygon(const [Offset(11, 9), Offset(17, 4), Offset(17, 14)], true);
    const body = Rect.fromLTRB(1, 4, 14, 14);
    const scales = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF28638E), Color(0xFF78B9D4), Color(0xFFDAEAF1)],
    );
    canvas
      ..drawPath(tail, Paint()..color = const Color(0xFF3477A6))
      ..drawOval(body, Paint()..shader = scales.createShader(body))
      ..drawCircle(const Offset(4, 8), 1, Paint());
  }

  @override
  bool shouldRepaint(_FoodPainter oldDelegate) => item != oldDelegate.item;
}
