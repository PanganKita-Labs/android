import 'package:flutter/material.dart' show TimeOfDay;
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_draft.dart';

/// A new example batch. Nothing here is copied from prior stock or timing.
class MerchantOfferCopyDraft {
  /// A blank example draft can be saved for the application preview session.
  const new({this.quantity = '', this.days = const {}, this.clocks = const {}});

  /// Unsent example quantity; this is not an inventory count.
  final String quantity;

  /// Example dates explicitly entered in this session.
  final Map<MerchantCopyDay, DateTime> days;

  /// Example times explicitly entered in this session.
  final Map<MerchantCopyClock, TimeOfDay> clocks;

  /// Checks form completeness and WIB chronology only, not food safety.
  MerchantCopyIssue? get issue {
    final count = int.tryParse(quantity.trim(), radix: 10);
    if (count == null || count <= 0) return MerchantCopyIssue.incomplete;
    final issue = checkOfferSchedule(
      preparation: (
        day: days[MerchantCopyDay.prepared],
        time: clocks[MerchantCopyClock.prepared],
      ),
      deadline: (
        day: days[MerchantCopyDay.limit],
        time: clocks[MerchantCopyClock.limit],
      ),
      pickup: (
        start: clocks[MerchantCopyClock.pickupStart],
        end: clocks[MerchantCopyClock.pickupEnd],
      ),
    );
    return switch (issue) {
      MerchantOfferTimingIssue.incomplete => MerchantCopyIssue.incomplete,
      MerchantOfferTimingIssue.limitOrder => MerchantCopyIssue.limit,
      MerchantOfferTimingIssue.pickupOrder => MerchantCopyIssue.pickupOrder,
      MerchantOfferTimingIssue.pickupBounds => MerchantCopyIssue.pickupBounds,
      null => null,
    };
  }
}

/// Display fields from each closed sample. Stock and dates start blank.
enum MerchantCopyExample {
  /// Cream croissant.
  croissant(30000, 15000),

  /// Chocolate bread.
  bread(20000, 10000);

  new(this.normalRupiah, this.surplusRupiah);

  /// Illustrative normal price in whole rupiah.
  final int normalRupiah;

  /// Illustrative surplus price in whole rupiah.
  final int surplusRupiah;
}

/// Available date fields for the example, not eligibility dates.
enum MerchantCopyDay {
  /// Example day of preparation.
  prepared,

  /// Example day for the seller-entered limit.
  limit,
}

/// Local clock fields; the example labels pickup in WIB.
enum MerchantCopyClock {
  /// Example time of preparation.
  prepared,

  /// Example seller-entered time limit.
  limit,

  /// Example pickup start on [MerchantCopyDay.prepared].
  pickupStart,

  /// Example pickup end on [MerchantCopyDay.prepared].
  pickupEnd,
}

/// Local consistency issues, not product or food-safety decisions.
enum MerchantCopyIssue {
  /// Quantity is missing or invalid, or a date or time is missing.
  incomplete,

  /// The example limit must follow the example preparation time.
  limit,

  /// The example pickup end must follow the start.
  pickupOrder,

  /// The example pickup window must fit inside the supplied dates and times.
  pickupBounds,
}
