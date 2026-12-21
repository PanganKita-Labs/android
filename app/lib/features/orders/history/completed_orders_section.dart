import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/buyer_orders.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';

const Color _ink = PanganKitaColors.inkCool;
const _gap = 12.0;
const _historyGap = 28.0;
const _photoSize = 76.0;
const _photoRadius = 12.0;
const _merchantRadius = 18.0;
const Color _badgeColor = PanganKitaColors.positiveSurfaceMuted;

/// Collected orders for the current buyer, grouped by pickup date.
class CompletedOrdersSection extends StatelessWidget {
  /// Displays completed orders matching [query].
  ///
  /// The empty-string default shows the whole local pickup history.
  const new({super.key, this.query = ''});

  /// Filters receipts by reference, product or merchant name.
  final String query;

  @override
  Widget build(BuildContext context) {
    final orders = ordersMatching(context, query, OrderStage.collected);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _historyGap,
      children: [
        for (final (index, order) in orders.indexed)
          _DatedCompletedExample(
            order: order,
            showDate:
                index == 0 ||
                orders[index - 1].historyDate != order.historyDate,
          ),
        if (orders.isEmpty)
          if (query.trim().isEmpty)
            const I18nText('Belum ada pesanan yang selesai.')
          else
            const I18nText('Tidak ada pesanan yang cocok.'),
      ],
    );
  }
}

/// Groups completed-order fixtures under a sample date.
class _DatedCompletedExample extends StatelessWidget {
  const new({required this.order, required this.showDate});
  final bool showDate;
  final MockOrder order;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (showDate) ...[
        I18nText(
          order.historyDate,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(color: _ink),
        ),
        const SizedBox(height: 14),
      ],
      Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: _gap,
            children: [
              _MerchantHeader(food: order.food),
              for (final line in order.lines) _CompletedItem(line: line),
              const Divider(height: 1),
              Row(
                children: [
                  const Expanded(child: I18nText('Total pembayaran')),
                  I18nText(
                    formatRupiah(order.total),
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: PanganKitaColors.brandPrimary),
                  ),
                ],
              ),
              _CompletedActions(order: order),
            ],
          ),
        ),
      ),
    ],
  );
}

/// Shows the merchant identity for a completed-order example.
class _MerchantHeader extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      CircleAvatar(
        radius: _merchantRadius,
        backgroundImage: AssetImage(food.image),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: I18nText(
          food.merchant,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
      const DecoratedBox(
        decoration: BoxDecoration(
          color: _badgeColor,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: I18nText(
            'Selesai',
            style: TextStyle(color: PanganKitaColors.brandPrimary),
          ),
        ),
      ),
    ],
  );
}

/// Displays one historical fixture item, quantity, and price.
class _CompletedItem extends StatelessWidget {
  const new({required this.line});
  final MockLine line;
  DemoFood get food => line.food;
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(_photoRadius)),
        child: SizedBox.square(
          dimension: _photoSize,
          child: Image.asset(food.image, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(food.title, style: Theme.of(context).textTheme.titleSmall),
            I18nText('${line.quantity} × ${formatRupiah(line.unitPrice)}'),
            const I18nText(
              'Waktu diambil: 19.48 WIB',
              style: TextStyle(color: PanganKitaColors.brandPrimary),
            ),
          ],
        ),
      ),
    ],
  );
}

/// Provides display-only actions for the completed example.
///
/// No new purchase, review, or payment is created automatically.
class _CompletedActions extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) => PairedActions(
    child: IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pushNamed(
                context,
                AppRoutes.pickup,
                arguments: order,
              ).ignore(),
              child: const I18nText('Lihat Detail'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: DemoSession.maybeOf(context)?.reviewed(order.id) == true
                ? const Center(child: I18nText('Sudah diulas'))
                : FilledButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.review,
                      arguments: order,
                    ).ignore(),
                    child: const I18nText('Beri Ulasan'),
                  ),
          ),
        ],
      ),
    ),
  );
}
