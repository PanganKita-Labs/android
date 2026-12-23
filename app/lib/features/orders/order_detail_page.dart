import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/orders/buyer_orders.dart';
import 'package:pangankita/features/orders/order_help_sheet.dart';
import 'package:pangankita/features/shopping/payment/payment_method_mark.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';

const Color _ink = PanganKitaColors.inkDeep;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const _paleGreen = Color(0xFFE9F6EF);
const _merchantRadius = 24.0;
const _productSize = 76.0;
const _productRadius = 10.0;
const _noticeRadius = 16.0;
const _pickupIconSize = 20.0;

/// Tracks a local purchase through preparation, cancellation and handoff.
class OrderDetailPage extends StatelessWidget {
  /// Shows order details for [food].
  ///
  /// Cancellation is available only while the order is being prepared.
  const new({required this.food, this.order, super.key});

  /// Food shown by the order preview card that opened this page.
  final DemoFood food;

  /// Selected receipt, retained when two orders contain the same product.
  final MockOrder? order;
  @override
  Widget build(BuildContext context) {
    final receipt = currentOrder(context, food, order);
    if (receipt == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: I18nText('Tidak ada pesanan yang cocok.')),
      );
    }
    return _OrderDetail(order: receipt);
  }
}

class _OrderDetail extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  DemoFood get food => order.food;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PanganKitaColors.surfaceWarm,
    appBar: AppBar(
      leading: const BackButton(),
      title: const I18nText('Detail Pesanan'),
      actions: [
        IconButton(
          tooltip: translateDisplayText(context, 'Buka Bantuan Pesanan'),
          onPressed: () =>
              OrderHelpSheet.show(context, food: food, order: order),
          icon: const Icon(Icons.help_outline),
        ),
      ],
    ),
    body: SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          _StatusNotice(order: order),
          const SizedBox(height: 16),
          if (order.status != OrderStage.canceled) const _ProgressPreview(),
          const SizedBox(height: 16),
          if (order.status == OrderStage.ready)
            _PickupCodeCard(code: order.displayCode),
          const SizedBox(height: 12),
          _OrderFoodCard(order: order),
          const SizedBox(height: 12),
          _PickupInfoCard(order: order),
          const SizedBox(height: 12),
          _PaymentInfoCard(order: order),
          if (order.note.isNotEmpty) ...[
            const SizedBox(height: 12),
            _DetailCard(
              child: _InfoRow(label: 'Catatan untuk toko', value: order.note),
            ),
          ],
          const SizedBox(height: 20),
          _OrderActions(order: order),
        ],
      ),
    ),
  );
}

class _OrderActions extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      OutlinedButton.icon(
        onPressed: () =>
            OrderHelpSheet.show(context, food: order.food, order: order),
        icon: const Icon(Icons.support_agent_outlined),
        label: const I18nText('Bantuan Pesanan'),
      ),
      const SizedBox(height: PanganKitaSpacing.sm),
      _OrderReportLink(order: order),
      if (order.status == OrderStage.preparing)
        TextButton(
          onPressed: () => _cancel(context),
          child: const I18nText('Batalkan pesanan'),
        ),
    ],
  );

  Future<void> _cancel(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const I18nText('Batalkan pesanan?', textAlign: TextAlign.center),
        content: PairedActions(
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: PanganKitaSpacing.sm,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const I18nText(
                      'Kembali',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const I18nText(
                      'Batalkan',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (confirmed == true && context.mounted) {
      if (DemoSession.read(context)?.cancel(order.id) != true) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: I18nText(
                'Periksa status pesanan atau hubungi toko melalui chat.',
              ),
            ),
          );
      }
    }
  }
}

/// Only ready orders expose a redeemable pickup code.
class _PickupCodeCard extends StatelessWidget {
  const new({required this.code});
  final String code;

  @override
  Widget build(BuildContext context) => _DetailCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        I18nText(
          'Kode pengambilan',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        I18nText(
          code,
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(color: _ink),
        ),
        const SizedBox(height: 6),
        const I18nText('Tunjukkan kode ini di kasir.'),
        const SizedBox(height: PanganKitaSpacing.sm),
        const I18nText(
          'Pesanan selesai setelah toko memeriksa kode '
          'dan menyerahkan pesanan.',
          style: TextStyle(color: _green),
        ),
      ],
    ),
  );
}

/// Displays merchant identity for the selected example order.
class _OrderMerchantLine extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      CircleAvatar(
        radius: _merchantRadius,
        backgroundImage: AssetImage(food.image),
      ),
      const SizedBox(width: 12),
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

/// Displays fixture product details for the order preview.
class _OrderFoodCard extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  DemoFood get food => order.food;
  @override
  Widget build(BuildContext context) => _DetailCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _OrderMerchantLine(food: food),
        const Divider(height: 24),
        for (final line in order.lines)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(_productRadius),
                ),
                child: SizedBox.square(
                  dimension: _productSize,
                  child: Image.asset(line.food.image, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    I18nText(
                      line.food.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    I18nText(
                      '${line.quantity} × ${formatRupiah(line.unitPrice)}',
                    ),
                  ],
                ),
              ),
            ],
          ),
      ],
    ),
  );
}

/// Shows illustrative pickup instructions and status.
class _PickupInfoCard extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  DemoFood get food => order.food;
  @override
  Widget build(BuildContext context) => _DetailCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        I18nText(
          'Informasi pengambilan',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        _PickupLine(
          icon: Icons.location_on_outlined,
          label: 'Lokasi toko',
          value: food.pickupAddress,
        ),
        const SizedBox(height: 8),
        _PickupLine(
          icon: Icons.access_time,
          label: 'Batas pickup',
          value: food.pickupTime,
        ),
        const SizedBox(height: 8),
        _PickupLine(
          icon: Icons.shopping_bag_outlined,
          label: 'Waktu pengambilan',
          value: order.pickup.isEmpty ? food.pickupTime : order.pickup,
        ),
      ],
    ),
  );
}

class _PickupLine extends StatelessWidget {
  const new({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    spacing: PanganKitaSpacing.sm,
    children: [
      Icon(icon, color: _green, size: _pickupIconSize),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(label, style: Theme.of(context).textTheme.bodySmall),
            I18nText(value, style: Theme.of(context).textTheme.titleSmall),
          ],
        ),
      ),
    ],
  );
}

/// Shows a sample payment summary without transaction verification.
class _PaymentInfoCard extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) => _DetailCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        I18nText(
          'Rincian pembayaran',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        _InfoRow(label: 'Subtotal', value: formatRupiah(order.total)),
        const SizedBox(height: 8),
        if (order.id == 'HF-025')
          const _InfoRow(
            label: 'Metode pembayaran',
            value: 'Belum ada pembayaran',
          )
        else
          _PaymentMethodRow(value: order.paymentMethod),
        const Divider(height: 24),
        _InfoRow(
          label: 'Total',
          value: formatRupiah(order.total),
          emphasized: true,
        ),
      ],
    ),
  );
}

/// Explains the current example order status and limitations.
class _StatusNotice extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  DemoFood get food => order.food;
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: _paleGreen,
      borderRadius: const BorderRadius.all(Radius.circular(_noticeRadius)),
      border: Border.all(color: const Color(0xFFC9E8D8)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 27,
            backgroundColor: Color(0xFFD4EFDF),
            child: Icon(Icons.shopping_bag_outlined, color: _green),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                I18nText(
                  '${order.id} · '
                  '${order.stageLabel(context)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                I18nText(switch (order.status) {
                  OrderStage.preparing => 'Toko sedang menyiapkan pesananmu.',
                  OrderStage.ready =>
                    '${translateDisplayText(context, 'Ambil sebelum')} '
                        '${food.pickupTime} WIB.',
                  OrderStage.collected => 'Pesanan sudah diambil!',
                  OrderStage.canceled => 'Alasan pembatalan: Jadwal berubah',
                }),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Displays illustrative order lifecycle steps, not server state.
class _ProgressPreview extends StatelessWidget {
  const new();

  static const _stepSize = 30.0;
  static const _stepCount = 3;
  static const double _lineHeight = _stepSize / 2;
  static const _lineColor = Color(0xFFD2DAD5);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Stack(
      children: [
        Positioned(
          left: constraints.maxWidth / (_stepCount * 2),
          width: constraints.maxWidth * (_stepCount - 1) / _stepCount,
          top: _lineHeight,
          child: const Divider(height: 1, thickness: 2, color: _lineColor),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, label) in [
              'Dibayar',
              context.i18n?.merchantOrdersPreparingTab ?? 'Disiapkan',
              'Siap diambil',
            ].indexed)
              Expanded(
                child: Column(
                  children: [
                    SizedBox.square(
                      dimension: _stepSize,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: PanganKitaColors.surfaceWarm,
                          shape: BoxShape.circle,
                          border: Border.all(color: _lineColor, width: 2),
                        ),
                        child: Center(child: I18nText('${index + 1}')),
                      ),
                    ),
                    const SizedBox(height: 8),
                    I18nText(
                      label,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: _ink),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    ),
  );
}

/// Provides shared presentation styling for order detail sections.
class _DetailCard extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  );
}

/// Shows the selected demo method with its available visual mark.
class _PaymentMethodRow extends StatelessWidget {
  const new({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    final method = MockPaymentMethod.values
        .where((candidate) => candidate.label == value)
        .firstOrNull;
    if (method == null) {
      return _InfoRow(label: 'Metode pembayaran', value: value);
    }

    return Row(
      children: [
        const Expanded(child: I18nText('Metode pembayaran')),
        const SizedBox(width: PanganKitaSpacing.sm),
        Flexible(
          child: Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: PanganKitaSpacing.xs,
            children: [
              PaymentMethodMark(method, iconOnly: true),
              if (method == MockPaymentMethod.qris ||
                  method == MockPaymentMethod.bank)
                I18nText(method.label),
            ],
          ),
        ),
      ],
    );
  }
}

/// Formats a label-value pair in the order preview.
class _InfoRow extends StatelessWidget {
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
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: I18nText(label)),
      const SizedBox(width: 12),
      Flexible(
        child: I18nText(
          value,
          textAlign: TextAlign.end,
          style: emphasized
              ? Theme.of(context).textTheme.titleLarge?.copyWith(color: _green)
              : null,
        ),
      ),
    ],
  );
}

class _OrderReportLink extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) {
    final filed =
        DemoSession.maybeOf(context)?.reports.containsKey(order.id) ?? false;
    return OutlinedButton.icon(
      onPressed: () => Navigator.pushNamed<void>(
        context,
        filed
            ? AppRoutes.orderReportStatusPreview
            : AppRoutes.orderReportPreview,
        arguments: order,
      ).ignore(),
      icon: const Icon(Icons.flag_outlined),
      label: I18nText(filed ? 'Lihat status laporan' : 'Laporkan masalah'),
    );
  }
}
