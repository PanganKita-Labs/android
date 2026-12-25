import 'package:flutter/material.dart';

enum _Symbol { chart, store }

/// Outlined merchant destinations tinted by the navigation bar.
class MerchantDestinationIcon extends StatelessWidget {
  /// Three columns in ascending order.
  const new chart({super.key}) : _symbol = _Symbol.chart;

  /// Shop with a scalloped awning.
  const new store({super.key}) : _symbol = _Symbol.store;

  final _Symbol _symbol;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size.square(22),
    painter: _DestinationPainter(
      _symbol,
      IconTheme.of(context).color ?? Colors.black,
    ),
  );
}

class _DestinationPainter extends CustomPainter {
  const new(this.symbol, this.color);

  final _Symbol symbol;
  final Color color;

  static const _viewBox = 26.0;
  static const _outlineWidth = 2.4;
  static const _corners = Radius.circular(1.5);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _outlineWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas
      ..save()
      ..scale(size.width / _viewBox);
    switch (symbol) {
      case _Symbol.chart:
        _chart(canvas, stroke);
      case _Symbol.store:
        _store(canvas, stroke);
    }
    canvas.restore();
  }

  void _chart(Canvas canvas, Paint stroke) {
    const outlines = [
      Rect.fromLTRB(2.5, 12.5, 9.5, 23),
      Rect.fromLTRB(9.5, 7.5, 16.5, 23),
      Rect.fromLTRB(16.5, 2.5, 23.5, 23),
    ];
    const baseline = Offset(2.5, 23);
    canvas.drawLine(baseline, const Offset(23.5, 23), stroke);
    for (final column in outlines) {
      canvas.drawRRect(RRect.fromRectAndRadius(column, _corners), stroke);
    }
  }

  void _store(Canvas canvas, Paint stroke) {
    const wall = Rect.fromLTRB(4, 12, 22, 23.5);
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
    _awning(canvas, stroke);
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
      symbol != oldDelegate.symbol || color != oldDelegate.color;
}
