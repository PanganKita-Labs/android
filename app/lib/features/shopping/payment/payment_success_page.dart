import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';

const Color _green = PanganKitaColors.brandPrimaryStrong;
const Color _ink = PanganKitaColors.inkDeep;
const Color _orange = PanganKitaColors.referenceOrange;
const _cardRadius = 16.0;
const _photoRadius = 10.0;
const _photoSize = 66.0;
const _merchantRadius = 26.0;

const _identityGap = 12.0;
const _receiptAmountSize = 34.0;
const _receiptSpacing = 10.0;
const _stackScale = 1.25;
const _paidAt = '19.15 WIB';

/// Confirmation of one local transaction, independent of future cart edits.
class PaymentSuccessPage extends StatelessWidget {
  /// Uses a checked-out order when available or the selected mock lines.
  const new({required this.cart, this.order, super.key});

  /// Cart owner for a standalone view.
  final DemoCart cart;

  /// Immutable order created at confirmation.
  final MockOrder? order;

  MockOrder? _receipt(BuildContext context) {
    final session = DemoSession.maybeOf(context);
    if (session != null) {
      return session.buyerOrders
          .where((entry) => entry.id == order?.id)
          .firstOrNull;
    }
    if (order != null || cart.selectedLines.isEmpty) return order;
    return MockOrder(
      id: 'MWR-028',
      code: '482631',
      buyer: 'Vincent',
      identity: '',
      lines: cart.orderLines,
      paymentMethod: cart.paymentMethod.label,
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (context, child) {
      final purchase = _receipt(context);
      return Scaffold(
        backgroundColor: PanganKitaColors.surfaceWarm,
        appBar: AppBar(
          leading: const BackButton(),
          title: const I18nText('Pembayaran'),
          actions: [
            if (purchase != null)
              IconButton(
                tooltip: translateDisplayText(context, 'Bukti pembayaran'),
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => _Receipt(order: purchase),
                  ),
                ),
                icon: const Icon(Icons.receipt_long_outlined),
              ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: purchase == null
              ? const Center(
                  child: I18nText(
                    'Keranjang kosong. Belum ada status pembayaran.',
                  ),
                )
              : _Confirmation(order: purchase),
        ),
        bottomNavigationBar: purchase == null
            ? null
            : _SuccessActions(order: purchase),
      );
    },
  );
}

class _SuccessHeader extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const CircleAvatar(
        radius: 42,
        backgroundColor: Color(0xFFDDF3E6),
        child: CircleAvatar(
          radius: 32,
          backgroundColor: _green,
          child: Icon(Icons.check, color: Colors.white, size: 40),
        ),
      ),
      const SizedBox(height: 8),
      I18nText(
        'Pembayaran berhasil',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineMedium
            ?.copyWith(color: _ink),
      ),
      const SizedBox(height: 4),
      const I18nText(
        'Toko sedang menyiapkan pesananmu.',
        textAlign: TextAlign.center,
      ),
    ],
  );
}

class _PaymentSummary extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(_cardRadius)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        spacing: PanganKitaSpacing.xs,
        children: [
          Row(
            spacing: _identityGap,
            children: [
              CircleAvatar(
                radius: _merchantRadius,
                backgroundImage: AssetImage(order.food.image),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    I18nText(
                      order.food.merchant,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    I18nText(order.food.pickupAddress),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 16),
          _SummaryRow(label: 'Total', value: formatRupiah(order.total)),
          _SummaryRow(label: 'Metode pembayaran', value: order.paymentMethod),
          const _SummaryRow(
            label: 'Waktu pembayaran',
            value: '14 Des 2026 · $_paidAt',
          ),
          _SummaryRow(label: 'ID pesanan', value: order.id),
        ],
      ),
    ),
  );
}

class _PickupNotice extends StatelessWidget {
  const new({required this.time});

  final String time;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      color: Color(0xFFFFEBD3),
      borderRadius: BorderRadius.all(Radius.circular(_cardRadius)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          const Icon(Icons.schedule_outlined, size: 34, color: _orange),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                I18nText(
                  time,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: _orange),
                ),
                const I18nText('Tunjukkan kode pengambilan di kasir.'),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

/// Displays one cart product as a hypothetical purchased item.
class _ProductCard extends StatelessWidget {
  const new({required this.line});

  final MockLine line;

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(_photoRadius)),
            child: SizedBox.square(
              dimension: _photoSize,
              child: Image.asset(line.food.image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                I18nText(
                  line.food.title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                I18nText(line.food.merchant),
                if (MediaQuery.textScalerOf(context).scale(1) >= _stackScale)
                  Text(
                    formatRupiah(line.total),
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(color: _green),
                  ),
                I18nText('${line.quantity} x ${formatRupiah(line.unitPrice)}'),
              ],
            ),
          ),
          if (MediaQuery.textScalerOf(context).scale(1) < _stackScale)
            Text(
              formatRupiah(line.total),
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: _green),
            ),
        ],
      ),
    ),
  );
}

/// Formats the label and value for a preview payment row.
class _SummaryRow extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(1) >= _stackScale
      ? Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              I18nText(
                label,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              I18nText(value),
            ],
          ),
        )
      : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: I18nText(label)),
            const SizedBox(width: 8),
            Flexible(child: I18nText(value, textAlign: TextAlign.end)),
          ],
        );
}

/// Navigates to other local demonstration screens.
class _SuccessActions extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.white,
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: PairedActions(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FilledButton(
                onPressed: () => Navigator.pushNamed<void>(
                  context,
                  AppRoutes.orderDetail,
                  arguments: order,
                ),
                child: const I18nText(
                  'Lihat pesanan',
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.home,
                  (route) => false,
                ).ignore(),
                child: const I18nText('Kembali ke Beranda'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Confirmation extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  String get _times =>
      order.lines.map((line) => line.food.pickupTime).toSet().join(', ');
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
    children: [
      const _SuccessHeader(),
      const SizedBox(height: 12),
      _PickupNotice(time: 'Batas pickup: $_times'),
      const SizedBox(height: 12),
      _PaymentSummary(order: order),
      const SizedBox(height: 12),
      I18nText(
        'Rincian pesanan',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: _ink),
      ),
      const SizedBox(height: 8),
      for (final line in order.lines) ...[
        _ProductCard(line: line),
        const SizedBox(height: 8),
      ],
    ],
  );
}

class _Receipt extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      titleSpacing: 0,
      leadingWidth: kMinInteractiveDimension,
      title: const I18nText('Bukti pembayaran'),
    ),
    body: SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const CircleAvatar(
            radius: 37,
            backgroundColor: Color(0xffddf3e6),
            child: Icon(Icons.check, color: _green, size: 38),
          ),
          const SizedBox(height: 12),
          I18nText(
            'Pembayaran berhasil',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 14),
          Text(
            formatRupiah(order.total),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayLarge
                ?.copyWith(color: _green, fontSize: _receiptAmountSize),
          ),
          const SizedBox(height: 12),
          I18nText(order.food.merchant, textAlign: TextAlign.center),
          const SizedBox(height: 14),
          _ReceiptLines(order: order),
        ],
      ),
    ),
    bottomNavigationBar: _ReceiptAction(order: order),
  );
}

class _ReceiptLines extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        spacing: _receiptSpacing,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ReceiptRow(
            label: context.i18n?.buyerOrderLabel ?? 'Pesanan',
            value: order.id,
          ),
          const _ReceiptRow(label: 'Waktu', value: _paidAt),
          _ReceiptRow(
            label: context.i18n?.reportStatusMethod ?? 'Metode',
            value: order.paymentMethod,
          ),
          for (final line in order.lines) ...[
            const Divider(height: 1, color: PanganKitaColors.borderNeutral),
            _ReceiptRow(
              label: line.food.title.replaceFirst(' (Isi 5 pcs)', ''),
              value:
                  context.i18n?.merchantFinalPackages(line.quantity) ??
                  '${line.quantity} paket',
            ),
            _ReceiptRow(
              label: 'Harga per paket',
              value: formatRupiah(line.unitPrice),
            ),
          ],
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          _ReceiptRow(label: 'Total', value: formatRupiah(order.total)),
        ],
      ),
    ),
  );
}

class _ReceiptAction extends StatelessWidget {
  const new({required this.order});
  final MockOrder order;
  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: FilledButton(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          minimumSize: const Size.fromHeight(48),
        ),
        onPressed: () => Navigator.pushNamed<void>(
          context,
          AppRoutes.orderDetail,
          arguments: order,
        ),
        child: const I18nText('Lihat pesanan'),
      ),
    ),
  );
}

class _ReceiptRow extends StatelessWidget {
  const new({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    spacing: _receiptSpacing,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      I18nText(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: _ink),
      ),
      I18nText(
        value,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
      ),
    ],
  );
}
