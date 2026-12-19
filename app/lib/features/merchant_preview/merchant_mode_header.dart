import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';

/// Merchant preview title and mode label, independent of account permissions.
class MerchantModeHeader extends StatelessWidget {
  /// Provides the current route's back action and [title].
  const new({required this.title, super.key});

  /// Localized name of the current screen.
  final String title;
  static const double _gap = PanganKitaSpacing.sm;
  static const double _inset = PanganKitaSpacing.md;
  static const _narrow = 360.0;
  static const _large = 1.2;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final heading = Semantics(
      header: true,
      child: Text(
        title,
        style: theme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
    const mode = _StoreBadge();
    final compact =
        MediaQuery.sizeOf(context).width < _narrow ||
        MediaQuery.textScalerOf(context).scale(1) > _large;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _inset, vertical: _gap),
      child: Row(
        spacing: _gap,
        children: [
          const _ModeBack(),
          Expanded(
            child: compact
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: PanganKitaSpacing.xs,
                    children: [heading, mode],
                  )
                : heading,
          ),
          if (!compact) mode,
        ],
      ),
    );
  }
}

class _ModeBack extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => BackButton(
    style: IconButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: PanganKitaColors.textPrimary,
      side: const BorderSide(color: PanganKitaColors.borderNeutral),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(PanganKitaSpacing.sm)),
      ),
    ),
  );
}

class _StoreBadge extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final copy = context.i18n ?? lookupAppLocalizations(const Locale('id'));
    return DecoratedBox(
      decoration: const ShapeDecoration(
        shape: StadiumBorder(),
        color: PanganKitaColors.positiveSurface,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: PanganKitaSpacing.xs,
          horizontal: PanganKitaSpacing.sm,
        ),
        child: Text(
          copy.merchantModeLabel,
          style: theme.labelMedium?.copyWith(
            color: PanganKitaColors.brandPrimaryStrong,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
