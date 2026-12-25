import 'package:flutter/foundation.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_addon.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/market_fixtures.dart';
import 'package:pangankita/shared/models/mock_order.dart';

/// App-session cart for UI demonstrations; no persistence or stock mutations.
class DemoCart extends ChangeNotifier {
  /// Reads current availability without owning or reserving the inventory.
  new({this._session});

  final DemoSession? _session;

  /// Rebuild quantity controls when either the cart or store stock changes.
  late final Listenable changes = Listenable.merge([this, _session]);

  /// Unallocated units across all configurations. A negative balance means
  /// the merchant reduced stock and the buyer must adjust the cart.
  int remaining(DemoFood food) {
    final available =
        _session?.available(food) ?? MarketFixtures.initialStock(food);
    final used = _lines.values
        .where((line) => line.food.id == food.id)
        .fold<int>(0, (total, line) => total + line.quantity);
    return available - used;
  }

  /// Other merchants' lines never block the selected checkout.
  bool get selectedInStock =>
      selectedLines.every((line) => remaining(line.food) >= 0);

  /// Maximum quantity per configured cart line, not the cart-wide total.
  /// This is a demo UI bound, not a merchant inventory limit.
  static const quantityLimit = 10;
  final _notes = <String, String>{};
  final _paymentMethods = <String, MockPaymentMethod>{};
  String? _selected;

  /// One order is placed per store, preserving all other cart lines.
  String? get merchant =>
      merchants.contains(_selected) ? _selected : merchants.firstOrNull;

  /// Distinct stores in insertion order.
  Set<String> get merchants =>
      _lines.values.map((line) => line.food.merchant).toSet();

  /// Selects a merchant for checkout without dropping the other stores.
  void select(String name) {
    if (name == merchant || !merchants.contains(name)) return;
    _selected = name;
    notifyListeners();
  }

  /// Lines covered by the current payment attempt.
  List<DemoCartLine> get selectedLines {
    final store = merchant;
    return _lines.values
        .where((line) => line.food.merchant == store)
        .toList(growable: false);
  }

  /// Total number of items being checked out.
  int get selectedCount =>
      selectedLines.fold(0, (sum, line) => sum + line.quantity);

  /// Selected merchant's total, including add-ons.
  int get selectedTotal =>
      selectedLines.fold(0, (sum, line) => sum + line.total);

  /// Instructions scoped to the selected merchant.
  String get note => _notes[merchant] ?? '';
  set note(String value) {
    if (merchant case final store?) _notes[store] = value;
  }

  /// Selection for this store's pending checkout, including payment retries.
  MockPaymentMethod get paymentMethod =>
      _paymentMethods[merchant] ?? MockPaymentMethod.qris;

  set paymentMethod(MockPaymentMethod method) {
    final store = merchant;
    if (store == null || method == paymentMethod) return;
    _paymentMethods[store] = method;
    notifyListeners();
  }

  /// Removes only the successfully ordered lines and their instructions.
  void complete() {
    final store = merchant;
    if (store == null) return;
    _lines.removeWhere((_, line) => line.food.merchant == store);
    _forgetEmptyStores();
    notifyListeners();
  }

  /// Independent snapshots for the local order and receipt.
  List<MockLine> get orderLines => [
    for (final line in selectedLines)
      MockLine(
        food: line.food,
        quantity: line.quantity,
        unitPrice: line.unitPrice,
      ),
  ];

  final _lines = <String, DemoCartLine>{};

  /// Unmodifiable snapshot of cart lines, not a writable cart view.
  List<DemoCartLine> get lines => List.unmodifiable(_lines.values);

  /// Number of configured items, including quantities.
  int get itemCount =>
      _lines.values.fold(0, (sum, line) => sum + line.quantity);

  /// Whole-rupiah preview total; the demo service fee is zero.
  int get subtotal => _lines.values.fold(0, (sum, line) => sum + line.total);

  /// Adds [food] or combines it with an identically configured cart line.
  ///
  /// [quantity] defaults to one and must be between 1 and [quantityLimit].
  /// [addons] defaults to an empty set and is stored in [DemoAddon] enum order.
  /// Returns `true` and notifies listeners when a line changes. Returns
  /// `false` without notification if the line or its stock limit is exceeded.
  /// Throws [RangeError] if [quantity] is outside the supported interval.
  bool add(
    DemoFood food, {
    int quantity = 1,
    Set<DemoAddon> addons = const {},
  }) {
    _checkQuantity(quantity);
    if (quantity > remaining(food)) return false;
    final options = List<DemoAddon>.unmodifiable(
      DemoAddon.values.where(addons.contains),
    );
    final candidate = DemoCartLine(
      food: food,
      quantity: quantity,
      addons: options,
    );
    final previous = _lines[candidate.id];
    if (previous != null && previous.food != food) return false;
    final combined = quantity + (previous?.quantity ?? 0);
    if (combined > quantityLimit) return false;
    _lines[candidate.id] = DemoCartLine(
      food: food,
      quantity: combined,
      addons: options,
    );
    notifyListeners();
    return true;
  }

  /// Adds individually configured packages as one local cart change.
  ///
  /// Identical add-on sets combine into a line. If stock or any line limit
  /// would be exceeded, no package is added and listeners are not notified.
  bool addConfigured(DemoFood food, List<Set<DemoAddon>> packages) {
    _checkQuantity(packages.length);
    if (packages.length > remaining(food)) return false;

    final additions = <String, DemoCartLine>{};
    for (final selected in packages) {
      final options = List<DemoAddon>.unmodifiable(
        DemoAddon.values.where(selected.contains),
      );
      final candidate = DemoCartLine(food: food, quantity: 1, addons: options);
      final id = candidate.id;
      final previous = _lines[id];
      if (previous != null && previous.food != food) return false;
      final combined =
          (previous?.quantity ?? 0) + (additions[id]?.quantity ?? 0) + 1;
      if (combined > quantityLimit) return false;
      additions[id] = DemoCartLine(
        food: food,
        quantity: combined,
        addons: options,
      );
    }
    _lines.addAll(additions);
    notifyListeners();
    return true;
  }

  /// Replaces the quantity of the existing line identified by [id].
  ///
  /// An unknown [id], unchanged quantity or excess increase is ignored,
  /// but [quantity] is validated first. A change notifies listeners once.
  /// Throws [RangeError] for quantities outside 1 to [quantityLimit].
  void setQuantity(String id, int quantity) {
    _checkQuantity(quantity);
    final line = _lines[id];
    if (line == null || line.quantity == quantity) return;
    final increase = quantity - line.quantity;
    if (increase > 0 && increase > remaining(line.food)) return;
    _lines[id] = DemoCartLine(
      food: line.food,
      quantity: quantity,
      addons: line.addons,
    );
    notifyListeners();
  }

  /// Removes the cart line identified by [id], if present.
  ///
  /// Notifies listeners only when an existing line is removed.
  void remove(String id) {
    if (_lines.remove(id) == null) return;
    _forgetEmptyStores();
    notifyListeners();
  }

  void _forgetEmptyStores() {
    final stores = merchants;
    _notes.removeWhere((name, _) => !stores.contains(name));
    _paymentMethods.removeWhere((name, _) => !stores.contains(name));
    if (!stores.contains(_selected)) _selected = null;
  }

  /// Clears local cart lines without changing any fixture inventory.
  ///
  /// Notifies listeners only when the cart was nonempty.
  void clear() {
    if (_lines.isEmpty) return;
    _lines.clear();
    _notes.clear();
    _paymentMethods.clear();
    _selected = null;
    notifyListeners();
  }

  /// Throws [RangeError] if [quantity] is outside 1 to [quantityLimit].
  void _checkQuantity(int quantity) {
    if (quantity < 1 || quantity > quantityLimit) {
      throw RangeError.range(quantity, 1, quantityLimit, 'quantity');
    }
  }
}

/// Display snapshot for one configured local-cart line.
///
/// Fields are final, but [addons] may be mutable if constructed directly.
/// [DemoCart.add] supplies an unmodifiable add-on list instead.
class DemoCartLine {
  /// Creates a display line for [food], [quantity], and [addons].
  ///
  /// The constructor retains [addons] without copying or validation.
  /// [DemoCart.add] validates quantity and normalizes the add-on list.
  /// Direct construction neither notifies listeners nor reserves stock.
  const new({required this.food, required this.quantity, required this.addons});

  /// Selected home fixture.
  final DemoFood food;

  /// Preview quantity.
  final int quantity;

  /// Selected add-ons, retained by reference without copying.
  ///
  /// [DemoCart.add] supplies an unmodifiable list in canonical enum order;
  /// a directly constructed line does not guarantee those properties.
  final List<DemoAddon> addons;

  /// Combines the food ID and selected add-ons into a line identity.
  /// [DemoCart.add] normalizes add-on order for canonical IDs.
  String get id => '${food.id}/${addons.map((addon) => addon.name).join(',')}';

  /// Whole-rupiah amount for one configured item.
  int get unitPrice =>
      food.priceRupiah +
      addons.fold(0, (sum, addon) => sum + addon.priceRupiah);

  /// Illustrative line total.
  int get total => unitPrice * quantity;
}
