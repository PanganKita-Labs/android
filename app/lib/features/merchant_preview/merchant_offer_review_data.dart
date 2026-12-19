import 'package:pangankita/features/merchant_preview/merchant_offer_timing_draft.dart';

/// Visible, validated first-step values from the current Editor form.
typedef MerchantOfferReviewData = ({
  String name,
  String category,
  String contents,
  int originalPrice,
  int surplusPrice,
  int packages,
  bool alternatePhoto,
  MerchantOfferTimingDraft? timing,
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
