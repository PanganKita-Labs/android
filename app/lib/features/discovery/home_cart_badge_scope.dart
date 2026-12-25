import 'package:flutter/widgets.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';

/// Exposes the current cart count to the Home header and rebuilds on changes.
class HomeCartBadgeScope extends InheritedNotifier<DemoCart> {
  /// Observes the app-session [cart] while [child] is visible.
  const new({required DemoCart cart, required super.child, super.key})
    : super(notifier: cart);

  /// Returns zero when Home is rendered without an app-session cart.
  static int countOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<HomeCartBadgeScope>()
          ?.notifier
          ?.itemCount ??
      0;
}
