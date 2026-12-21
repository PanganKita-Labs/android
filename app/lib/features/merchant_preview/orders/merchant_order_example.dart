import 'package:flutter/material.dart';
import 'package:pangankita/shared/models/mock_order.dart';

/// The complete pickup preparation queue for the merchant preview.
///
/// The examples are in pickup deadline order. They never represent real
/// orders, people, payments or food-safety verification.
enum MerchantOrderExample {
  /// First synthetic order; the supplied example includes a handling note.
  croissant(
    reference: 'TRS-1042',
    buyer: 'Nadia',
    quantity: 2,
    totalRupiah: 30000,
    deadline: TimeOfDay(hour: 19, minute: 0),
  ),

  /// Second synthetic order, with no supplied handling note.
  chocolateBread(
    reference: 'TRS-1043',
    buyer: 'Rina',
    quantity: 1,
    totalRupiah: 10000,
    deadline: TimeOfDay(hour: 20, minute: 0),
  );

  new({
    required this.reference,
    required this.buyer,
    required this.quantity,
    required this.totalRupiah,
    required this.deadline,
  });

  /// Deliberately fictional sample order reference.
  final String reference;

  /// Anonymous display suffix for the example buyer.
  final String buyer;

  /// Sample package quantity.
  final int quantity;

  /// Example whole-rupiah total, not a payment.
  final int totalRupiah;

  /// Example wall clock deadline in WIB.
  final TimeOfDay deadline;

  /// Displays [deadline] using the current locale's 24-hour formatting.
  String deadlineLabel(BuildContext context) =>
      MaterialLocalizations.of(context)
          .formatTimeOfDay(deadline, alwaysUse24HourFormat: true);
}

/// Sorts matching orders by their earliest pickup deadline.
List<MockOrder> merchantQueue(Iterable<MockOrder> orders, OrderStage status) =>
    orders.where((entry) => entry.status == status).toList()
      ..sort((first, second) => first.deadline.compareTo(second.deadline));

/// Time labels shared between the order tabs and the store dashboard.
extension MerchantDeadline on MockOrder {
  /// The seed orders have individually agreed pickup deadlines.
  String get deadline => id == 'TRS-1042' ? '19.00' : food.pickupTime;

  /// Localized clock for a store pickup window.
  String deadlineLabel(BuildContext context) {
    final fixture = MerchantOrderExample.values
        .where((entry) => entry.reference == id)
        .firstOrNull;
    return fixture?.deadlineLabel(context) ?? deadline;
  }
}
