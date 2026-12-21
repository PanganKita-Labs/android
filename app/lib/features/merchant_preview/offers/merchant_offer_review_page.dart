import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_progress.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_data.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/paired_actions.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'merchant_offer_final_review.dart';

const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const Color _green = PanganKitaColors.brandPrimary;
const double _gutter = PanganKitaSpacing.md;
const double _compact = PanganKitaSpacing.sm;
const _photoSize = 80.0;
const _percentScale = 100;
const _lineGap = 4.0;
const _radius = BorderRadius.all(Radius.circular(PanganKitaRadii.control));

extension _ReviewLocale on BuildContext {
  AppLocalizations get reviewStrings =>
      i18n ?? lookupAppLocalizations(const Locale('id'));
}

/// Draft preview or final review. Only the form owner can save changes.
class MerchantOfferReviewPage extends StatelessWidget {
  /// Shows [offer] from the editor or Step 3, or a fallback for invalid routes.
  const new({required this.offer, this.finalStep = false, super.key});

  /// True for the validated fourth step, false for early draft previews.
  final bool finalStep;

  /// A transient snapshot of the current form for read-only review.
  final MerchantOfferReviewData? offer;

  @override
  Widget build(BuildContext context) {
    final data = offer;
    if (finalStep && data != null) {
      return _MerchantOfferFinalReview(offer: data);
    }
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
      Row(
        children: [
          const Checkbox(value: false, onChanged: null),
          Expanded(child: Text(context.reviewStrings.merchantReviewChecked)),
        ],
      ),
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
      spacing: _compact,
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

int _discount(MerchantOfferReviewData offer) =>
    (offer.originalPrice - offer.surplusPrice) *
    _percentScale ~/
    offer.originalPrice;

class _PriceSummary extends StatelessWidget {
  const new({required this.offer});

  final MerchantOfferReviewData offer;

  @override
  Widget build(BuildContext context) {
    final strings = context.reviewStrings;
    final original = formatRupiah(offer.originalPrice);
    final surplus = formatRupiah(offer.surplusPrice);
    final savings = _discount(offer);
    return Wrap(
      spacing: _lineGap,
      runSpacing: _compact,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          surplus,
          semanticsLabel: [
            strings.merchantOfferSurplusPrice,
            surplus,
          ].join(', '),
          style: Theme.of(context).textTheme.titleMedium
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
            fontSize: 12,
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
      padding: const EdgeInsets.all(_lineGap),
      child: Text(
        context.reviewStrings.merchantOfferSavings(savings),
        style: const TextStyle(color: _green, fontSize: 12),
      ),
    ),
  );
}

class _OfferDetails extends StatelessWidget {
  const new({required this.offer});

  final MerchantOfferReviewData offer;

  List<({String? value, IconData icon, String label})> _rows(
    BuildContext context,
  ) {
    final strings = context.reviewStrings;
    final timing = offer.timing;
    final format = MaterialLocalizations.of(context);
    return [
      (
        value: _pickup(format, timing),
        icon: Icons.shopping_bag_outlined,
        label: strings.merchantReviewPickup,
      ),
      (
        value: _moment(format, timing?.preparedDay, timing?.preparedTime),
        icon: Icons.soup_kitchen_outlined,
        label: strings.merchantReviewPreparation,
      ),
      (
        value: _moment(format, timing?.limitDay, timing?.limitTime),
        icon: Icons.schedule_outlined,
        label: strings.merchantReviewConsumeBy,
      ),
      (
        value: _storage(strings, timing?.storage),
        icon: Icons.ac_unit_outlined,
        label: strings.merchantReviewStorage,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.reviewStrings;
    final details = _rows(context);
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
        for (final (:icon, :label, :value) in details)
          _ReviewDetail(
            icon: icon,
            label: label,
            value: value ?? strings.merchantReviewMissing,
            editable: true,
          ),
        _IngredientDetails(draft: offer.ingredients),
      ],
    );
  }
}

String _allergens(
  AppLocalizations strings,
  MerchantOfferIngredientsDraft? draft,
) {
  final selection = draft?.allergens;
  if (selection == null) return strings.merchantReviewMissing;
  if (selection.isEmpty) return strings.merchantIngredientsNone;
  return MerchantOfferAllergen.values
      .where(selection.contains)
      .map((item) => merchantAllergenLabel(strings, item))
      .join(strings.localeName.startsWith('zh') ? '、' : ', ');
}

String? _contact(
  AppLocalizations strings,
  MerchantOfferIngredientsDraft? draft,
) => switch (draft?.crossContact) {
  MerchantOfferCrossContact.unknown => strings.merchantIngredientsCrossUnknown,
  MerchantOfferCrossContact.possible =>
    strings.merchantIngredientsCrossPossible,
  null => null,
};

class _IngredientDetails extends StatelessWidget {
  const new({required this.draft});

  final MerchantOfferIngredientsDraft? draft;

  @override
  Widget build(BuildContext context) {
    final strings = context.reviewStrings;
    final ingredients = draft?.ingredients.trim() ?? '';
    final notes = draft?.specialNotes.trim() ?? '';
    final crossContact = _contact(strings, draft);
    return Column(
      children: [
        if (ingredients.isNotEmpty)
          _ReviewDetail(
            icon: Icons.grain,
            label: strings.merchantIngredientsMain,
            value: ingredients,
          ),
        if (notes.isNotEmpty)
          _ReviewDetail(
            icon: Icons.notes_outlined,
            label: strings.merchantIngredientsSpecial,
            value: notes,
          ),
        _ReviewDetail(
          icon: Icons.restaurant_outlined,
          label: strings.merchantReviewAllergens,
          value: _allergens(strings, draft),
          editable: true,
        ),
        if (crossContact != null)
          _ReviewDetail(
            icon: Icons.info_outline,
            label: strings.merchantIngredientsCross,
            value: crossContact,
          ),
      ],
    );
  }
}

class _ReviewDetail extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    required this.value,
    this.editable = false,
  });
  final bool editable;

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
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
        if (editable)
          TextButton(
            onPressed: null,
            child: Text(context.reviewStrings.uiChange),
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
    child: PairedActions(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton(
            onPressed: null,
            child: Text(
              context.reviewStrings.merchantReviewPublish,
              textAlign: TextAlign.center,
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              context.reviewStrings.merchantReviewBack,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    ),
  );
}

String _clock(MaterialLocalizations format, TimeOfDay time) =>
    format.formatTimeOfDay(time, alwaysUse24HourFormat: true);
String? _moment(
  MaterialLocalizations format,
  DateTime? date,
  TimeOfDay? time,
) => date == null || time == null
    ? null
    : '${format.formatShortDate(date)} · ${_clock(format, time)} WIB';
String? _pickup(
  MaterialLocalizations format,
  MerchantOfferTimingDraft? timing,
) {
  final start = _moment(
    format,
    timing?.preparedDay,
    timing?.pickupStart,
  )?.replaceFirst(' WIB', '');
  final end = timing?.pickupEnd;
  if (start == null || end == null) return null;
  return '$start – ${_clock(format, end)} WIB';
}

String? _storage(AppLocalizations labels, MerchantOfferStorageExample? value) =>
    switch (value) {
      MerchantOfferStorageExample.chilled => labels.merchantTimingChilled,
      MerchantOfferStorageExample.frozen => labels.merchantTimingFrozen,
      MerchantOfferStorageExample.room => labels.merchantTimingRoom,
      MerchantOfferStorageExample.unknown => labels.merchantTimingUnknown,
      null => null,
    };
