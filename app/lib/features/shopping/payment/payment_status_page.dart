import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Payment layout preview without a transaction, QR code, or order.
class PaymentStatusPage extends StatelessWidget {
  /// Displays a nonfunctional payment status for [cart].
  ///
  /// The page observes the app-owned cart and does not dispose or clear it.
  /// No invoice, payable QR code, transaction, or order is created.
  const new({required this.cart, super.key});

  /// App-owned preview cart.
  final DemoCart cart;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (context, child) => Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const I18nText('Pembayaran'),
        actions: const [_PaymentHelpButton()],
      ),
      body: SafeArea(
        top: false,
        child: cart.lines.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: I18nText(
                    'Keranjang kosong. Belum ada status pembayaran.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              )
            : _PaymentExamples(cart: cart),
      ),
      bottomNavigationBar: cart.lines.isEmpty
          ? null
          : SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: () => Navigator.maybePop(context),
                  child: Text(
                    _labels(context).uiBackToCheckout,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
    ),
  );
}

/// Explains that QR codes, bills, and transactions are unavailable.
class _PaymentHelpButton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: translateDisplayText(context, 'Tentang pratinjau pembayaran'),
    onPressed: () => showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const I18nText('Pembayaran belum tersedia'),
        content: const I18nText(
          'Layar ini hanya contoh. Tidak ada kode QR, tagihan, '
          'transaksi, atau pesanan yang dibuat.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const I18nText('Tutup'),
          ),
        ],
      ),
    ),
    icon: const Icon(Icons.help_outline),
  );
}

class _PaymentExamples extends StatelessWidget {
  const new({required this.cart});
  final DemoCart cart;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: PanganKitaColors.savingsSurface,
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text(
                labels.payDemo,
                style: const TextStyle(
                  color: PanganKitaColors.brandPrimaryStrong,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(labels.payNoBill, style: textTheme.headlineMedium),
        const SizedBox(height: 6),
        Text(labels.paySample),
        const SizedBox(height: 16),
        _PaymentPreviewCard(cart: cart),
        const SizedBox(height: 20),
        Text(labels.payOutcomes, style: textTheme.titleMedium),
        const SizedBox(height: 8),
        const _Outcomes(),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () => Navigator.pushNamedAndRemoveUntil<void>(
            context,
            AppRoutes.home,
            (route) => false,
          ),
          child: Text(labels.uiBackToHome),
        ),
      ],
    );
  }
}

class _PaymentPreviewCard extends StatelessWidget {
  const new({required this.cart});
  final DemoCart cart;
  @override
  Widget build(BuildContext context) {
    final stores = cart.lines.map((line) => line.food.merchant).toSet();
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final store in stores) ...[
              _StoreTitle(store),
              for (final line in cart.lines.where(
                (line) => line.food.merchant == store,
              ))
                Padding(
                  padding: const EdgeInsets.only(left: 34, top: 6),
                  child: Text('${line.quantity} × ${line.food.title}'),
                ),
              const Divider(height: 28),
            ],
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(_labels(context).uiDemoTotal),
                Text(
                  formatRupiah(cart.subtotal),
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: PanganKitaColors.brandPrimary),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(_labels(context).paySampleMethod),
          ],
        ),
      ),
    );
  }
}

class _Outcomes extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    child: Column(
      children: [
        ListTile(
          leading: const Icon(
            Icons.check_circle_outline,
            color: PanganKitaColors.brandPrimary,
          ),
          title: Text(_labels(context).paySuccess),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.pushNamed<void>(
            context,
            AppRoutes.paymentSuccessPreview,
          ),
        ),
        const Divider(height: 1, indent: 16, endIndent: 16),
        ListTile(
          leading: const Icon(
            Icons.error_outline,
            color: PanganKitaColors.brandPrimary,
          ),
          title: Text(_labels(context).payFailed),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.pushNamed<void>(
            context,
            AppRoutes.paymentFailedPreview,
          ),
        ),
      ],
    ),
  );
}

class _StoreTitle extends StatelessWidget {
  const new(this.store);
  final String store;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(Icons.storefront, color: PanganKitaColors.brandPrimary),
      const SizedBox(width: 10),
      Expanded(
        child: Text(store, style: Theme.of(context).textTheme.titleMedium),
      ),
    ],
  );
}
