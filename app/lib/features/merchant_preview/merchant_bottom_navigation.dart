import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/features/merchant_preview/merchant_surplus_icon.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';

/// Navigation for the available merchant-side preview pages.
class MerchantBottomNavigation extends StatelessWidget {
  /// Marks [selectedIndex] as selected in the merchant preview.
  const new({required this.selectedIndex, super.key});

  /// Zero selects Surplus; one selects Pesanan.
  final int selectedIndex;

  AppLocalizations _labels(BuildContext context) =>
      context.i18n ?? lookupAppLocalizations(const Locale('id'));

  void _selectDestination(BuildContext context, int index) {
    if (index == selectedIndex) return;
    if (index == 0 || index == 1) {
      Navigator.pushReplacementNamed(
        context,
        index == 0
            ? AppRoutes.merchantSurplusPreview
            : AppRoutes.merchantOrdersPreview,
      ).ignore();
    } else {
      DemoNotice.show(context, _labels(context).merchantSurplusUnavailableNav);
    }
  }

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: (index) => _selectDestination(context, index),
      destinations: [
        NavigationDestination(
          icon: const MerchantSurplusIcon(selected: false),
          selectedIcon: const MerchantSurplusIcon(selected: true),
          label: labels.merchantSurplusNav,
        ),
        NavigationDestination(
          icon: const Icon(Icons.shopping_bag_outlined),
          selectedIcon: const Icon(Icons.shopping_bag),
          label: labels.navOrders,
        ),
        NavigationDestination(
          icon: const Icon(Icons.bar_chart_outlined),
          label: labels.merchantSurplusResultsNav,
        ),
        NavigationDestination(
          icon: const Icon(Icons.storefront_outlined),
          label: labels.uiStores,
        ),
      ],
    );
  }
}
