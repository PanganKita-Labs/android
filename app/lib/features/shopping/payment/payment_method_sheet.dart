import 'package:flutter/material.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/features/shopping/payment/payment_method_mark.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/mock_order.dart';

/// Applies only a confirmed choice to the same pending merchant checkout.
/// Back, swipe and outside taps leave the current method unchanged.
Future<void> showPaymentMethodSheet(BuildContext context, DemoCart cart) async {
  final store = cart.merchant;
  if (store == null) return;
  final result = await showModalBottomSheet<MockPaymentMethod>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (context) => PaymentMethodSheet(initial: cart.paymentMethod),
  );
  if (!context.mounted || result == null) return;
  if (cart.merchant != store) return;
  cart.paymentMethod = result;
}

/// A temporary payment choice with no credentials or real transaction.
class PaymentMethodSheet extends StatefulWidget {
  /// Starts from the merchant's current checkout selection.
  const new({this.initial = MockPaymentMethod.qris, super.key});

  /// Confirmed selection before the sheet was opened.
  final MockPaymentMethod initial;

  @override
  State<PaymentMethodSheet> createState() => _PaymentMethodSheetState();
}

class _PaymentMethodSheetState extends State<PaymentMethodSheet> {
  MockPaymentMethod? _pending;
  MockPaymentMethod get _selected => _pending ?? widget.initial;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: SingleChildScrollView(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          I18nText(
            'Pilih metode pembayaran',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const I18nText('Pilih metode untuk pesanan ini.'),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: RadioGroup<MockPaymentMethod>(
              groupValue: _selected,
              onChanged: (method) => setState(() => _pending = method),
              child: Column(
                children: [
                  for (final method in MockPaymentMethod.values)
                    _MethodOption(method),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.pop(context, _selected),
            child: const I18nText('Gunakan metode ini'),
          ),
        ],
      ),
    ),
  );
}

class _MethodOption extends StatelessWidget {
  const new(this.method);

  final MockPaymentMethod method;

  @override
  Widget build(BuildContext context) => RadioListTile<MockPaymentMethod>(
    value: method,
    title: I18nText(method.label),
    subtitle: method == MockPaymentMethod.qris
        ? const I18nText('Pembayaran QR')
        : null,
    secondary: ExcludeSemantics(
      child: PaymentMethodMark(method, iconOnly: true),
    ),
  );
}
