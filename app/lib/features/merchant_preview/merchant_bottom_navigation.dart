import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_destination_icon.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/i18n/i18n.dart';

/// Navigation for the available merchant-side preview pages.
class MerchantBottomNavigation extends StatelessWidget {
  /// Marks [selectedIndex] as selected in the merchant preview.
  const new({required this.selectedIndex, required this.session, super.key});

  /// Surplus, Pesanan and Hasil use indices zero, one and two.
  final int selectedIndex;

  /// Keeps local sample changes across merchant tabs.
  final MerchantPreviewSession session;

  AppLocalizations _labels(BuildContext context) =>
      context.i18n ?? lookupAppLocalizations(const Locale('id'));

  static const _resultsDestination = 2;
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
    final route = switch (index) {
      0 => AppRoutes.merchantSurplusPreview,
      1 => AppRoutes.merchantOrdersPreview,
      _resultsDestination => AppRoutes.merchantResultsPreview,
      _ => null,
    };
    if (route != null) {
      session.offline = false;
      Navigator.pushReplacementNamed<void, void>(
        context,
        route,
        arguments: session,
      ).ignore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return NavigationBar(
      height: PanganKitaTheme.navigationHeight(context),
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) => _selectDestination(context, index),
      destinations: [
        NavigationDestination(
          icon: const MerchantSurplusIcon(),
          label: labels.merchantSurplusNav,
        ),
        NavigationDestination(
          icon: const Icon(Icons.shopping_bag_outlined),
          label: labels.navOrders,
        ),
        NavigationDestination(
          icon: const MerchantDestinationIcon.chart(),
          label: labels.merchantSurplusResultsNav,
        ),
        NavigationDestination(
          icon: const MerchantDestinationIcon.store(),
          label: labels.uiStores,
        ),
      ],
    );
  }
}
