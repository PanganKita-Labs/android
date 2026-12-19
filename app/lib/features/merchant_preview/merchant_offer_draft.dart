import 'package:flutter/foundation.dart' show ValueNotifier;

/// A session-only snapshot of the merchant offer form, not a live listing.
typedef MerchantOfferDraft = ({
  String name,
  int? category,
  String originalPrice,
  String surplusPrice,
  int packages,
  String contents,
  bool? alternatePhoto,
  DateTime savedAt,
});

/// Mode and exact app-session owner for a deliberate new Editor draft.
typedef MerchantOfferEditorEntry = ({
  ValueNotifier<MerchantOfferDraft?> owner,
  bool startFresh,
});
