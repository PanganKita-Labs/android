import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/demo_food.dart';

const _groupGap = 10.0;
const _priceGap = 8.0;
const _labelGap = 5.0;
const _lineGap = 4.0;

/// Current and original prices with the badges relevant to this surface.
class OfferPrice extends StatelessWidget {
  /// Product detail omits the standalone savings amount.
  const new({required this.food, this.showSavings = false, super.key});

  /// Displayed product.
  final DemoFood food;

  /// Include the percentage badge on the share and information cards.
  final bool showSavings;
  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    spacing: _groupGap,
    runSpacing: _labelGap,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Wrap(
        spacing: _priceGap,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            food.price,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: PanganKitaColors.brandPrimary),
          ),
          if (food.savedRupiah > 0)
            Text(
              food.original,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(decoration: TextDecoration.lineThrough),
            ),
        ],
      ),
      Wrap(
        spacing: _labelGap,
        runSpacing: _lineGap,
        children: [
          if (showSavings && food.savedRupiah > 0) _Label(food.saving),
          if (food.flash) const _Label('Flash Sale', flash: true),
        ],
      ),
    ],
  );
}

class _Label extends StatelessWidget {
  const new(this.text, {this.flash = false});
  final String text;
  final bool flash;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: flash
          ? PanganKitaColors.urgencySurface
          : PanganKitaColors.savingsSurface,
      borderRadius: const BorderRadius.all(Radius.circular(8)),
    ),
    child: Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (flash) const Icon(Icons.bolt, size: 14, color: Color(0xFF994200)),
        I18nText(
          text,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: flash
                ? const Color(0xFF994200)
                : PanganKitaColors.brandPrimaryStrong,
          ),
        ),
      ],
    ),
  );
}
