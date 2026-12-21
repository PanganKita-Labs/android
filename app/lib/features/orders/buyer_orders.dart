import 'package:flutter/widgets.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

/// Snapshot for isolated views that have no application session.
MockOrder sampleOrder(
  DemoFood food, {
  OrderStage status = OrderStage.ready,
  int quantity = 2,
}) => MockOrder(
  id: food.id == 'buns' ? 'MWR-028' : 'SK-027',
  code: '482631',
  buyer: 'Vincent',
  identity: '',
  status: status,
  lines: [
    MockLine(food: food, quantity: quantity, unitPrice: food.priceRupiah),
  ],
);

/// Resolves the precise order for this buyer, even after a repeat purchase.
MockOrder? currentOrder(BuildContext context, DemoFood food, MockOrder? order) {
  final session = DemoSession.maybeOf(context);
  if (session == null) return order ?? sampleOrder(food);
  if (order == null) return session.orderFor(food);
  return session.buyerOrders.where((entry) => entry.id == order.id).firstOrNull;
}

/// Filters only the current account's receipts, including every purchased line.
List<MockOrder> ordersMatching(
  BuildContext context,
  String query,
  OrderStage stage,
) {
  final session = DemoSession.maybeOf(context);
  final orders =
      session?.buyerOrders ??
      [
        if (stage != OrderStage.canceled)
          sampleOrder(
            stage == OrderStage.collected
                ? DemoFood.examples[1]
                : DemoFood.examples.first,
            status: stage,
          ),
        sampleOrder(
          stage == OrderStage.collected
              ? DemoFood.examples.first
              : DemoFood.examples[1],
          status: stage,
        ),
      ];
  return orders.where((order) {
    final matches =
        order.status == stage ||
        (stage == OrderStage.ready && order.status == OrderStage.preparing);
    return matches &&
        (order.id.toLowerCase().contains(query.toLowerCase()) ||
            order.lines.any((line) => line.food.matches(query, 'Semua')));
  }).toList();
}

/// Presentation-only labels derived from the actual order state.
extension BuyerOrders on MockOrder {
  /// Human-readable code, without modifying the stored value.
  String get displayCode => code.replaceFirstMapped(
    RegExp(r'^(\d{3})(\d{3})$'),
    (match) => '${match[1]} ${match[2]}',
  );

  /// Calendar grouping for the December session and October history.
  String get historyDate =>
      id == 'RB-026' || id == 'HF-025' ? '26 Oktober 2026' : '14 Desember 2026';

  /// Localized receipt state.
  String stageLabel(BuildContext context) => switch (status) {
    OrderStage.ready => translateDisplayText(context, 'Siap diambil'),
    OrderStage.preparing =>
      context.i18n?.merchantOrdersPreparingTab ?? 'Disiapkan',
    OrderStage.collected => translateDisplayText(context, 'Selesai'),
    OrderStage.canceled => translateDisplayText(context, 'Dibatalkan'),
  };
}
