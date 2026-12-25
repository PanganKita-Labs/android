import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';

const _lineGap = 12.0;
const _quantityGap = 8.0;
const _cartPhotoSize = 82.0;
const _cartTextGap = 6.0;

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

  static const _stockWarning = I18nText(
    'Jumlah melebihi stok yang tersedia.',
    style: TextStyle(color: PanganKitaColors.danger),
  );
  static const _deleteIcon = Icon(
    Icons.delete_outline,
    color: PanganKitaColors.danger,
  );

  /// Local cart state owner.
  final DemoCart cart;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _lineGap,
      children: [
        _OrderPhoto(line: line),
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
              I18nText(
                formatRupiah(line.unitPrice),
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: PanganKitaColors.brandPrimary),
              ),
              if (line.food.savedRupiah > 0)
                Text(
                  formatRupiah(line.unitPrice + line.food.savedRupiah),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              _CartQuantityControls(line: line, cart: cart),
              if (cart.remaining(line.food) < 0) _stockWarning,
            ],
          ),
        ),
        IconButton(
          tooltip: translateDisplayText(context, 'Hapus ${line.food.title}'),
          onPressed: () => cart.remove(line.id),
          icon: _deleteIcon,
        ),
      ],
    ),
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
        onPressed:
            line.quantity < DemoCart.quantityLimit &&
                cart.remaining(line.food) > 0
            ? () => cart.setQuantity(line.id, line.quantity + 1)
            : null,
        icon: const Icon(Icons.add),
      ),
    ],
  );
}

final ButtonStyle _cartQuantityStyle = IconButton.styleFrom(
  backgroundColor: PanganKitaColors.borderNeutral,
  foregroundColor: PanganKitaColors.textPrimary,
  disabledForegroundColor: Colors.grey,
);

class _OrderPhoto extends StatelessWidget {
  const new({required this.line});
  final DemoCartLine line;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.all(Radius.circular(12)),
    child: SizedBox.square(
      dimension: _cartPhotoSize,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            line.food.image,
            fit: BoxFit.cover,
            semanticLabel: line.food.title,
          ),
          if (line.food.savedRupiah > 0)
            Padding(
              padding: const EdgeInsets.all(PanganKitaSpacing.xs),
              child: Align(
                alignment: Alignment.topLeft,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      color: Color(0xffbf5100),
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 5,
                      ),
                      child: I18nText(
                        line.food.saving,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
