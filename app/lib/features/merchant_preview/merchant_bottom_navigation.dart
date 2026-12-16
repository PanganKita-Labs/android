import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/shared/demo_notice.dart';

/// Navigation for the available merchant-side preview pages.
class MerchantBottomNavigation extends StatelessWidget {
  /// Marks [selectedIndex] as selected in the merchant preview.
  const new({required this.selectedIndex, super.key});

  /// Zero selects Surplus; one selects Pesanan.
  final int selectedIndex;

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
      DemoNotice.show(context, 'Halaman toko ini belum tersedia.');
    }
  }

  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: selectedIndex,
    onDestinationSelected: (index) => _selectDestination(context, index),
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.inventory_2_outlined),
        selectedIcon: Icon(Icons.inventory_2),
        label: 'Surplus',
      ),
      NavigationDestination(
        icon: Icon(Icons.shopping_bag_outlined),
        selectedIcon: Icon(Icons.shopping_bag),
        label: 'Pesanan',
      ),
      NavigationDestination(
        icon: Icon(Icons.bar_chart_outlined),
        label: 'Hasil',
      ),
      NavigationDestination(
        icon: Icon(Icons.storefront_outlined),
        label: 'Toko',
      ),
    ],
  );
}
