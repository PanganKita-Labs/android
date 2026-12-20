import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/cart_line_card.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';

const _panelGap = 16.0;
const _cartGap = 12.0;
const _notesLimit = 200;
const _notesMaxLines = 3;

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Session-only cart preview matching the supplied shopping reference.
class CartPage extends StatelessWidget {
  /// Reads and updates the app-session [cart] without taking ownership.
  ///
  /// The cart notifies this page when its contents change. This page does
  /// not dispose, persist, or submit the cart to any backend.
  const new({required this.cart, super.key});

  /// Shared [DemoCart] whose lines and subtotal are observed live.
  /// No backend persistence or merchant inventory is involved.
  final DemoCart cart;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (context, child) => Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const I18nText('Keranjang'),
      ),
      body: SafeArea(
        top: false,
        child: cart.lines.isEmpty
            ? const _EmptyCart()
            : _CartContents(cart: cart),
      ),
      bottomNavigationBar: cart.lines.isEmpty ? null : _CartFooter(cart: cart),
    ),
  );
}

/// Explains the empty cart and provides local browsing navigation.
class _EmptyCart extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: _panelGap,
        children: [
          const Icon(
            Icons.shopping_bag_outlined,
            size: 56,
            color: PanganKitaColors.brandPrimary,
          ),
          I18nText(
            'Keranjangmu masih kosong',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const I18nText(
            'Pilih makanan dari Beranda untuk melihat ringkasan di sini.',
            textAlign: TextAlign.center,
          ),
          OutlinedButton(
            onPressed: () => Navigator.maybePop(context),
            child: const I18nText('Kembali Belanja'),
          ),
        ],
      ),
    ),
  );
}

class _CartContents extends StatelessWidget {
  const new({required this.cart});
  final DemoCart cart;

  @override
  Widget build(BuildContext context) {
    final stores = cart.lines.map((line) => line.food.merchant).toSet();
    final labels = _labels(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            stores.length == 1
                ? labels.basketDemo
                : labels.basketStores(stores.length.toString()),
          ),
          for (final store in stores) ...[
            const SizedBox(height: _panelGap),
            _MerchantCart(cart: cart, merchant: store),
          ],
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => Navigator.maybePop(context),
              child: Text(labels.basketMore),
            ),
          ),
          const _CartNotes(key: ValueKey('personal-note')),
          const Divider(height: 32),
          Row(
            children: [
              Expanded(child: Text(labels.uiServiceFee)),
              Text(formatRupiah(0)),
            ],
          ),
          const SizedBox(height: _panelGap),
          Text(labels.basketStock),
          TextButton(onPressed: cart.clear, child: Text(labels.basketClear)),
        ],
      ),
    );
  }
}

/// Groups the selected products under their actual example store.
class _MerchantCart extends StatelessWidget {
  const new({required this.cart, required this.merchant});
  final DemoCart cart;
  final String merchant;

  @override
  Widget build(BuildContext context) {
    final lines = cart.lines.where((line) => line.food.merchant == merchant);
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(merchant, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(lines.first.food.pickupAddress),
            for (final line in lines) ...[
              const SizedBox(height: _cartGap),
              CartLineCard(line: line, cart: cart),
            ],
          ],
        ),
      ),
    );
  }
}

class _CartNotes extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(labels.basketNotes, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),
        TextField(
          maxLines: _notesMaxLines,
          minLines: 1,
          maxLength: _notesLimit,
          decoration: InputDecoration(
            hintText: labels.basketNoteHint,
            counterText: '',
            contentPadding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: _cartGap),
        Text(
          labels.basketNotePrivacy,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _CartFooter extends StatelessWidget {
  const new({required this.cart});
  final DemoCart cart;
  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.white,
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () =>
                  Navigator.pushNamed<void>(context, AppRoutes.checkout),
              child: Text(
                _labels(context).basketNext,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
