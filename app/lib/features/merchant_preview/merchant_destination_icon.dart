import 'package:flutter/material.dart';

enum _Symbol { bag, chart, store }

/// The orders reference uses solid artwork for all three destinations.
/// Selection remains the responsibility of the surrounding NavigationBar.
class MerchantDestinationIcon extends StatelessWidget {
  /// Shopping bag with an open handle.
  const new bag({required this.filled, super.key}) : _symbol = _Symbol.bag;

  /// Three columns in ascending order.
  const new chart({required this.filled, super.key}) : _symbol = _Symbol.chart;

  /// Shop with a scalloped awning.
  const new store({required this.filled, super.key}) : _symbol = _Symbol.store;

  /// Whether to use the solid artwork from the orders screen.
  final bool filled;
  final _Symbol _symbol;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size.square(26),
    painter: _DestinationPainter(
      _symbol,
      IconTheme.of(context).color ?? Colors.black,
      filled: filled,
    ),
  );
}

class _DestinationPainter extends CustomPainter {
  const new(this.symbol, this.color, {required this.filled});

  final _Symbol symbol;
  final bool filled;
  final Color color;

  static const _outlineWidth = 2.4;
  static const _solidWidth = 2.0;
  static const _corners = Radius.circular(1.5);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = filled ? _solidWidth : _outlineWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = color;
    final fill = Paint()..color = color;
    switch (symbol) {
      case _Symbol.bag:
        _bag(canvas, stroke, fill);
      case _Symbol.chart:
        _chart(canvas, stroke, fill);
      case _Symbol.store:
        _store(canvas, stroke, fill);
    }
  }

  void _bag(Canvas canvas, Paint stroke, Paint fill) {
    const start = Offset(8.5, 8);
    const shoulder = Offset(8.5, 6.5);
    const end = Offset(17.5, 8);
    final handle = Path()
      ..moveTo(start.dx, start.dy)
      ..lineTo(shoulder.dx, shoulder.dy)
      ..arcToPoint(const Offset(17.5, 6.5), radius: const Radius.circular(4.5))
      ..lineTo(end.dx, end.dy);
    const body = Rect.fromLTRB(3, 8, 23, 23.5);
    const solid = Rect.fromLTRB(3, 7.5, 23, 24.5);
    canvas
      ..drawPath(handle, stroke)
      ..drawRRect(
        filled
            ? RRect.fromRectAndRadius(solid, const Radius.circular(3))
            : RRect.fromRectAndRadius(body, _corners),
        filled ? fill : stroke,
      );
  }

  void _chart(Canvas canvas, Paint stroke, Paint fill) {
    // Outlined columns share their borders. Solid columns have white gutters.
    const outlines = [
      Rect.fromLTRB(2.5, 12.5, 9.5, 23),
      Rect.fromLTRB(9.5, 7.5, 16.5, 23),
      Rect.fromLTRB(16.5, 2.5, 23.5, 23),
    ];
    const bars = [
      Rect.fromLTRB(2, 12.5, 8, 23),
      Rect.fromLTRB(10, 8, 16, 23),
      Rect.fromLTRB(18, 4, 24, 23),
    ];
    if (!filled) {
      const baseline = Offset(2.5, 23);
      canvas.drawLine(baseline, const Offset(23.5, 23), stroke);
    }
    for (final column in filled ? bars : outlines) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(column, _corners),
        filled ? fill : stroke,
      );
    }
  }

  void _store(Canvas canvas, Paint stroke, Paint fill) {
    const frame = Rect.fromLTRB(4, 12, 22, 23.5);
    const opening = Rect.fromLTRB(4.25, 15.25, 21.75, 23.5);
    final wall = filled ? opening : frame;
    const door = Rect.fromLTRB(9.5, 16.5, 16.5, 24);
    final walls = Path()
      ..moveTo(wall.left, wall.top)
      ..lineTo(wall.left, wall.bottom - 2)
      ..relativeArcToPoint(
        const Offset(2, 2),
        radius: const Radius.circular(2),
        clockwise: false,
      )
      ..lineTo(wall.right - 2, wall.bottom)
      ..relativeArcToPoint(
        const Offset(2, -2),
        radius: const Radius.circular(2),
        clockwise: false,
      )
      ..lineTo(wall.right, wall.top);
    canvas.drawPath(walls, stroke);
    if (filled) canvas.drawRRect(RRect.fromRectAndRadius(door, _corners), fill);

    _awning(canvas, filled ? fill : stroke);
  }

  void _awning(Canvas canvas, Paint paint) {
    const edge = Radius.elliptical(3.75, 3);
    const peak = Offset(6, 2.75);
    const right = Offset(20, 2.75);
    const corner = Radius.circular(1.5);
    const eave = Offset(24.25, 10);
    final awning = Path()
      ..moveTo(peak.dx, peak.dy)
      ..lineTo(right.dx, right.dy)
      ..arcToPoint(const Offset(21.5, 3.75), radius: corner)
      ..lineTo(eave.dx, eave.dy)
      ..arcToPoint(const Offset(16.75, 10), radius: edge)
      ..arcToPoint(const Offset(9.25, 10), radius: edge)
      ..arcToPoint(const Offset(1.75, 10), radius: edge)
      ..lineTo(peak.dx - corner.x, peak.dy + 1)
      ..arcToPoint(peak, radius: corner)
      ..close();
    canvas.drawPath(awning, paint);
  }

  @override
  bool shouldRepaint(_DestinationPainter oldDelegate) =>
      symbol != oldDelegate.symbol ||
      filled != oldDelegate.filled ||
      color != oldDelegate.color;
}
