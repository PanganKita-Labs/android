import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';

const _discountSpacing = 6.0;
const _offerFont = 11.0;
const _orderTitleSize = 13.5;
const _orderPriceGap = 8.0;
const _orderPhotoSize = 72.0;
const _orderGap = 10.0;
const _lineGap = 4.0;

/// Read-only checkout lines from the current session cart.
class CheckoutOrderDetails extends StatelessWidget {
  /// Shows the current [cart] lines and their whole-rupiah preview totals.
  ///
  /// The caller retains ownership of [cart]. No checkout submission occurs.
  const new({required this.cart, super.key});

  /// App-owned preview state; no inventory or payment authority.
  final DemoCart cart;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _orderGap,
        children: [
          I18nText(
            'Rincian pesanan',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          for (final line in cart.selectedLines) _CheckoutLine(line: line),
        ],
      ),
    ),
  );
}

/// Displays the local product image for a checkout line.
class _CheckoutLinePhoto extends StatelessWidget {
  const new({required this.line});

  final DemoCartLine line;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.all(Radius.circular(10)),
    child: SizedBox.square(
      dimension: _orderPhotoSize,
      child: Image.asset(
        line.food.image,
        fit: BoxFit.cover,
        semanticLabel: line.food.title,
      ),
    ),
  );
}

/// Renders one selected cart configuration and its example price.
class _CheckoutLine extends StatelessWidget {
  const new({required this.line});
  final DemoCartLine line;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _orderGap,
    children: [
      _CheckoutLinePhoto(line: line),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: _lineGap,
          children: [
            DefaultTextStyle.merge(
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontSize: _orderTitleSize),
              child: Wrap(
                spacing: _lineGap,
                children: [
                  I18nText(
                    line.food.id == 'buns'
                        ? line.food.title.replaceFirst(' (Isi 5 pcs)', '')
                        : line.food.title,
                  ),
                  if (line.food.id == 'buns') const I18nText('(Isi 5 pcs)'),
                ],
              ),
            ),
            _OrderConfiguration(line: line),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: _orderPriceGap,
              runSpacing: _lineGap,
              children: [
                I18nText(
                  '${line.quantity} x ${formatRupiah(line.unitPrice)}',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                I18nText(
                  formatRupiah(line.total),
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: PanganKitaColors.brandPrimary),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}

class _OfferBadge extends StatelessWidget {
  const new({required this.label, this.flash = false});
  final String label;
  final bool flash;
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: flash ? const Color(0xffffedd0) : const Color(0xffbf5100),
      borderRadius: const BorderRadius.all(Radius.circular(6)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      child: I18nText(
        label,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: _offerFont,
          color: flash ? const Color(0xff963e00) : Colors.white,
        ),
      ),
    ),
  );
}

class _OrderConfiguration extends StatelessWidget {
  const new({required this.line});
  final DemoCartLine line;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _lineGap,
    children: [
      if (line.food.savedRupiah > 0)
        Wrap(
          spacing: _discountSpacing,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              formatRupiah(line.unitPrice + line.food.savedRupiah),
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            _OfferBadge(label: line.food.saving),
            if (line.food.flash)
              const _OfferBadge(label: 'Flash Sale', flash: true),
          ],
        ),
      if (line.addons.isNotEmpty)
        I18nText(
          line.addons.map((addon) => addon.label).join(', '),
          style: const TextStyle(fontSize: _offerFont, color: Colors.black54),
        ),
    ],
  );
}
