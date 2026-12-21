import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/models/mock_order.dart';

const _logoWidth = 48.0;
const _logoHeight = 24.0;
const _wordmarkSize = 17.0;

/// Visual identifier shared by the checkout, payment sheet and status card.
class PaymentMethodMark extends StatelessWidget {
  /// Uses the existing QRIS asset and text or icons for the other methods.
  const new(this.method, {this.iconOnly = false, super.key});

  /// The selected simulated method.
  final MockPaymentMethod method;

  /// Omits the transfer label when the surrounding option already names it.
  final bool iconOnly;

  @override
  Widget build(BuildContext context) => switch (method) {
    MockPaymentMethod.qris => Image.asset(
      'assets/prototype/qris-logo-black.png',
      width: _logoWidth,
      height: _logoHeight,
      fit: BoxFit.contain,
      semanticLabel: translateDisplayText(context, 'Logo QRIS'),
    ),
    MockPaymentMethod.bank => Wrap(
      spacing: PanganKitaSpacing.xs,
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        const Icon(
          Icons.account_balance_outlined,
          color: PanganKitaColors.brandPrimary,
        ),
        if (!iconOnly) I18nText(method.label, textAlign: TextAlign.end),
      ],
    ),
    MockPaymentMethod.ovo || MockPaymentMethod.dana => I18nText(
      method.label,
      style: TextStyle(
        fontFamily: PanganKitaTheme.emphasisFontFamily,
        fontSize: _wordmarkSize,
        fontWeight: FontWeight.w700,
        color: method == MockPaymentMethod.ovo
            ? const Color(0xff512982)
            : const Color(0xff0779cf),
      ),
    ),
  };
}
