import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';

/// Current offer details and any matching, unverified preview inputs.
typedef MerchantOfferReviewData = ({
  String name,
  String category,
  String contents,
  int originalPrice,
  int surplusPrice,
  int packages,
  bool alternatePhoto,
  MerchantOfferTimingDraft? timing,
  MerchantOfferIngredientsDraft? ingredients,
});

/// Rejects incomplete or invalid route arguments without default values.
MerchantOfferReviewData? merchantOfferReviewData(Object? argument) {
  if (argument is! MerchantOfferReviewData) return null;
  if (argument.name.trim().isEmpty || argument.category.trim().isEmpty) {
    return null;
  }
  if (argument.contents.trim().isEmpty || argument.packages < 1) return null;
  if (argument.surplusPrice < 1 ||
      argument.originalPrice <= argument.surplusPrice) {
    return null;
  }
  return argument;
}

/// Only the complete offer path opens Step 4. The editor also supports a
/// partial, read-only draft preview without implying completion.
class MerchantFinalReview {
  /// Wraps the validated review snapshot for the final step.
  const new(this.offer);

  /// Values to present, never a reference to the draft owner.
  final MerchantOfferReviewData offer;

  /// Rejects incomplete inputs even when the route is opened directly.
  MerchantOfferReviewData? get validated {
    final timing = offer.timing;
    if (timing == null) return null;
    if (timing.issue != null) return null;

    final answers = offer.ingredients;
    if (answers == null) return null;
    if (!answers.reviewed) return null;
    if (answers.ingredients.trim().isEmpty) return null;
    if (answers.allergens == null) return null;

    return merchantOfferReviewData(offer);
  }
}

/// Unsaved ingredient answers returned when editing an earlier step.
typedef MerchantOfferEdit = ({
  MerchantReviewAction action,
  MerchantOfferIngredientsDraft answers,
});

/// Outcomes available from the local final review. Back has no result.
enum MerchantReviewAction {
  /// Return to Step 1, retaining unsaved values.
  details,

  /// Return to Step 2, retaining ingredient answers.
  timing,

  /// Save all inputs to the existing session draft.
  save,

  /// Publish after the final seller confirmation.
  publish,
}
