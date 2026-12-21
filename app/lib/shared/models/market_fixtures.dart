import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_listing.dart';
import 'package:pangankita/shared/models/mock_order.dart';

/// Local starting balances and matching receipts. Never loaded from a device.
abstract final class MarketFixtures {
  static const _croissant = DemoFood(
    id: 'croissant',
    category: 'Roti & Pastry',
    merchant: 'Toko Roti Sore',
    title: 'Croissant isi krim',
    rating: '4.8',
    pickupAddress: 'Medan Tembung',
    priceRupiah: 15000,
    originalRupiah: 30000,
    pickupTime: '20.00',
    distance: '350 m',
    stock: 'Sisa 3 paket',
    imageAsset: 'assets/prototype/store-croissants.webp',
  );
  static const _chocolate = DemoFood(
    id: 'chocolate',
    category: 'Roti & Pastry',
    merchant: 'Toko Roti Sore',
    title: 'Roti isi cokelat',
    rating: '4.8',
    pickupAddress: 'Medan Tembung',
    priceRupiah: 10000,
    originalRupiah: 20000,
    pickupTime: '20.00',
    distance: '350 m',
    stock: 'Sisa 5 paket',
    imageAsset: 'assets/prototype/roti.webp',
  );

  /// Starting inventory after existing reservations.
  static Map<String, MockListing> inventory() => {
    for (final food in [DemoFood.garlicBread, ...DemoFood.examples])
      food.id: details(food),
    _croissant.id: _bakery(_croissant),
    _chocolate.id: _bakery(_chocolate),
  };

  static const _croissantStock = 3;
  static const _chocolateStock = 5;
  static const _croissantReserved = 4;

  static MockListing _bakery(DemoFood food) {
    final cream = food == _croissant;
    return MockListing(
      food: food,
      available: cream ? _croissantStock : _chocolateStock,
      reserved: cream ? _croissantReserved : 2,
      contents: food.title,
      made: '14 Des · 14.00 WIB',
      pickup: '18.00–20.00 WIB',
      limit: '14 Des · 21.00 WIB',
      storage: 'Didinginkan (0–4°C)',
      handling: 'Bawa dengan tas berpendingin, segera simpan di kulkas.',
      ingredients: cream
          ? 'Tepung terigu, susu, telur, mentega, gula, ragi, krim susu.'
          : 'Tepung terigu, susu, telur, mentega, gula, cokelat.',
      allergens: 'Gandum, susu, telur',
      contact: 'Kontak silang mungkin terjadi.',
      note: cream ? 'Isian krim susu perlu tetap dingin.' : '',
    );
  }

  static int _reserved(DemoFood food) => switch (food.id) {
    'buns' => 2,
    'soto' => 1,
    _ => 0,
  };

  /// Starting quantity for isolated previews without a running session.
  static int initialStock(DemoFood food) =>
      int.tryParse(RegExp(r'\d+').firstMatch(food.stock)?.group(0) ?? '') ?? 1;

  /// Store declarations for the bundled catalog.
  static MockListing details(DemoFood food) {
    final (:ingredients, :allergens) = switch (food.id) {
      'buns' => (
        ingredients: 'Tepung terigu, kelapa, susu, telur, gula.',
        allergens: 'Gandum, susu, telur',
      ),
      'garlic-bread' => (
        ingredients: 'Tepung terigu, bawang putih, keju, mentega.',
        allergens: 'Gandum, susu',
      ),
      'roti' => (
        ingredients: 'Tepung terigu, telur, abon ayam, susu.',
        allergens: 'Gandum, susu, telur',
      ),
      'soto' => (
        ingredients: 'Nasi, jeroan, kuah soto, kecap.',
        allergens: 'Kedelai',
      ),
      'chicken' => (
        ingredients: 'Ayam, tepung terigu, telur.',
        allergens: 'Gandum, telur',
      ),
      _ => (
        ingredients: 'Nasi, ayam, daging sapi, santan, kecap.',
        allergens: 'Kedelai',
      ),
    };
    return MockListing(
      food: food,
      available: initialStock(food),
      reserved: _reserved(food),
      contents: food.title,
      made: '14 Des · 17.00 WIB',
      pickup: '19.00–${food.pickupTime} WIB',
      limit: '14 Des · 22.00 WIB',
      storage: 'Dalam kemasan tertutup',
      handling: 'Ikuti petunjuk pada kemasan toko.',
      ingredients: ingredients,
      allergens: allergens,
      contact: 'Kontak silang mungkin terjadi.',
    );
  }

  /// Receipts illustrating different stages of a pickup.
  static List<MockOrder> initialOrders() => [
    MockOrder(
      id: 'MWR-028',
      code: '482631',
      lines: const [
        MockLine(food: DemoFood.buns, quantity: 2, unitPrice: 32000),
      ],
      buyer: 'Vincent',
      identity: 'vincent',
      pickup: '19.00–20.30 WIB',
      status: OrderStage.ready,
      note: 'Pisahkan kemasannya, ya.',
    ),
    _receipt('SK-027', DemoFood.examples[1], OrderStage.preparing),
    _receipt('RB-026', DemoFood.roti, OrderStage.collected),
    _receipt('HF-025', DemoFood.examples[3], OrderStage.canceled),
    MockOrder(
      id: 'TRS-1042',
      code: '481042',
      lines: const [MockLine(food: _croissant, quantity: 2, unitPrice: 15000)],
      buyer: 'Nadia',
      pickup: '18.00–19.00 WIB',
      identity: 'nadia',
      note: 'Serahkan tetap dingin.',
    ),
    MockOrder(
      id: 'TRS-1043',
      code: '481043',
      lines: const [MockLine(food: _chocolate, quantity: 1, unitPrice: 10000)],
      buyer: 'Rina',
      pickup: '18.00–20.00 WIB',
      identity: 'rina',
      paymentMethod: 'Bayar di toko',
    ),
  ];

  static MockOrder _receipt(String id, DemoFood food, OrderStage status) =>
      MockOrder(
        id: id,
        code: '480${id.split('-').last}',
        lines: [MockLine(food: food, quantity: 1, unitPrice: food.priceRupiah)],
        buyer: 'Vincent',
        identity: 'vincent',
        pickup: '19.00–${food.pickupTime} WIB',
        status: status,
      );
}
