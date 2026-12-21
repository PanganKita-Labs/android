import 'package:flutter/material.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_example.dart';
import 'package:pangankita/features/merchant_preview/store_setup/merchant_store_setup_draft.dart';
import 'package:pangankita/shared/demo_session.dart';

/// Local state passed between replacement merchant tabs, discarded on exit.
class MerchantPreviewSession {
  /// Starts a fresh merchant session.
  new();

  final _edits = <String, MerchantListingDraft>{};

  /// Returns the independent draft for a particular active offer.
  MerchantListingDraft edit(String id, MerchantOfferDraft Function() seed) =>
      _edits.putIfAbsent(id, () => MerchantListingDraft(id, seed()));

  /// Rejects a draft owned by another session, including stale route entries.
  bool owns(Object entry, ValueNotifier<MerchantOfferDraft?> draft) =>
      identical(entry, draft) ||
      (entry is MerchantListingDraft && identical(entry, _edits[entry.id]));

  /// Releases the listing editors when this account session ends.
  void dispose() {
    for (final draft in _edits.values) {
      draft.dispose();
    }
    _edits.clear();
  }

  /// Editable display name, address and contact for this local store.
  String? storeName;

  /// Pickup address entered in store setup.
  String? location;

  /// Optional contact entered in store setup.
  String? contact;

  /// Last-known stock is read-only while the connection scenario is active.
  bool offline = false;

  /// The bundled draft is offered once per merchant session.
  bool initialized = false;

  /// Pickup preferences for the current merchant preview only.
  MerchantStoreSetupDraft? setup;
}

/// A selection from the current merchant list and its local session.
typedef MerchantManagementEntry = ({
  MerchantOfferExample example,
  MerchantPreviewSession session,
});

/// Existing offer identity kept distinct from the create-offer draft.
class MerchantListingDraft extends ValueNotifier<MerchantOfferDraft?> {
  /// Starts from a validated snapshot of the selected listing.
  new(this.id, MerchantOfferDraft initial)
    : _stock = initial.details.packages,
      super(initial);

  int _stock;

  /// Publishing a stale form must never replace a newer reservation.
  bool matchesStock(int? available) => _stock == available;

  /// Never restore a stale available quantity over an intervening reservation.
  void syncStock(int available) {
    final draft = value;
    if (_stock == available || draft == null) return;
    _stock = available;
    final prior = draft.details;
    value = (
      details: (
        name: prior.name,
        category: prior.category,
        originalPrice: prior.originalPrice,
        surplusPrice: prior.surplusPrice,
        alternatePhoto: prior.alternatePhoto,
        contents: prior.contents,
        packages: available,
      ),
      timing: draft.timing,
      ingredients: draft.ingredients,
      savedAt: draft.savedAt,
    );
  }

  /// Stable catalog key for publishing changes without duplicating the offer.
  final String id;
}

/// Uses the registered merchant name on every tab, including after an edit.
String merchantName(BuildContext context) {
  final name = DemoSession.maybeOf(context)?.account.storeName;
  return name == null || name.trim().isEmpty ? 'Toko Roti Sore' : name;
}

/// Shared subtitle for merchant tools.
String merchantSubtitle(BuildContext context) =>
    '${merchantName(context)} · Medan';
