import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';

const Color _green = PanganKitaColors.brandPrimaryStrong;
const Color _ink = PanganKitaColors.inkDeep;
const Color _orange = PanganKitaColors.referenceOrange;
const _cardRadius = 16.0;
const _photoRadius = 10.0;
const _photoSize = 66.0;
const _merchantRadius = 26.0;

Set<String> _merchantNames(DemoCart cart) =>
    cart.lines.map((line) => line.food.merchant).toSet();

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

const _stackScale = 1.25;

String _pickupTimeLabel(DemoCart cart, AppLocalizations labels) {
  final times = cart.lines
      .map((line) => (merchant: line.food.merchant, time: line.food.pickupTime))
      .toSet();
  if (times.length == 1) {
    return labels.uiDemoPickupDeadlineValue(times.single.time);
  }
  final rows = times.map((entry) => '${entry.merchant} · ${entry.time}');
  return [labels.uiDemoPickupDeadline, ...rows].join('\n');
}

/// A success-layout example without payment or order confirmation.
class PaymentSuccessPage extends StatefulWidget {
  /// Renders a hypothetical success layout for the shared [cart].
  ///
  /// The caller retains cart ownership. This page neither confirms a
  /// payment nor clears the cart or creates a real order.
  const new({required this.cart, super.key});

  /// App-owned preview cart; it is never charged or cleared here.
  final DemoCart cart;

  @override
  State<PaymentSuccessPage> createState() => _PaymentSuccessPageState();
}

class _PaymentSuccessPageState extends State<PaymentSuccessPage> {
  bool _example = false;
  DemoCart get cart => widget.cart;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (context, child) => Scaffold(
      backgroundColor: PanganKitaColors.surfaceWarm,
      appBar: AppBar(
        leading: const BackButton(),
        title: const I18nText('Pembayaran'),
        actions: [
          if (cart.lines.isNotEmpty)
            IconButton(
              tooltip: _example
                  ? _labels(context).payHideReceipt
                  : _labels(context).payReceipt,
              isSelected: _example,
              onPressed: () => setState(() => _example = !_example),
              icon: const Icon(Icons.receipt_long_outlined),
            ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: cart.lines.isEmpty
            ? const Center(
                child: I18nText(
                  'Keranjang kosong. Tidak ada contoh pembayaran.',
                ),
              )
            : _Receipt(cart: cart, example: _example),
      ),
      bottomNavigationBar: cart.lines.isEmpty ? null : const _SuccessActions(),
    ),
  );
}

/// Displays the illustrative success heading and disclaimer.
class _SuccessHeader extends StatelessWidget {
  const new({required this.example});
  final bool example;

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
        'Contoh pembayaran berhasil',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineMedium
            ?.copyWith(color: _ink),
      ),
      const SizedBox(height: 4),
      I18nText(
        example
            ? _labels(context).payReceiptDemo
            : 'Pratinjau tampilan setelah pembayaran.\n'
                  'Belum ada transaksi atau pesanan yang dibuat.',
        textAlign: TextAlign.center,
      ),
    ],
  );
}

/// Shows merchant fixture names from the current cart.
class _PaymentMerchantIdentity extends StatelessWidget {
  const new({required this.cart});

  final DemoCart cart;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      CircleAvatar(
        radius: _merchantRadius,
        backgroundImage: _merchantNames(cart).length == 1
            ? AssetImage(cart.lines.first.food.image)
            : null,
        child: _merchantNames(cart).length == 1
            ? null
            : const Icon(Icons.storefront_outlined),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            I18nText(
              _merchantNames(cart).join(', '),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const I18nText('Merchant contoh'),
          ],
        ),
      ),
    ],
  );
}

/// Displays example order totals without payment confirmation.
class _PaymentSummary extends StatelessWidget {
  const new({required this.cart, required this.example});
  final bool example;

  final DemoCart cart;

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
        children: [
          _PaymentMerchantIdentity(cart: cart),
          const Divider(height: 16),
          _SummaryRow(
            label: 'Total contoh',
            value: formatRupiah(cart.subtotal),
          ),
          const SizedBox(height: 4),
          _SummaryRow(
            label: 'Metode pembayaran',
            value: example ? 'QRIS' : 'Belum tersedia',
          ),
          const SizedBox(height: 4),
          _SummaryRow(
            label: 'Status pembayaran',
            value: example
                ? _labels(context).payReceiptStatus
                : 'Belum tersedia',
          ),
          const SizedBox(height: 4),
          _SummaryRow(
            label: 'Waktu pembayaran',
            value: example ? _labels(context).payReceiptTime : 'Belum tersedia',
          ),
          const SizedBox(height: 4),
          _SummaryRow(
            label: 'ID pesanan',
            value: example ? 'DEMO-001' : 'Belum tersedia',
          ),
        ],
      ),
    ),
  );
}

/// Provides illustrative pickup guidance for the preview.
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
                const I18nText('Jadwal ini bukan konfirmasi pesanan.'),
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

  final DemoCartLine line;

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
  const new();

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.white,
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.orders).ignore(),
              child: const I18nText(
                'Lihat contoh pesanan',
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
  );
}

class _Receipt extends StatelessWidget {
  const new({required this.cart, required this.example});
  final DemoCart cart;
  final bool example;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
    children: [
      _SuccessHeader(example: example),
      const SizedBox(height: 12),
      _PickupNotice(time: _pickupTimeLabel(cart, _labels(context))),
      const SizedBox(height: 12),
      _PaymentSummary(cart: cart, example: example),
      const SizedBox(height: 12),
      I18nText(
        'Rincian pesanan contoh',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: _ink),
      ),
      const SizedBox(height: 8),
      for (final line in cart.lines) ...[
        _ProductCard(line: line),
        const SizedBox(height: 8),
      ],
    ],
  );
}
