import 'package:flutter/material.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_example.dart';
import 'package:pangankita/features/merchant_preview/store_setup/merchant_store_setup_draft.dart';

/// Local state passed between replacement merchant tabs, discarded on exit.
class MerchantPreviewSession {
  /// Starts a fresh merchant session.
  new();

  /// Reuses only a session explicitly handed over by a merchant tab.
  factory fromRoute(BuildContext context) {
    final entry = ModalRoute.settingsOf(context)?.arguments;
    return entry is MerchantPreviewSession ? entry : MerchantPreviewSession();
  }

  /// Pickup preferences for the current merchant preview only.
  MerchantStoreSetupDraft? setup;

  /// Paused example listings. This never writes stock or order data.
  final paused = <MerchantOfferExample>{};
}

/// A selection from the current merchant list and its local session.
typedef MerchantManagementEntry = ({
  MerchantOfferExample example,
  MerchantPreviewSession session,
});
