import 'package:flutter/foundation.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';

/// One local snapshot. A template has no save time until explicitly saved.
typedef MerchantOfferDraft = ({
  MerchantOfferDetails details,
  MerchantOfferTimingDraft? timing,
  MerchantOfferIngredientsDraft? ingredients,
  DateTime? savedAt,
});

/// Current details from the merchant offer form, before or after saving.
typedef MerchantOfferDetails = ({
  String name,
  int? category,
  String originalPrice,
  String surplusPrice,
  int packages,
  String contents,
  bool? alternatePhoto,
});

/// Restores ingredients and the merchant's acknowledgment for the same food.
///
/// A different name, category or package contents requires a new declaration.
/// Price and quantity edits leave the food description unchanged.
MerchantOfferIngredientsDraft? matchingIngredients(
  MerchantOfferDraft? saved,
  MerchantOfferDetails details,
) {
  if (saved == null) return null;
  final previous = saved.details;
  return _sameOfferFood(previous, details) ? saved.ingredients : null;
}

bool _sameOfferFood(
  MerchantOfferDetails previous,
  MerchantOfferDetails current,
) =>
    previous.name.trim() == current.name.trim() &&
    previous.category == current.category &&
    previous.contents.trim() == current.contents.trim();

/// Unsaved form values carried back only when editing from final review.
typedef MerchantOfferRevision = ({
  MerchantOfferDetails details,
  MerchantOfferTimingDraft timing,
  MerchantOfferIngredientsDraft ingredients,
});

/// Timing survives a food change but its previous declaration cannot follow it.
MerchantOfferIngredientsDraft? revisedIngredients(
  MerchantOfferRevision? revision,
  MerchantOfferDetails details,
) => revision != null && _sameOfferFood(revision.details, details)
    ? revision.ingredients
    : null;

/// Carries current details without saving them until the timing step is saved.
typedef MerchantOfferTimingEntry = ({
  ValueNotifier<MerchantOfferDraft?> owner,
  MerchantOfferDetails details,
  MerchantOfferRevision? resume,
  bool startFresh,
});

/// Mode and exact app-session owner for a deliberate new Editor draft.
typedef MerchantOfferEditorEntry = ({
  ValueNotifier<MerchantOfferDraft?> owner,
  bool startFresh,
});

/// Current valid timing and details, held locally until explicit draft save.
typedef MerchantOfferIngredientsEntry = ({
  ValueNotifier<MerchantOfferDraft?> owner,
  MerchantOfferDetails details,
  MerchantOfferTimingDraft timing,
  MerchantOfferIngredientsDraft? resume,
  bool startFresh,
});
