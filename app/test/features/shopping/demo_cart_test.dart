import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/demo_addon.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

void main() {
  test('all add-ons consume one product balance without reserving stock', () {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    const food = DemoFood.roti;
    expect(cart.add(food, quantity: 2), isTrue);
    expect(cart.add(food, addons: {DemoAddon.chili}), isTrue);
    final first = cart.lines.first.id;
    final last = cart.lines.last.id;
    final subtotal = cart.subtotal;
    var changes = 0;
    cart.addListener(() => changes++);
    expect(cart.add(food, addons: {DemoAddon.cheese}), isFalse);
    expect(cart.add(food), isFalse);
    cart.setQuantity(last, 10);
    expect(cart.itemCount, 3);
    expect(cart.subtotal, subtotal);
    expect(changes, 0);
    cart
      ..setQuantity(first, 1)
      ..setQuantity(last, 2);
    expect(cart.remaining(food), 0);
    expect(cart.lines.last.quantity, 2);
    cart.remove(last);
    expect(cart.remaining(food), 2);
    expect(cart.add(food, quantity: 3), isFalse);
    expect(cart.add(food, quantity: 2), isTrue);
    expect(cart.add(DemoFood.buns), isTrue);
  });

  test('a shortage affects only its store and can be corrected in steps', () {
    final session = DemoSession();
    addTearDown(session.dispose);
    final cart = DemoCart(session: session);
    addTearDown(cart.dispose);
    final food = session.listings.first.food;
    expect(cart.add(food, quantity: 3), isTrue);
    expect(cart.add(DemoFood.roti), isTrue);
    expect(session.setStock(food.id, 1), isTrue);
    expect(cart.selectedInStock, isFalse);
    cart.select(DemoFood.roti.merchant);
    expect(cart.selectedInStock, isTrue);
    cart.select(food.merchant);
    final id = cart.selectedLines.single.id;
    cart.setQuantity(id, 2);
    expect(cart.selectedCount, 2);
    expect(cart.selectedInStock, isFalse);
    cart.setQuantity(id, 3);
    expect(cart.selectedCount, 2);
    cart.setQuantity(id, 1);
    expect(cart.selectedInStock, isTrue);
  });

  test('payment choices end when their merchant leaves the cart', () {
    final cart = DemoCart();
    addTearDown(cart.dispose);
    cart.paymentMethod = MockPaymentMethod.dana;
    expect(cart.paymentMethod, MockPaymentMethod.qris);
    expect(cart.add(DemoFood.buns), isTrue);
    cart.paymentMethod = MockPaymentMethod.dana;
    expect(cart.add(DemoFood.garlicBread), isTrue);
    cart.remove(cart.lines.first.id);
    expect(cart.paymentMethod, MockPaymentMethod.dana);
    cart.remove(cart.lines.single.id);
    expect(cart.add(DemoFood.buns), isTrue);
    expect(cart.paymentMethod, MockPaymentMethod.qris);
    cart
      ..paymentMethod = MockPaymentMethod.ovo
      ..complete();
    expect(cart.add(DemoFood.buns), isTrue);
    expect(cart.paymentMethod, MockPaymentMethod.qris);
    cart
      ..paymentMethod = MockPaymentMethod.bank
      ..clear();
    expect(cart.add(DemoFood.buns), isTrue);
    expect(cart.paymentMethod, MockPaymentMethod.qris);
  });

  test(
    'whole-rupiah totals include options and combine identical selections',
    () {
      final cart = DemoCart();
      addTearDown(cart.dispose);
      final food = DemoFood.examples.first;
      expect(
        cart.add(
          food,
          quantity: 2,
          addons: {DemoAddon.cheese, DemoAddon.chili},
        ),
        isTrue,
      );
      expect(cart.subtotal, 98000);
      expect(
        cart.add(food, addons: {DemoAddon.chili, DemoAddon.cheese}),
        isTrue,
      );
      expect(cart.lines, hasLength(1));
      expect(cart.itemCount, 3);
      expect(cart.subtotal, 147000);
      expect(cart.add(food), isTrue);
      expect(cart.lines, hasLength(2));
      expect(cart.subtotal, 179000);
      cart.setQuantity(cart.lines.first.id, 1);
      expect(cart.subtotal, 81000);
      cart.remove(cart.lines.first.id);
      expect(cart.subtotal, 32000);
      cart.clear();
      expect(cart.lines, isEmpty);
      expect(cart.subtotal, 0);
    },
  );

  test('preview limits reject invalid amounts without mutating the cart', () {
    final session = DemoSession();
    addTearDown(session.dispose);
    final food = session.listings.first.food;
    expect(session.setStock(food.id, 12), isTrue);
    final cart = DemoCart(session: session);
    addTearDown(cart.dispose);

    expect(() => cart.add(food, quantity: 0), throwsRangeError);
    expect(() => cart.add(food, quantity: 11), throwsRangeError);
    expect(cart.add(food, quantity: 10), isTrue);
    expect(cart.add(food), isFalse);
    expect(cart.itemCount, 10);
    expect(() => cart.setQuantity(cart.lines.first.id, -1), throwsRangeError);
    expect(cart.itemCount, 10);
    expect(() => cart.lines.clear(), throwsUnsupportedError);
    expect(
      () => cart.lines.first.addons.add(DemoAddon.garlic),
      throwsUnsupportedError,
    );
  });

  test('configured packages reject a full line without partial additions', () {
    final session = DemoSession();
    addTearDown(session.dispose);
    final food = session.listings.first.food;
    expect(session.setStock(food.id, 12), isTrue);
    final cart = DemoCart(session: session);
    addTearDown(cart.dispose);
    expect(cart.add(food, quantity: 10, addons: {DemoAddon.chili}), isTrue);
    var changes = 0;
    cart.addListener(() => changes++);
    final originalTotal = cart.subtotal;

    expect(
      cart.addConfigured(food, [
        {DemoAddon.cheese},
        {DemoAddon.chili},
      ]),
      isFalse,
    );
    expect(cart.lines, hasLength(1));
    expect(cart.subtotal, originalTotal);
    expect(changes, 0);
  });

  test('listeners fire only for actual cart mutations', () {
    final session = DemoSession();
    addTearDown(session.dispose);
    final food = session.listings.first.food;
    expect(session.setStock(food.id, 12), isTrue);
    final cart = DemoCart(session: session);
    addTearDown(cart.dispose);

    var notifications = 0;
    cart.addListener(() => notifications++);

    expect(cart.add(food), isTrue);
    expect(notifications, 1);

    final id = cart.lines.single.id;
    cart
      ..setQuantity(id, 1)
      ..setQuantity('unknown-line', 2);
    expect(notifications, 1);

    expect(cart.add(food, quantity: 9), isTrue);
    expect(notifications, 2);
    expect(cart.add(food), isFalse);
    cart.remove('unknown-line');
    expect(notifications, 2);

    cart.remove(id);
    expect(notifications, 3);
    cart.clear();
    expect(notifications, 3);

    expect(cart.add(food), isTrue);
    expect(notifications, 4);
    cart.clear();
    expect(notifications, 5);
    cart.clear();
    expect(notifications, 5);
  });

  test('rupiah formatting keeps integer precision and thousands grouping', () {
    expect(formatRupiah(0), 'Rp0');
    expect(formatRupiah(8500), 'Rp8.500');
    expect(formatRupiah(1000000), 'Rp1.000.000');
  });
}
