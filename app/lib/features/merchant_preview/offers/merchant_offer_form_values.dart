import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_data.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/i18n/i18n.dart';

const _rupiahDigits = 12;
final _rupiahPattern = RegExp(r'^(?:[0-9]+|[0-9]{1,3}(?:\.[0-9]{3})+)$');

/// Parses a positive whole rupiah amount with optional dot grouping.
int? positiveOfferPrice(String? text) {
  final value = text?.trim() ?? '';
  if (!_rupiahPattern.hasMatch(value)) return null;
  final digits = value.replaceAll('.', '');
  if (digits.length > _rupiahDigits) return null;
  final amount = int.parse(digits);
  return amount > 0 ? amount : null;
}

/// Category indices are shared by the editor and review routes.
List<String> offerCategoryLabels(AppLocalizations strings) => [
  strings.merchantOfferBakery,
  strings.merchantOfferRice,
  strings.merchantOfferSnacks,
];

/// Builds a read-only snapshot from either form without changing the draft.
MerchantOfferReviewData? offerReviewSnapshot(
  AppLocalizations strings,
  MerchantOfferDetails details, {
  required MerchantOfferTimingDraft? timing,
  required MerchantOfferIngredientsDraft? ingredients,
}) {
  final categories = offerCategoryLabels(strings);
  final index = details.category;
  if (index == null) return null;
  if (index < 0 || index >= categories.length) return null;
  final photo = details.alternatePhoto;
  if (photo == null) return null;
  final original = positiveOfferPrice(details.originalPrice);
  final surplus = positiveOfferPrice(details.surplusPrice);
  if (original == null || surplus == null) return null;
  return merchantOfferReviewData((
    name: details.name.trim(),
    category: categories[index],
    contents: details.contents.trim(),
    originalPrice: original,
    surplusPrice: surplus,
    packages: details.packages,
    alternatePhoto: photo,
    timing: timing,
    ingredients: ingredients,
  ));
}
