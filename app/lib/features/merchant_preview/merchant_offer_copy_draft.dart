import 'package:flutter/material.dart' show TimeOfDay;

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
    final preparedDay = days[MerchantCopyDay.prepared];
    final times = (
      prepared: _onDay(preparedDay, clocks[MerchantCopyClock.prepared]),
      limit: _onDay(
        days[MerchantCopyDay.limit],
        clocks[MerchantCopyClock.limit],
      ),
      start: _onDay(preparedDay, clocks[MerchantCopyClock.pickupStart]),
      end: _onDay(preparedDay, clocks[MerchantCopyClock.pickupEnd]),
    );

    if (times
        case (
          :final DateTime prepared,
          :final DateTime limit,
          :final DateTime start,
          :final DateTime end,
        )
        when count != null && count > 0) {
      if (!limit.isAfter(prepared)) return MerchantCopyIssue.limit;
      if (!end.isAfter(start)) return MerchantCopyIssue.pickupOrder;
      if (start.isBefore(prepared) || !end.isBefore(limit)) {
        return MerchantCopyIssue.pickupBounds;
      }
      return null;
    }
    return MerchantCopyIssue.incomplete;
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

DateTime? _onDay(DateTime? day, TimeOfDay? clock) {
  if (day == null || clock == null) return null;
  // Use civil values for comparison; the device timezone is not consulted.
  return DateTime.utc(day.year, day.month, day.day, clock.hour, clock.minute);
}
