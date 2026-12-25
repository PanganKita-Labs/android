import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/copy_text.dart';

const _stubWidth = 52.0;
const _notchRadius = 5.0;
const _dashLength = 4.0;
const _dashStride = 7.0;
const _strokeWidth = 0.75;
const _strokeOpacity = 0.55;

/// Shows a ready order's pickup code and a separate copy action.
class OrderPickupTicket extends StatelessWidget {
  /// Creates a ticket for the formatted [code] shown to the buyer.
  const new({required this.code, super.key});

  /// The exact value to display and copy.
  final String code;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: const _TicketPainter(),
    child: Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const I18nText('Kode pengambilan'),
                Text(
                  code,
                  style: const TextStyle(
                    color: PanganKitaColors.inkCool,
                    fontFamily: PanganKitaTheme.emphasisFontFamily,
                    fontSize: 21,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox.square(
          dimension: _stubWidth,
          child: IconButton(
            tooltip: translateDisplayText(context, 'Salin kode pengambilan'),
            onPressed: () =>
                copyText(context, code, 'Kode pengambilan disalin.'),
            icon: const _CopyIcon(),
          ),
        ),
      ],
    ),
  );
}

class _CopyIcon extends StatelessWidget {
  const new();

  static const _square = SizedBox.square(
    dimension: 11,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: PanganKitaColors.positiveSurface,
        border: Border.fromBorderSide(
          BorderSide(color: PanganKitaColors.textPrimary, width: 1.4),
        ),
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 16,
    child: Stack(
      children: [
        Align(alignment: Alignment.topRight, child: _square),
        Align(alignment: Alignment.bottomLeft, child: _square),
      ],
    ),
  );
}

/// The outline and perforation follow the actual height of the text.
class _TicketPainter extends CustomPainter {
  const new();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = (Offset.zero & size).deflate(_strokeWidth / 2);
    final split = size.width - _stubWidth;
    final body = Path()
      ..addRRect(RRect.fromRectAndRadius(bounds, const Radius.circular(10)));
    final cutouts = Path();
    for (final center in [
      bounds.centerLeft,
      bounds.centerRight,
      Offset(split, bounds.top),
      Offset(split, bounds.bottom),
    ]) {
      cutouts.addOval(Rect.fromCircle(center: center, radius: _notchRadius));
    }
    final outline = Path.combine(PathOperation.difference, body, cutouts);
    canvas.drawPath(outline, Paint()..color = PanganKitaColors.positiveSurface);

    outline
      ..moveTo(split, bounds.top + _notchRadius)
      ..lineTo(split, bounds.bottom - _notchRadius);
    final dashes = Path();
    for (final contour in outline.computeMetrics()) {
      for (var start = 0.0; start < contour.length; start += _dashStride) {
        dashes.addPath(
          contour.extractPath(start, start + _dashLength),
          Offset.zero,
        );
      }
    }
    canvas.drawPath(
      dashes,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokeWidth
        ..color = PanganKitaColors.brandPrimary.withValues(
          alpha: _strokeOpacity,
        ),
    );
  }

  @override
  bool shouldRepaint(_TicketPainter oldDelegate) => false;
}
