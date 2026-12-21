import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/features/shopping/payment/payment_method_mark.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';

const _stepGap = 12.0;
const _paymentHeadingSize = 29.0;
const _paymentLetterSpacing = -.9;
const _stepFontSize = 15.0;
const _statusGap = 10.0;
const _labelLeft = 44.0;
const _labelTop = 6.0;
const _iconRadius = 18.0;
const _iconSize = 20.0;
const _markWidth = 34.0;
const _markHeight = 24.0;

/// Checks one selected store's payment locally. No QR or charge is created.
class PaymentStatusPage extends StatefulWidget {
  /// Observes [cart] until a local order succeeds or the buyer goes back.
  const new({required this.cart, super.key});

  /// App-owned preview cart.
  final DemoCart cart;

  @override
  State<PaymentStatusPage> createState() => _PaymentStatusPageState();
}

class _PaymentStatusPageState extends State<PaymentStatusPage> {
  DemoCart get cart => widget.cart;
  late final String _expectedId =
      DemoSession.read(context)?.nextOrderId ?? 'MWR-028';
  void _fail(BuildContext context) {
    if (ModalRoute.isCurrentOf(context) != true) return;
    Navigator.pushNamed<void>(context, AppRoutes.paymentFailedPreview).ignore();
  }

  void _confirm(BuildContext context) {
    if (ModalRoute.isCurrentOf(context) != true || cart.selectedLines.isEmpty) {
      return;
    }
    final session = DemoSession.read(context);
    final order = session?.checkout(
      cart.orderLines,
      note: cart.note.trim(),
      paymentMethod: cart.paymentMethod.label,
      expectedId: _expectedId,
    );
    if (order == null) {
      _fail(context);
      return;
    }
    cart.complete();
    Navigator.pushNamedAndRemoveUntil<void>(
      context,
      AppRoutes.paymentSuccessPreview,
      (route) => route.isFirst || route.settings.name == AppRoutes.home,
      arguments: order,
    ).ignore();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (context, child) => Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        titleSpacing: 0,
        leadingWidth: kMinInteractiveDimension,
        title: const I18nText('Pembayaran'),
      ),
      body: SafeArea(
        top: false,
        child: cart.selectedLines.isEmpty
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
            : _PaymentCheck(cart: cart, id: _expectedId),
      ),
      bottomNavigationBar: cart.selectedLines.isEmpty
          ? null
          : SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    shape: const StadiumBorder(),
                    textStyle: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontSize: _stepFontSize),
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: () => _confirm(context),
                  // A long press exercises the recoverable local decline path.
                  onLongPress: () => _fail(context),
                  child: const I18nText('Periksa status'),
                ),
              ),
            ),
    ),
  );
}

class _PaymentCheck extends StatelessWidget {
  const new({required this.cart, required this.id});
  final String id;
  final DemoCart cart;
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const SizedBox(height: 14),
        I18nText(
          'Memeriksa pembayaran',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontSize: _paymentHeadingSize,
            letterSpacing: _paymentLetterSpacing,
            color: PanganKitaColors.inkDeep,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${context.i18n?.buyerOrderLabel ?? 'Pesanan'} $id',
          style: Theme.of(context).textTheme.bodyLarge
              ?.copyWith(color: Colors.black54),
        ),
        const SizedBox(height: 24),
        _PaymentPreviewCard(cart: cart),
        const SizedBox(height: 12),
        const Card(
          margin: EdgeInsets.zero,
          color: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(14),
            child: Column(
              spacing: _statusGap,
              children: [
                _StatusStep(
                  icon: Icons.check,
                  label: 'Rincian pesanan lengkap',
                ),
                _StatusStep(
                  icon: Icons.schedule_outlined,
                  label: 'Pembayaran sedang diperiksa',
                ),
                _StatusStep(
                  icon: Icons.shopping_bag_outlined,
                  label: 'Menunggu konfirmasi toko',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusStep extends StatelessWidget {
  const new({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Row(
    spacing: _stepGap,
    children: [
      CircleAvatar(
        radius: _iconRadius,
        backgroundColor: PanganKitaColors.savingsSurface,
        child: Icon(
          icon,
          size: _iconSize,
          color: PanganKitaColors.brandPrimary,
        ),
      ),
      Expanded(
        child: I18nText(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontSize: _stepFontSize,
            color: PanganKitaColors.inkDeep,
          ),
        ),
      ),
    ],
  );
}

class _PaymentPreviewCard extends StatelessWidget {
  const new({required this.cart});
  final DemoCart cart;
  @override
  Widget build(BuildContext context) {
    final stores = cart.selectedLines.map((line) => line.food.merchant).toSet();
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final store in stores) ...[
              _StoreTitle(store),
              for (final line in cart.selectedLines.where(
                (line) => line.food.merchant == store,
              ))
                Padding(
                  padding: const EdgeInsets.only(
                    left: _labelLeft,
                    top: _labelTop,
                  ),
                  child: Text(
                    '${line.quantity} × '
                    '${translateDisplayText(context, line.food.title)}',
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: PanganKitaColors.textSecondaryCool),
                  ),
                ),
              const Divider(height: 20, color: PanganKitaColors.borderNeutral),
            ],
            _PaymentTotals(cart: cart),
          ],
        ),
      ),
    );
  }
}

class _PaymentTotals extends StatelessWidget {
  const new({required this.cart});

  final DemoCart cart;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const I18nText('Total'),
          Text(
            formatRupiah(cart.selectedTotal),
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: PanganKitaColors.brandPrimary),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Row(
        spacing: _stepGap,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Expanded(child: I18nText('Pembayaran')),
          Flexible(child: PaymentMethodMark(cart.paymentMethod)),
        ],
      ),
    ],
  );
}

class _StoreTitle extends StatelessWidget {
  const new(this.store);
  final String store;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (store == 'Mawar Bakery & Cake')
        Image.asset(
          'assets/prototype/mawar-mark.webp',
          width: _markWidth,
          height: _markHeight,
          fit: BoxFit.contain,
        )
      else
        const Icon(Icons.storefront, color: PanganKitaColors.brandPrimary),
      const SizedBox(width: 10),
      Expanded(
        child: Text(store, style: Theme.of(context).textTheme.titleMedium),
      ),
    ],
  );
}
