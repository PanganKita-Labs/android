import 'package:pangankita/shared/format_rupiah.dart';

/// Store key used by the local catalog, favorites and buyer conversations.
extension type const StoreName(String value);

/// Illustrative listing copied from the supplied local prototype.
/// Prices, stock, ratings, and merchants are display examples, not live offers.
class DemoFood {
  /// Creates a display-only food listing without validating inventory.
  ///
  /// [id] identifies a local image asset. [priceRupiah] is used for demo
  /// cart arithmetic; [original], [saving], [rating], [distance], [stock],
  /// and [pickupTime] are display labels, not verified measurements.
  /// [flash] defaults to `false`, [searchTerms] to an empty string, and
  /// [pickupAddress] to a generic example. No network lookup occurs.
  const new({
    required this.id,
    required this.category,
    required this.merchant,
    required this.title,
    required this.rating,
    required this.priceRupiah,
    required this.originalRupiah,
    required this.pickupTime,
    required this.distance,
    required this.stock,
    this.flash = false,
    this.searchTerms = '',
    this.pickupAddress = 'Medan',
    this.imageAsset,
  }) : assert(
         originalRupiah > 0 &&
             originalRupiah >= priceRupiah &&
             priceRupiah >= 0,
         'Invalid sample price',
       );

  /// Asset identifier.
  final String id;

  /// Category label.
  final String category;

  /// Reference merchant name.
  final String merchant;

  /// Shared across products offered by this store.
  StoreName get store => StoreName(merchant);

  /// Illustrative pickup address; not a real location integration.
  final String pickupAddress;

  /// Reference food name.
  final String title;

  /// Reference rating, unverified.
  final String rating;

  /// Reference discount label, not calculated.
  String get saving => 'Hemat $savingPercent%';

  /// Whole percentage rounded to the nearest point for the example prices.
  int get savingPercent =>
      (savedRupiah * _percent + originalRupiah ~/ 2) ~/ originalRupiah;

  static const _percent = 100;

  /// Price difference for the base item, excluding add-ons.
  int get savedRupiah => originalRupiah - priceRupiah;

  /// Original example price, in whole rupiah.
  final int originalRupiah;

  /// Reference formatted price.
  String get price => formatRupiah(priceRupiah);

  /// Whole-rupiah fixture amount for local cart arithmetic.
  final int priceRupiah;

  /// Reference formatted original price.
  String get original => formatRupiah(originalRupiah);

  /// Illustrative pickup clock label; not an authoritative deadline.
  final String pickupTime;

  /// Reference distance or countdown, not a live timer.
  final String distance;

  static const _mawarMetres = 250;
  static const _raihanMetres = 800;
  static const _kesawanMetres = 1200;
  static const _hisanaMetres = 400;
  static const _nearbyMetres = 100;
  static const _bakeryMetres = 350;

  /// Sample walking distance, independent of flash-sale countdown labels.
  int get metres => switch (id) {
    'buns' || 'garlic-bread' => _mawarMetres,
    'roti' => _raihanMetres,
    'soto' => _kesawanMetres,
    'chicken' => _hisanaMetres,
    'croissant' || 'chocolate' => _bakeryMetres,
    _ => _nearbyMetres,
  };

  /// Store status in the sample neighborhood.
  bool get openNow => id != 'roti';

  /// Illustrative stock label.
  final String stock;

  /// Whether this reference item belongs to Flash Sale.
  final bool flash;

  /// Additional local keywords for illustrative search.
  final String searchTerms;

  /// Asset selected by a merchant instead of the default ID-based path.
  final String? imageAsset;

  /// Bundled photo, including for newly published products.
  String get image => imageAsset ?? 'assets/prototype/$id.webp';

  /// Tests a local category filter and a case-insensitive text match.
  ///
  /// The category must exactly match [selectedCategory], unless it is
  /// 'Semua'. [query] is trimmed and matched as a substring against
  /// the example title, merchant, category, and search terms.
  /// An empty [query] matches all items within the chosen category.
  /// Returns `true` only when both category and text filters match.
  /// No remote search or live availability lookup occurs.
  bool matches(String query, String selectedCategory) =>
      (selectedCategory == 'Semua' || category == selectedCategory) &&
      '$title $merchant $category $searchTerms'.toLowerCase().contains(
        query.trim().toLowerCase(),
      );

  /// Additional display-only product on the Mawar store and search previews.
  static const garlicBread = DemoFood(
    id: 'garlic-bread',
    category: 'Roti & Pastry',
    merchant: 'Mawar Bakery & Cake',
    pickupAddress: 'Mandala by Pass, Medan',
    title: 'Best Cheesy Garlic Bread',
    rating: '4.8 (106+ ratings)',
    priceRupiah: 32000,
    originalRupiah: 80000,
    pickupTime: '20.30',
    distance: '250 m',
    stock: 'Sisa 4 paket',
  );

  /// Categories from the reference.
  static const categories = [
    'Semua',
    'Aneka Nasi',
    'Roti & Pastry',
    'Kue & Dessert',
  ];

  /// Mawar product used for its store route and the first promotion.
  static const buns = DemoFood(
    id: 'buns',
    category: 'Kue & Dessert',
    merchant: 'Mawar Bakery & Cake',
    pickupAddress: 'Mandala by Pass, Medan',
    title: 'Mawar Coconut Buns (Isi 5 pcs)',
    searchTerms: 'roti',
    rating: '4.8 (106+ ratings)',
    priceRupiah: 32000,
    originalRupiah: 65000,
    pickupTime: '20.30',
    distance: '30 menit lagi',
    stock: 'Sisa 5 paket',
    flash: true,
  );

  /// Raihan bread shared by discovery and favorites.
  static const roti = DemoFood(
    id: 'roti',
    category: 'Roti & Pastry',
    merchant: 'Raihan Bakery & Cake',
    title: 'Roti Abon Ayam',
    rating: '4.7 (84+ ratings)',
    priceRupiah: 18500,
    originalRupiah: 38000,
    pickupTime: '19.20',
    distance: '800 m',
    stock: 'Tersisa 3 kotak',
  );

  /// Deterministic visual examples from the HTML; no inventory mutations.
  static const List<DemoFood> examples = [
    buns,
    DemoFood(
      id: 'soto',
      category: 'Aneka Nasi',
      merchant: 'Soto Kesawan',
      title: 'Paket Nasi Soto Jeroan Kesawan',
      rating: '4.9 (120+ ratings)',
      priceRupiah: 28500,
      originalRupiah: 58000,
      pickupTime: '21.30',
      distance: '50 menit lagi',
      stock: 'Tersisa 1 porsi',
      flash: true,
    ),
    roti,
    DemoFood(
      id: 'chicken',
      category: 'Aneka Nasi',
      merchant: 'Hisana Fried Chicken',
      title: 'Ayam Paha Atas Tanpa Tulang',
      rating: '5.0 (300+ ratings)',
      priceRupiah: 8500,
      originalRupiah: 38000,
      pickupTime: '21.00',
      distance: '400 m',
      stock: 'Tersisa 4 potong',
    ),
    DemoFood(
      id: 'rendang',
      category: 'Aneka Nasi',
      merchant: 'RM Putra Buana',
      title: 'Paket Ayam Pop + Rendang Sapi',
      rating: '4.2 (34+ ratings)',
      priceRupiah: 26700,
      originalRupiah: 38000,
      pickupTime: '20.50',
      distance: '100 m',
      stock: 'Tersisa 3 porsi',
    ),
  ];
}
