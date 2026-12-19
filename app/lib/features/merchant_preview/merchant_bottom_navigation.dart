import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_destination_icon.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';

/// Navigation for the available merchant-side preview pages.
class MerchantBottomNavigation extends StatelessWidget {
  /// Marks [selectedIndex] as selected in the merchant preview.
  const new({required this.selectedIndex, required this.session, super.key});

  /// Zero selects Surplus; one selects Pesanan.
  final int selectedIndex;

  /// Keeps local sample changes across merchant tabs.
  final MerchantPreviewSession session;

  static const _labelSize = 14.0;
  static const _ink = Color(0xFF4F5C6C);
  static const _ordersGreen = Color(0xFF0C5933);
  static const _surplusGreen = Color(0xFF0A8040);
  static const _surplusHeight = 72.0;
  static const _ordersHeight = 66.0;

  IconThemeData _icon(Set<WidgetState> states) => IconThemeData(
    color: states.contains(WidgetState.selected) ? _ordersGreen : _ink,
  );

  TextStyle _label(Set<WidgetState> states) {
    final active = states.contains(WidgetState.selected);
    final green = selectedIndex == 0 ? _surplusGreen : _ordersGreen;
    return TextStyle(
      fontFamily: PanganKitaTheme.emphasisFontFamily,
      color: active ? green : _ink,
      fontWeight: active ? FontWeight.w700 : FontWeight.w600,
      fontSize: _labelSize,
    );
  }

  AppLocalizations _labels(BuildContext context) =>
      context.i18n ?? lookupAppLocalizations(const Locale('id'));

  static const _storeDestination = 3;

  void _selectDestination(BuildContext context, int index) {
    if (index == selectedIndex) return;
    if (index == _storeDestination) {
      Navigator.pushNamed<void>(
        context,
        AppRoutes.merchantStoreSetupPreview,
        arguments: session,
      ).ignore();
      return;
    }
    if (index == 0 || index == 1) {
      Navigator.pushReplacementNamed(
        context,
        index == 0
            ? AppRoutes.merchantSurplusPreview
            : AppRoutes.merchantOrdersPreview,
        arguments: session,
      ).ignore();
    } else {
      DemoNotice.show(context, _labels(context).merchantSurplusUnavailableNav);
    }
  }

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final orders = selectedIndex == 1;
    return DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: PanganKitaColors.borderNeutral)),
      ),
      child: NavigationBarTheme(
        data: NavigationBarTheme.of(context)
            .copyWith(iconTheme: WidgetStateProperty.resolveWith(_icon)),
        child: NavigationBar(
          height: orders ? _ordersHeight : _surplusHeight,
          labelPadding: EdgeInsets.zero,
          labelTextStyle: WidgetStateProperty.resolveWith(_label),
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) => _selectDestination(context, index),
          destinations: [
            NavigationDestination(
              icon: const MerchantSurplusIcon(selected: false),
              selectedIcon: const MerchantSurplusIcon(selected: true),
              label: labels.merchantSurplusNav,
            ),
            NavigationDestination(
              icon: MerchantDestinationIcon.bag(filled: orders),
              label: labels.navOrders,
            ),
            NavigationDestination(
              icon: MerchantDestinationIcon.chart(filled: orders),
              label: labels.merchantSurplusResultsNav,
            ),
            NavigationDestination(
              icon: MerchantDestinationIcon.store(filled: orders),
              label: labels.uiStores,
            ),
          ],
        ),
      ),
    );
  }
}
