import 'package:pangankita/shared/models/demo_food.dart';

/// One merchant's in-memory order, identified independently of its products.
class MockOrder {
  /// Freezes the purchased lines and buyer at the time of payment.
  new({
    required this.id,
    required this.code,
    required List<MockLine> lines,
    required this.buyer,
    required this.identity,
    this.paymentMethod = 'QRIS',
    this.pickup = '',
    this.note = '',
    this.status = OrderStage.preparing,
  }) : lines = List.unmodifiable(lines);

  /// Display identifier.
  final String id;

  /// Six-digit local pickup reference.
  final String code;

  /// Account that placed this order.
  final String identity;

  /// Buyer display name.
  final String buyer;

  /// Purchased items.
  final List<MockLine> lines;

  /// Message to the merchant.
  final String note;

  /// Chosen payment label.
  final String paymentMethod;

  /// Pickup window confirmed at checkout.
  final String pickup;

  /// Current reservation state.
  final OrderStage status;

  /// First product for the order thumbnail.
  DemoFood get food => lines.first.food;

  /// Amount paid.
  int get total => lines.fold(0, (sum, item) => sum + item.total);

  /// Total packages.
  int get quantity => lines.fold(0, (sum, item) => sum + item.quantity);

  /// Keeps the original receipt intact when the order progresses.
  MockOrder withStage(OrderStage stage) => MockOrder(
    id: id,
    code: code,
    lines: lines,
    buyer: buyer,
    identity: identity,
    note: note,
    paymentMethod: paymentMethod,
    pickup: pickup,
    status: stage,
  );
}

/// Supported simulated checkout methods. No payment credentials are stored.
enum MockPaymentMethod {
  /// Uses the existing QRIS artwork without creating a payment code.
  qris('QRIS'),

  /// Local OVO selection.
  ovo('OVO'),

  /// Local DANA selection.
  dana('DANA'),

  /// Bank transfer without an account number or transfer instructions.
  bank('Transfer bank');

  new(this.label);

  /// Canonical label used in order snapshots before localization.
  final String label;
}

/// Transitions follow preparation, pickup readiness and terminal handoff.
enum OrderStage {
  /// Paid and awaiting preparation.
  preparing,

  /// Pickup code may be redeemed.
  ready,

  /// Picked up once.
  collected,

  /// Reservation returned to stock.
  canceled,
}

/// Price and quantity frozen at checkout.
class MockLine {
  /// Includes the selected add-ons in the unit price.
  const new({
    required this.food,
    required this.quantity,
    required this.unitPrice,
  });

  /// Snapshot of the offer as purchased.
  final DemoFood food;

  /// Number of packages.
  final int quantity;

  /// Single package price, in whole rupiah.
  final int unitPrice;

  /// Cost of this line.
  int get total => unitPrice * quantity;
}
