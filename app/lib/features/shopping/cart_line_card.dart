import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';

const _lineGap = 12.0;
const _quantityGap = 8.0;
const _cartPhotoSize = 64.0;
const _cartTextGap = 6.0;

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// One configured product with local quantity and removal controls.
class CartLineCard extends StatelessWidget {
  /// Displays [line] and changes its quantity through [cart].
  ///
  /// The caller owns [cart]. This widget never disposes it or reserves stock.
  const new({required this.line, required this.cart, super.key});

  /// Display snapshot of a cart line, identified by [DemoCartLine.id].
  ///
  /// The cart replaces lines on mutation; callers must supply a fresh line
  /// when rebuilding. Directly constructed lines may hold mutable add-ons.
  final DemoCartLine line;

  /// Local cart state owner.
  final DemoCart cart;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _CartProduct(line: line),
      const SizedBox(height: 6),
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _CartQuantityControls(line: line, cart: cart),
          TextButton(
            onPressed: () => cart.remove(line.id),
            child: Text(
              _labels(context).basketRemove,
              semanticsLabel: _labels(context).uiRemoveValue(line.food.title),
            ),
          ),
        ],
      ),
      const Divider(height: 16),
      Row(
        children: [
          const Icon(
            Icons.schedule,
            size: 18,
            color: PanganKitaColors.brandPrimary,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              _labels(context).basketTime(line.food.pickupTime),
              style: const TextStyle(color: PanganKitaColors.brandPrimary),
            ),
          ),
        ],
      ),
      const SizedBox(height: 6),
    ],
  );
}

/// Changes a fixture cart line's quantity within its demo limit.
///
/// Controls use [DemoCart.setQuantity] rather than modifying inventory.
class _CartQuantityControls extends StatelessWidget {
  const new({required this.line, required this.cart});

  final DemoCartLine line;
  final DemoCart cart;

  @override
  Widget build(BuildContext context) => Wrap(
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: _quantityGap,
    children: [
      IconButton.filledTonal(
        style: _cartQuantityStyle,
        tooltip: translateDisplayText(context, 'Kurangi ${line.food.title}'),
        onPressed: line.quantity > 1
            ? () => cart.setQuantity(line.id, line.quantity - 1)
            : null,
        icon: const Icon(Icons.remove),
      ),
      I18nText(
        '${line.quantity}',
        semanticsLabel: 'Jumlah ${line.food.title}: ${line.quantity}',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      IconButton.filledTonal(
        style: _cartQuantityStyle,
        tooltip: translateDisplayText(context, 'Tambah ${line.food.title}'),
        onPressed: line.quantity < DemoCart.quantityLimit
            ? () => cart.setQuantity(line.id, line.quantity + 1)
            : null,
        icon: const Icon(Icons.add),
      ),
    ],
  );
}

final ButtonStyle _cartQuantityStyle = IconButton.styleFrom(
  backgroundColor: PanganKitaColors.savingsSurface,
  foregroundColor: PanganKitaColors.brandPrimaryStrong,
  disabledBackgroundColor: PanganKitaColors.borderNeutral,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(12)),
  ),
  disabledForegroundColor: Colors.grey,
);

class _CartProduct extends StatelessWidget {
  const new({required this.line});
  final DemoCartLine line;
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _lineGap,
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: SizedBox.square(
          dimension: _cartPhotoSize,
          child: Image.asset(
            line.food.image,
            fit: BoxFit.cover,
            semanticLabel: line.food.title,
          ),
        ),
      ),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: _cartTextGap,
          children: [
            I18nText(
              line.food.title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            if (line.addons.isNotEmpty)
              I18nText(
                line.addons.map((addon) => addon.label).join(', '),
                style: const TextStyle(fontSize: 11, color: Colors.black54),
              ),
            Text('${line.quantity} × ${formatRupiah(line.unitPrice)}'),
          ],
        ),
      ),
    ],
  );
}
