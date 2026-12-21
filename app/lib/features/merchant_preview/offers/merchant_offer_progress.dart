import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';

/// Segments supplement the localized step label on each form.
class MerchantOfferProgress extends StatelessWidget {
  /// Shows progress through [current], inclusive.
  const new(this.current, {super.key});

  /// Current position in the offer flow.
  final MerchantOfferStep current;
  static const _barHeight = 7.0;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      spacing: PanganKitaSpacing.xs,
      children: [
        for (final step in MerchantOfferStep.values)
          Expanded(
            child: SizedBox(
              height: _barHeight,
              child: DecoratedBox(
                decoration: ShapeDecoration(
                  shape: const StadiumBorder(),
                  color: step.index <= current.index
                      ? PanganKitaColors.brandPrimary
                      : PanganKitaColors.borderNeutral,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// The four merchant offer steps, independent of store setup progress.
enum MerchantOfferStep {
  /// Offer and stock.
  details,

  /// Pickup and storage.
  timing,

  /// Ingredients and allergens.
  ingredients,

  /// Complete offer review.
  review,
}
