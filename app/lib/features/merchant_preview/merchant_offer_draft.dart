import 'package:flutter/foundation.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/merchant_offer_timing_draft.dart';

/// One saved session-only offer snapshot; it is never a live listing.
typedef MerchantOfferDraft = ({
  MerchantOfferDetails details,
  MerchantOfferTimingDraft? timing,
  MerchantOfferIngredientsDraft? ingredients,
  DateTime savedAt,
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
  if (previous.name.trim() != details.name.trim() ||
      previous.category != details.category ||
      previous.contents.trim() != details.contents.trim()) {
    return null;
  }
  return saved.ingredients;
}

/// Carries current details without saving them until the timing step is saved.
typedef MerchantOfferTimingEntry = ({
  ValueNotifier<MerchantOfferDraft?> owner,
  MerchantOfferDetails details,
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
  bool startFresh,
});
