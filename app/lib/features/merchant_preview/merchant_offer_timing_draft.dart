import 'package:flutter/material.dart' show TimeOfDay;

/// In-memory inputs for the merchant time and storage example only.
class MerchantOfferTimingDraft {
  /// Records form inputs without storing them or certifying food safety.
  const new({
    this.preparedDay,
    this.preparedTime,
    this.limitDay,
    this.limitTime,
    this.pickupStart,
    this.pickupEnd,
    this.storage,
    this.storeNote = '',
    this.customerNote = '',
  });

  /// Example preparation calendar day.
  final DateTime? preparedDay;

  /// Example preparation clock time (WIB).
  final TimeOfDay? preparedTime;

  /// Example consumption-limit calendar day.
  final DateTime? limitDay;

  /// Example consumption-limit clock time (WIB).
  final TimeOfDay? limitTime;

  /// Example pickup start on [preparedDay], in WIB.
  final TimeOfDay? pickupStart;

  /// Example pickup end on [preparedDay], in WIB.
  final TimeOfDay? pickupEnd;

  /// Seller-selected example storage label; not an approved condition.
  final MerchantOfferStorageExample? storage;

  /// Optional, unsent example note for the store.
  final String storeNote;

  /// Optional, unsent example note after pickup.
  final String customerNote;

  /// Whether pickup ends at or after the seller-entered limit for this example.
  bool get pickupEndNotBeforeLimit {
    final end = _onDay(preparedDay, pickupEnd);
    final limit = _onDay(limitDay, limitTime);
    return end != null && limit != null && !end.isBefore(limit);
  }

  /// Suggests an earlier pickup end without changing any seller input.
  ///
  /// Uses the last whole hour before the entered limit when it follows the
  /// pickup start. Otherwise it tries the last minute before that limit.
  /// No suggestion is given when changing the end alone cannot fix the
  /// preview window. This is schedule arithmetic, not food guidance.
  TimeOfDay? get pickupEndSuggestion {
    if (!pickupEndNotBeforeLimit) return null;
    final moments = (
      prepared: _onDay(preparedDay, preparedTime),
      start: _onDay(preparedDay, pickupStart),
      limit: _onDay(limitDay, limitTime),
    );
    if (moments case (
      :final DateTime prepared,
      :final DateTime start,
      :final DateTime limit,
    )) {
      if (start.isBefore(prepared)) return null;
      return _latestPickupEnd(start: start, limit: limit);
    }
    return null;
  }

  /// Returns the first form inconsistency, or null for a complete example.
  ///
  /// This checks an internally consistent preview, not food safety or
  /// eligibility. Pickup starts and ends on the preparation calendar day.
  MerchantOfferTimingIssue? get issue {
    if (storage == null) return MerchantOfferTimingIssue.incomplete;
    return checkOfferSchedule(
      preparedDay: preparedDay,
      preparedTime: preparedTime,
      limitDay: limitDay,
      limitTime: limitTime,
      pickupStart: pickupStart,
      pickupEnd: pickupEnd,
    );
  }
}

/// Compares civil minutes for both merchant previews, in feedback order.
///
/// The pickup window belongs to [preparedDay]. Starting at preparation is
/// allowed, but the end must be strictly earlier than the entered limit.
MerchantOfferTimingIssue? checkOfferSchedule({
  required DateTime? preparedDay,
  required TimeOfDay? preparedTime,
  required DateTime? limitDay,
  required TimeOfDay? limitTime,
  required TimeOfDay? pickupStart,
  required TimeOfDay? pickupEnd,
}) {
  final times = (
    prepared: _onDay(preparedDay, preparedTime),
    limit: _onDay(limitDay, limitTime),
    start: _onDay(preparedDay, pickupStart),
    end: _onDay(preparedDay, pickupEnd),
  );
  if (times case (
    :final DateTime prepared,
    :final DateTime limit,
    :final DateTime start,
    :final DateTime end,
  )) {
    if (!limit.isAfter(prepared)) return MerchantOfferTimingIssue.limitOrder;
    if (!end.isAfter(start)) return MerchantOfferTimingIssue.pickupOrder;
    if (start.isBefore(prepared) || !end.isBefore(limit)) {
      return MerchantOfferTimingIssue.pickupBounds;
    }
    return null;
  }
  return MerchantOfferTimingIssue.incomplete;
}

/// Illustrative storage choices, not temperatures or recommendations.
enum MerchantOfferStorageExample {
  /// Example chilled category.
  chilled,

  /// Example frozen category.
  frozen,

  /// Example room-temperature category.
  room,

  /// The example storage condition has not been described.
  unknown,
}

/// Reasons a local preview cannot proceed.
enum MerchantOfferTimingIssue {
  /// A date, time, or storage label is missing.
  incomplete,

  /// The example limit is not later than preparation.
  limitOrder,

  /// The example pickup end is not later than its start.
  pickupOrder,

  /// The example pickup is outside preparation and consumption limit.
  pickupBounds,
}

TimeOfDay? _latestPickupEnd({
  required DateTime start,
  required DateTime limit,
}) {
  final lastMinute = limit.subtract(const Duration(minutes: 1));
  if (!lastMinute.isAfter(start)) return null;
  final wholeHour = lastMinute.subtract(Duration(minutes: lastMinute.minute));
  return TimeOfDay.fromDateTime(
    wholeHour.isAfter(start) ? wholeHour : lastMinute,
  );
}

DateTime? _onDay(DateTime? day, TimeOfDay? clock) {
  if (day == null || clock == null) return null;

  // All entries share WIB; UTC arithmetic compares civil values without
  // applying the device's timezone or treating them as real timestamps.
  return DateTime.utc(day.year, day.month, day.day, clock.hour, clock.minute);
}
