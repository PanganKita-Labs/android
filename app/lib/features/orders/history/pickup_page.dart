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

const Color _green = PanganKitaColors.brandPrimaryStrong;
const Color _ink = PanganKitaColors.inkDeep;

const _photoRadius = 12.0;
const _photoSize = 72.0;
const _merchantRadius = 26.0;

/// Read-only completed-pickup example from the local orders preview.
class PickupPage extends StatelessWidget {
  /// Displays a completed-pickup preview for [food] and [quantity].
  ///
  /// [quantity] is display input, not confirmation of collected stock.
  /// A review action forwards both values to another local preview route.
  const new({
    required this.food,
    required this.quantity,
    this.order,
    super.key,
  });

  /// Collected receipt, if opened from history.
  final MockOrder? order;

  /// Example listing displayed in the completed order.
  final DemoFood food;

  /// Example quantity displayed in the completed order.
  final int quantity;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PanganKitaColors.surfaceWarm,
    appBar: AppBar(
      leading: const BackButton(),
      title: const I18nText('Pengambilan'),
    ),
    body: SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
        children: [
          const CircleAvatar(
            radius: 52,
            backgroundColor: PanganKitaColors.positiveSurface,
            child: Icon(Icons.shopping_bag_outlined, size: 56, color: _green),
          ),
          const SizedBox(height: 12),
          I18nText(
            'Pesanan sudah diambil!',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge
                ?.copyWith(color: _green),
          ),
          const SizedBox(height: 6),
          const I18nText(
            'Terima kasih sudah menyelamatkan makanan.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          _PickupSummary(
            order:
                order ??
                sampleOrder(
                  food,
                  quantity: quantity,
                  status: OrderStage.collected,
                ),
          ),
          const SizedBox(height: 12),

          _PickupActions(food: food, quantity: quantity, order: order),
        ],
      ),
    ),
  );
}

/// Shows review and navigation actions for a pickup preview.
class _PickupActions extends StatelessWidget {
  const new({required this.food, required this.quantity, required this.order});
  final MockOrder? order;

  final DemoFood food;
  final int quantity;

  @override
  Widget build(BuildContext context) => PairedActions(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (order case final entry?
            when DemoSession.maybeOf(context)?.reviewed(entry.id) == true)
          const Center(child: I18nText('Sudah diulas'))
        else
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: PanganKitaColors.brandPrimary,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.review,
              arguments: order ?? (food: food, quantity: quantity),
            ).ignore(),
            icon: const Icon(Icons.star),
            label: const I18nText('Beri Ulasan'),
          ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.home,
            (route) => false,
          ).ignore(),
          icon: const Icon(Icons.home_outlined),
          label: const I18nText('Kembali ke Beranda'),
        ),
      ],
    ),
  );
}

/// Shows the merchant and address from the supplied fixture.
class _PickupMerchant extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      CircleAvatar(
        radius: _merchantRadius,
        backgroundImage: AssetImage(food.image),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.merchant,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            I18nText(food.pickupAddress),
          ],
        ),
      ),
    ],
  );
}

/// Displays the fixture food and preview quantity.
class _PickupProduct extends StatelessWidget {
  const new({required this.line});
  final MockLine line;
  DemoFood get food => line.food;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(_photoRadius)),
        child: SizedBox.square(
          dimension: _photoSize,
          child: Image.asset(food.image, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              food.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            I18nText('${line.quantity} × ${formatRupiah(line.unitPrice)}'),
          ],
        ),
      ),
    ],
  );
}

/// Shows illustrative pickup and payment information.
class _PickupSummary extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PickupMerchant(food: order.food),
          const SizedBox(height: 12),
          for (final line in order.lines) _PickupProduct(line: line),
          const Divider(height: 20),
          _SummaryRow(
            label: 'Kode pengambilan',
            value:
                '${order.displayCode} · '
                '${translateDisplayText(context, 'Terpakai')}',
          ),
          const SizedBox(height: 12),
          const _SummaryRow(label: 'Waktu pengambilan', value: '19.48 WIB'),
          const Divider(height: 20),
          _SummaryRow(
            label: 'Total',
            value: formatRupiah(order.total),
            emphasized: true,
          ),
        ],
      ),
    ),
  );
}

/// Formats one key-value entry in the pickup preview.
class _SummaryRow extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: I18nText(label)),
      const SizedBox(width: 8),
      Flexible(
        child: I18nText(
          value,
          textAlign: TextAlign.end,
          style: emphasized
              ? Theme.of(context).textTheme.titleLarge?.copyWith(color: _green)
              : Theme.of(context).textTheme.bodyMedium?.copyWith(color: _ink),
        ),
      ),
    ],
  );
}
