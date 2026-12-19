import 'package:flutter/material.dart';

/// The complete pickup preparation queue for the merchant preview.
///
/// The examples are in pickup deadline order. They never represent real
/// orders, people, payments or food-safety verification.
enum MerchantOrderExample {
  /// First synthetic order; the supplied example includes a handling note.
  croissant(
    reference: 'DEMO-1042',
    buyer: 'A',
    quantity: 2,
    totalRupiah: 30000,
    deadline: TimeOfDay(hour: 19, minute: 0),
  ),

  /// Second synthetic order, with no supplied handling note.
  chocolateBread(
    reference: 'DEMO-1043',
    buyer: 'B',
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
