import 'package:pangankita/i18n/i18n.dart';

/// The merchant's unverified, in-memory ingredient example.
class MerchantOfferIngredientsDraft {
  /// Records only explicit example answers; nothing is sent or certified.
  const new({
    this.ingredients = '',
    this.specialNotes = '',
    this.allergens,
    this.crossContact,
    this.reviewed = false,
  });

  /// Free-text list entered for the example.
  final String ingredients;

  /// Optional free-text example, not safe-handling instructions.
  final String specialNotes;

  /// Null is unanswered; an empty set is an explicit demo declaration.
  final Set<MerchantOfferAllergen>? allergens;

  /// The optional, explicitly selected cross-contact example.
  final MerchantOfferCrossContact? crossContact;

  /// Whether the merchant reviewed the sample inputs, not their accuracy.
  final bool reviewed;
}

/// Illustrative input labels, not an exhaustive or verified allergen list.
enum MerchantOfferAllergen {
  /// Wheat entered for the example.
  wheat,

  /// Milk entered for the example.
  milk,

  /// Egg entered for the example.
  egg,

  /// Peanuts entered for the example.
  peanut,

  /// Soy entered for the example.
  soy,

  /// Seafood entered for the example.
  seafood,
}

/// Uses the same localized allergen name on the form and in the offer review.
String merchantAllergenLabel(
  AppLocalizations copy,
  MerchantOfferAllergen item,
) => switch (item) {
  MerchantOfferAllergen.wheat => copy.merchantIngredientsWheat,
  MerchantOfferAllergen.milk => copy.merchantIngredientsMilk,
  MerchantOfferAllergen.egg => copy.merchantIngredientsEgg,
  MerchantOfferAllergen.peanut => copy.merchantIngredientsPeanut,
  MerchantOfferAllergen.soy => copy.merchantIngredientsSoy,
  MerchantOfferAllergen.seafood => copy.merchantIngredientsSeafood,
};

/// Illustrative cross-contact declarations, not absence or safety findings.
enum MerchantOfferCrossContact {
  /// The available information does not establish cross-contact.
  unknown,

  /// The example includes a possible cross-contact.
  possible,
}
