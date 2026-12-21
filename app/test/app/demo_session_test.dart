import 'package:flutter_test/flutter_test.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';

void main() {
  const buns = DemoFood.buns;
  const bread = DemoFood.garlicBread;
  const box = MockLine(food: buns, quantity: 2, unitPrice: 32000);
  late DemoSession session;
  setUp(() => session = DemoSession());
  tearDown(() => session.dispose());

  test('unsupported methods leave the order and inventory unchanged', () {
    final id = session.nextOrderId;
    final before = session.orders;
    final available = session.available(buns);
    for (final method in ['', 'cash', 'Bayar di toko', 'ovo']) {
      expect(
        session.checkout([box], expectedId: id, paymentMethod: method),
        isNull,
      );
      expect(session.orders, before);
      expect(session.available(buns), available);
      expect(session.nextOrderId, id);
    }
  });

  for (final method in MockPaymentMethod.values) {
    test('local checkout preserves ${method.label} when canceled', () {
      final id = session.nextOrderId;
      final order = session.checkout(
        [box],
        expectedId: id,
        paymentMethod: method.label,
      );
      expect(order?.paymentMethod, method.label);
      expect(session.cancel(id), isTrue);
      expect(session.orderById(id)?.paymentMethod, method.label);
    });
  }

  test('grouped add-ons and mixed merchants cannot partially reserve', () {
    final start = session.nextOrderId;
    final before = session.orders;
    const extra = MockLine(food: buns, quantity: 4, unitPrice: 42000);
    const other = MockLine(food: DemoFood.roti, quantity: 1, unitPrice: 18500);
    const badPrice = MockLine(food: buns, quantity: 1, unitPrice: 0);
    const empty = MockLine(food: buns, quantity: 0, unitPrice: 32000);
    for (final lines in const <List<MockLine>>[
      [],
      [box, extra],
      [box, other],
      [box, badPrice],
      [empty],
    ]) {
      expect(session.checkout(lines, expectedId: session.nextOrderId), isNull);
      expect(session.orders, before);
      expect(session.available(buns), 5);
      expect(session.nextOrderId, start);
    }
  });

  test(
    'receipt freezes prices and stock returns only once on cancellation',
    () {
      const garlic = MockLine(food: bread, quantity: 1, unitPrice: 32000);
      final lines = [box, garlic];
      final id = session.nextOrderId;
      final order = session.checkout(lines, expectedId: id)!;
      expect(session.checkout(lines, expectedId: id), isNull);
      lines.clear();
      expect(order.total, 96000);
      expect(order.quantity, 3);
      expect(session.available(buns), 3);
      expect(session.available(bread), 3);
      expect(session.collect(order.code), isFalse);
      expect(session.cancel(id), isTrue);
      expect(session.ready(id), isFalse);
      expect(session.cancel(id), isFalse);
      expect(session.collect(order.code), isFalse);
      expect(session.available(buns), 5);
      expect(session.available(bread), 4);
    },
  );

  test('buyer and merchant see the same handoff with a single use code', () {
    final order = session.checkout([box], expectedId: session.nextOrderId)!;
    session.account.switchRole();
    expect(session.merchantOrders.first.id, order.id);
    expect(session.ready(order.id), isTrue);
    expect(session.ready(order.id), isFalse);
    expect(session.cancel(order.id), isFalse);
    expect(session.collect(''), isFalse);
    expect(session.collect('${order.code}0'), isFalse);
    expect(session.collect(order.code), isTrue);
    expect(session.collect(order.code), isFalse);
    session.account.switchRole();
    expect(session.latest?.status, OrderStage.collected);
    expect(session.available(buns), 3);
    final stock = session.listingFor('buns')!;
    expect(stock.reserved, 2);
    expect(stock.collected, 2);
    session
      ..review(order, buns, (
        stars: 5,
        text: 'Cepat',
        anonymous: true,
        photo: null,
      ))
      ..review(order, buns, (
        stars: 1,
        text: 'Override',
        anonymous: false,
        photo: null,
      ));
    final saved = session.reviewsFor(buns.store).single;
    expect(saved.author, 'Anonim');
    expect(saved.stars, 5);
    expect(saved.text, 'Cepat');
  });

  test('reviews require a collected purchase by the current buyer', () {
    final order = session.checkout([box], expectedId: session.nextOrderId)!;
    const draft = (stars: 4, text: 'Enak', anonymous: false, photo: null);
    session.review(order.withStage(OrderStage.collected), buns, draft);
    expect(session.reviewed(order), isFalse);
    expect(session.ready(order.id), isTrue);
    expect(session.collect(order.code), isTrue);
    session
      ..review(order, bread, draft)
      ..review(order, buns, (
        stars: 6,
        text: '',
        anonymous: false,
        photo: null,
      ));
    expect(session.reviewed(order), isFalse);
    session.account.open('mawar@example.com');
    session.review(order, buns, draft);
    expect(session.reviewed(order), isFalse);
  });

  test(
    'drafts, chats, balances and order controls are scoped to each account',
    () {
      session
        ..setArea('Medan Tembung')
        ..send([
          (message: 'Private', time: '19.44', incoming: false),
        ], food: null);
      expect(session.messages(const StoreName('support')), isEmpty);
      final placed = session.checkout([box], expectedId: session.nextOrderId)!;
      session.account.open('mawar@example.com');
      expect(session.messages(null), isEmpty);
      expect(session.area, 'Mandala by Pass, Medan');
      expect(session.listings, isEmpty);
      expect(session.byCode('482631'), isNull);
      expect(session.collect('482631'), isFalse);
      expect(session.orderById('MWR-028'), isNull);
      expect(session.ready('TRS-1042'), isFalse);
      expect(session.setStock('croissant', 9), isFalse);
      expect(session.orderById(placed.id), isNull);
      expect(session.cancel(placed.id), isFalse);
      expect(session.ready(placed.id), isFalse);
      expect(
        session.merchantOrders.map((o) => o.id),
        isNot(contains(placed.id)),
      );
      session.account.open('vincent@example.com');
      expect(session.area, 'Medan Tembung');
      expect(session.messages(null).single.message, 'Private');
      expect(session.cancel(placed.id), isTrue);
      session.account.signOut();
      expect(session.checkout([box], expectedId: session.nextOrderId), isNull);
    },
  );

  test('pausing blocks new purchases and protects paid stock', () {
    final food = session.listingFor('croissant')!.food;
    final unit = MockLine(food: food, quantity: 1, unitPrice: food.priceRupiah);
    final order = session.checkout([unit], expectedId: session.nextOrderId)!;
    expect(session.pause(food.id, paused: true), isTrue);
    expect(session.checkout([unit], expectedId: session.nextOrderId), isNull);
    expect(session.setStock(food.id, -1), isFalse);
    expect(session.cancel(order.id), isTrue);
    expect(session.available(food), 0);
    expect(session.pause(food.id, paused: false), isTrue);
    expect(session.available(food), 3);
    expect(session.setStock('buns', 22), isFalse);
  });
}
