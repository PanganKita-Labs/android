import 'package:flutter/material.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_data.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_listing.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

/// Use the selected illustration even after a listing has been edited.
PreviewPhoto merchantPhoto(DemoFood food) =>
    PreviewPhoto.forProduct(food.id) ??
    (food.imageAsset == _alternateAsset
        ? PreviewPhoto.chocolate
        : PreviewPhoto.croissant);

const _alternateAsset = 'assets/prototype/roti.webp';

/// Seeds the editable fields of the two bundled bakery listings.
/// Published offers retain their own complete typed form values.
MerchantOfferDraft merchantCatalogDraft(MockListing listing) {
  final day = DateTime(2026, 12, 14);
  final food = listing.food;
  return (
    details: (
      name: food.title,
      category: 0,
      originalPrice: formatRupiah(food.originalRupiah).substring(2),
      surplusPrice: formatRupiah(food.priceRupiah).substring(2),
      packages: listing.available,
      alternatePhoto: merchantPhoto(food) == PreviewPhoto.chocolate,
      contents: food.id == 'croissant' ? '1 croissant' : listing.contents,
    ),
    timing: MerchantOfferTimingDraft(
      preparedDay: day,
      preparedTime: const TimeOfDay(hour: 14, minute: 0),
      limitDay: DateUtils.dateOnly(day),
      limitTime: const TimeOfDay(hour: 21, minute: 0),
      pickupStart: const TimeOfDay(hour: 18, minute: 0),
      pickupEnd: const TimeOfDay(hour: 20, minute: 0),
      storage: MerchantOfferStorageExample.chilled,
      customerNote: listing.handling,
    ),
    ingredients: MerchantOfferIngredientsDraft(
      ingredients: listing.ingredients,
      specialNotes: listing.note,
      allergens: const {
        MerchantOfferAllergen.wheat,
        MerchantOfferAllergen.milk,
        MerchantOfferAllergen.egg,
      },
      crossContact: MerchantOfferCrossContact.possible,
    ),
    savedAt: null,
  );
}

/// Publishes the confirmed snapshot and keeps its editable draft.
MockListing? publishMerchantOffer(
  BuildContext context,
  ({MerchantOfferIngredientsEntry entry, MerchantOfferReviewData snapshot})
  review,
  MerchantPreviewSession session,
) {
  final (:entry, :snapshot) = review;
  final store = DemoSession.read(context);
  if (store == null || MerchantFinalReview(snapshot).validated == null) {
    return null;
  }
  final owner = entry.owner;
  final id = _listingId(store, entry);
  if (id == null) return null;
  final end = snapshot.timing?.pickupEnd;
  if (end == null) return null;
  final food = _food(snapshot, id, (
    name: store.account.storeName,
    address: session.location,
    end: end,
  ));
  final labels = context.i18n ?? lookupAppLocalizations(const Locale('id'));
  final item = _listing(snapshot, food, labels);
  if (item == null) return null;
  final paused = store.listingFor(id)?.paused;
  if (!store.publish(item.withStock(paused: paused))) return null;
  final MerchantOfferDraft draft = (
    details: entry.details,
    timing: entry.timing,
    ingredients: snapshot.ingredients,
    savedAt: DateTime.now(),
  );
  session.edit(id, () => draft)
    ..value = draft
    ..syncStock(snapshot.packages);
  if (owner is! MerchantListingDraft) owner.value = null;
  return store.listingFor(id);
}

DemoFood _food(
  MerchantOfferReviewData snapshot,
  String id,
  ({String name, String? address, TimeOfDay end}) shop,
) => DemoFood(
  id: id,
  category: snapshot.category,
  merchant: shop.name,
  title: snapshot.name,
  rating: '–',
  priceRupiah: snapshot.surplusPrice,
  originalRupiah: snapshot.originalPrice,
  pickupTime: _time(shop.end),
  distance: '350 m',
  stock: 'Sisa ${snapshot.packages} paket',
  imageAsset: snapshot.alternatePhoto
      ? _alternateAsset
      : 'assets/prototype/store-croissants.webp',
  pickupAddress: shop.address ?? 'Medan, Sumatera Utara',
);

MockListing? _listing(
  MerchantOfferReviewData snapshot,
  DemoFood food,
  AppLocalizations labels,
) {
  final answer = snapshot.ingredients;
  final allergens = answer?.allergens;
  if (answer == null || allergens == null) return null;
  final timing = snapshot.timing;
  final window = _window(timing);
  if (timing == null || window == null) return null;
  final storage = switch (timing.storage) {
    null => null,
    MerchantOfferStorageExample.chilled => labels.merchantTimingChilled,
    MerchantOfferStorageExample.frozen => labels.merchantTimingFrozen,
    MerchantOfferStorageExample.room => labels.merchantTimingRoom,
    MerchantOfferStorageExample.unknown => labels.merchantTimingUnknown,
  };
  if (storage == null) return null;
  return MockListing(
    food: food,
    available: snapshot.packages,
    contents: snapshot.contents,
    made: window.made,
    pickup: window.pickup,
    limit: window.limit,
    storage: storage,
    handling: timing.customerNote.trim(),
    ingredients: answer.ingredients.trim(),
    note: answer.specialNotes.trim(),
    allergens: allergens.isEmpty
        ? labels.merchantIngredientsNone
        : allergens
              .map((item) => merchantAllergenLabel(labels, item))
              .join(', '),
    contact: answer.crossContact == MerchantOfferCrossContact.possible
        ? labels.merchantIngredientsCrossPossible
        : labels.merchantIngredientsCrossUnknown,
  );
}

String _time(TimeOfDay time) =>
    '${time.hour.toString().padLeft(2, '0')}.'
    '${time.minute.toString().padLeft(2, '0')}';

String _when(DateTime day, TimeOfDay time) =>
    '${day.day}/${day.month}/${day.year} · ${_time(time)} WIB';

({String made, String pickup, String limit})? _window(
  MerchantOfferTimingDraft? timing,
) => switch (timing) {
  MerchantOfferTimingDraft(
    preparedDay: final day?,
    preparedTime: final made?,
    limitDay: final date?,
    limitTime: final limit?,
    pickupStart: final start?,
    pickupEnd: final end?,
  ) =>
    (
      made: _when(day, made),
      pickup: '${_time(start)}–${_time(end)} WIB',
      limit: _when(date, limit),
    ),
  _ => null,
};

String? _listingId(DemoSession store, MerchantOfferIngredientsEntry entry) {
  final owner = entry.owner;
  final id = owner is MerchantListingDraft ? owner.id : store.nextListingId;
  if (owner is MerchantListingDraft &&
      !owner.matchesStock(store.listingFor(id)?.available)) {
    return null;
  }
  return id;
}
