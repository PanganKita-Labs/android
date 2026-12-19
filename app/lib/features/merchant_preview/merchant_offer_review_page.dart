import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_review_data.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const Color _green = PanganKitaColors.brandPrimary;
const double _gutter = PanganKitaSpacing.md;
const double _compact = PanganKitaSpacing.sm;
const _photoSize = 88.0;
const _percentScale = 100;
const _lineGap = 4.0;
const _radius = BorderRadius.all(Radius.circular(PanganKitaRadii.control));

extension _ReviewLocale on BuildContext {
  AppLocalizations get reviewStrings =>
      i18n ?? lookupAppLocalizations(const Locale('id'));
}

/// A read-only review of the current form, without saving or publishing.
class MerchantOfferReviewPage extends StatelessWidget {
  /// Shows [offer] from Editor, or an unavailable state for an invalid route.
  const new({required this.offer, super.key});

  /// A transient snapshot of the current Editor values, not inventory.
  final MerchantOfferReviewData? offer;

  @override
  Widget build(BuildContext context) {
    final data = offer;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _ReviewHeader(),
            Expanded(
              child: data == null
                  ? const _MissingOffer()
                  : _ReviewBody(offer: data),
            ),
          ],
        ),
      ),
      bottomNavigationBar: data == null ? null : const _ReviewActions(),
    );
  }
}

class _ReviewHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final strings = context.reviewStrings;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: _compact, end: _gutter),
      child: Row(
        children: [
          const BackButton(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    strings.merchantReviewTitle,
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(color: _ink),
                  ),
                ),
                Text(
                  strings.merchantReviewSubtitle,
                  style: const TextStyle(color: _muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MissingOffer extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(_gutter),
      child: Text(
        context.reviewStrings.merchantReviewUnavailable,
        textAlign: TextAlign.center,
      ),
    ),
  );
}

class _ReviewBody extends StatelessWidget {
  const new({required this.offer});

  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(_gutter),
    children: [
      const Align(
        alignment: AlignmentDirectional.centerStart,
        child: _DraftBadge(),
      ),
      const SizedBox(height: _gutter),
      _OfferSummary(offer: offer),
      const SizedBox(height: _gutter),
      _OfferDetails(offer: offer),
      const SizedBox(height: _compact),
      const _PreviewNote(),
    ],
  );
}

class _DraftBadge extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: PanganKitaColors.informationSurface,
      borderRadius: _radius,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _compact,
        vertical: _lineGap,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: _compact,
        children: [
          const Icon(Icons.description_outlined, color: _muted),
          Flexible(
            child: Text(
              context.reviewStrings.merchantReviewDraft,
              style: const TextStyle(color: _muted),
            ),
          ),
        ],
      ),
    ),
  );
}

class _OfferSummary extends StatelessWidget {
  const new({required this.offer});

  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final strings = context.reviewStrings;
    final selection = offer.alternatePhoto
        ? PreviewPhoto.chocolate
        : PreviewPhoto.croissant;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _gutter,
      children: [
        Semantics(
          image: true,
          label: offer.alternatePhoto
              ? strings.merchantOfferChocolateBread
              : strings.merchantOfferCroissant,
          child: PreviewThumbnail(selection, size: _photoSize),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: _lineGap,
            children: [
              Text(
                offer.name,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: _ink),
              ),
              Text(
                strings.merchantOfferMerchant,
                style: const TextStyle(color: _muted),
              ),
              _PriceSummary(offer: offer),
              Text(
                strings.merchantReviewPackages(offer.packages),
                style: const TextStyle(color: _muted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PriceSummary extends StatelessWidget {
  const new({required this.offer});

  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final strings = context.reviewStrings;
    final original = formatRupiah(offer.originalPrice);
    final surplus = formatRupiah(offer.surplusPrice);
    final savings =
        (offer.originalPrice - offer.surplusPrice) *
        _percentScale ~/
        offer.originalPrice;
    return Wrap(
      spacing: _compact,
      runSpacing: _lineGap,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          surplus,
          semanticsLabel: [
            strings.merchantOfferSurplusPrice,
            surplus,
          ].join(', '),
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(color: _green),
        ),
        Text(
          original,
          semanticsLabel: [
            strings.merchantOfferOriginalPrice,
            original,
          ].join(', '),
          style: const TextStyle(
            color: _muted,
            decoration: TextDecoration.lineThrough,
          ),
        ),
        if (savings > 0) _ReviewSavingsBadge(savings: savings),
      ],
    );
  }
}

class _ReviewSavingsBadge extends StatelessWidget {
  const new({required this.savings});

  final int savings;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      borderRadius: _radius,
      color: PanganKitaColors.savingsSurface,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _compact,
        vertical: _lineGap,
      ),
      child: Text(
        context.reviewStrings.merchantOfferSavings(savings),
        style: const TextStyle(color: _green),
      ),
    ),
  );
}

class _OfferDetails extends StatelessWidget {
  const new({required this.offer});

  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final strings = context.reviewStrings;
    final details = [
      (icon: Icons.shopping_bag_outlined, label: strings.merchantReviewPickup),
      (
        icon: Icons.soup_kitchen_outlined,
        label: strings.merchantReviewPreparation,
      ),
      (icon: Icons.schedule_outlined, label: strings.merchantReviewConsumeBy),
      (icon: Icons.ac_unit_outlined, label: strings.merchantReviewStorage),
      (icon: Icons.restaurant_outlined, label: strings.merchantReviewAllergens),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            strings.merchantReviewDetails,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: _ink),
          ),
        ),
        const SizedBox(height: _lineGap),
        _ReviewDetail(
          icon: Icons.category_outlined,
          label: strings.merchantOfferCategory,
          value: offer.category,
        ),
        _ReviewDetail(
          icon: Icons.inventory_2_outlined,
          label: strings.merchantOfferContents,
          value: offer.contents,
        ),
        for (final (:icon, :label) in details)
          _ReviewDetail(
            icon: icon,
            label: label,
            value: strings.merchantReviewMissing,
          ),
      ],
    );
  }
}

class _ReviewDetail extends StatelessWidget {
  const new({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: _lineGap),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _compact,
      children: [
        ExcludeSemantics(child: Icon(icon, color: _green)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.titleSmall),
              Text(value, style: const TextStyle(color: _muted)),
            ],
          ),
        ),
      ],
    ),
  );
}

class _PreviewNote extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      border: Border.all(color: PanganKitaColors.borderNeutral),
      borderRadius: _radius,
    ),
    child: Padding(
      padding: const EdgeInsets.all(_compact),
      child: Row(
        spacing: _compact,
        children: [
          const Icon(Icons.lightbulb_outline, color: _muted),
          Expanded(
            child: Text(context.reviewStrings.merchantReviewPreviewNote),
          ),
        ],
      ),
    ),
  );
}

class _ReviewActions extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    minimum: const EdgeInsets.symmetric(
      horizontal: _gutter,
      vertical: _compact,
    ),
    child: SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: () => Navigator.pop(context),
        child: Text(
          context.reviewStrings.merchantReviewBack,
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
