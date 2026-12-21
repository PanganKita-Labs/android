import 'package:flutter/widgets.dart';
import 'package:pangankita/shared/models/demo_account.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/market_fixtures.dart';
import 'package:pangankita/shared/models/mock_listing.dart';
import 'package:pangankita/shared/models/mock_order.dart';

/// Owns the offline marketplace for one app instance. All changes are
/// synchronous so observers see either the entire transaction or none of it.
class DemoSession extends ChangeNotifier {
  /// Starts with an independent copy of the local catalog and receipts.
  new() {
    account.addListener(notifyListeners);
  }

  /// Observes changes in a mounted app or returns null in isolated views.
  static DemoSession? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_SessionScope>()?.notifier;

  /// Reads state for an event handler without registering dependencies.
  static DemoSession? read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_SessionScope>()?.notifier;

  /// Observes the session above this app route.
  static DemoSession of(BuildContext context) =>
      maybeOf(context) ?? (throw StateError('Missing app session'));

  /// Shares this session with a navigator and all of its routes.
  Widget wrap(Widget child) => _SessionScope(session: this, child: child);

  /// Current local account.
  final account = DemoAccount();
  final Map<String, MockListing> _inventory = MarketFixtures.inventory();
  final List<MockOrder> _orders = MarketFixtures.initialOrders();
  final _threads = <String, Map<StoreName?, List<ChatEntry>>>{};
  final _opened = <String, Set<StoreName>>{};
  final _contacts = <String, Map<StoreName, DemoFood>>{};

  /// Merchants contacted by the current account.
  Iterable<DemoFood> get contacts =>
      _contacts[account.identity]?.values ?? const [];

  /// Null is reserved for support so a shop named support stays separate.
  List<ChatEntry> messages(StoreName? merchant) => List.unmodifiable(
    _threads[account.identity]?[merchant] ?? const <ChatEntry>[],
  );

  /// Whether the buyer has opened a thread.
  bool opened(StoreName merchant) =>
      _opened[account.identity]?.contains(merchant) ?? false;

  /// Clears unread markers for this account.
  void openThread(DemoFood food) {
    if (_opened.putIfAbsent(account.identity, () => {}).add(food.store)) {
      notifyListeners();
    }
  }

  /// Stores a local message and its scripted reply. No device data is sent.
  void send(List<ChatEntry> entries, {required DemoFood? food}) {
    final channel = food?.store;
    if (food != null) {
      _contacts.putIfAbsent(account.identity, () => {})[food.store] = food;
    }
    _threads
        .putIfAbsent(account.identity, () => {})
        .putIfAbsent(channel, () => [])
        .addAll(entries);
    notifyListeners();
  }

  final _reports = <String, BuyerReport>{};

  /// Reports visible to the active buyer.
  Map<String, BuyerReport> get reports => {
    for (final order in buyerOrders) order.id: ?_reports[order.id],
  };

  /// Only the purchaser can file a report on an order.
  void saveReport(MockOrder receipt, BuyerReport report) {
    if (orderById(receipt.id)?.identity != account.identity) return;
    _reports[receipt.id] = report;
    notifyListeners();
  }

  final _reviews = <StoreName, Map<String, StoreReview>>{};
  static const _defaultStore = 'vincent';
  final Map<String, String> _owners = {
    'croissant': _defaultStore,
    'chocolate': _defaultStore,
  };
  String _owner(DemoFood food) => _owners[food.id] ?? _defaultStore;
  bool _manages(MockOrder order) => account.identity == _owner(order.food);
  bool _visible(MockOrder order) =>
      _manages(order) || account.identity == order.identity;

  static const _idLength = 3;
  static const _firstOrder = 29;
  static const _firstCode = 580000;
  static const _codeLength = 6;
  int _serial = _firstOrder;
  final _areas = <String, String>{};

  /// Current pickup area, shared with discovery.
  String get area => _areas[account.identity] ?? 'Mandala by Pass, Medan';

  /// Keeps a confirmed, nonempty area for this session.
  void setArea(String value) {
    if (value.trim().isEmpty || value == area) return;
    _areas[account.identity] = value;
    notifyListeners();
  }

  /// All receipts including those visible in the store queue.
  List<MockOrder> get orders => List.unmodifiable(_orders.where(_visible));

  /// Only orders placed by the signed-in buyer.
  List<MockOrder> get buyerOrders =>
      _orders.where((o) => o.identity == account.identity).toList();

  /// Queue for the store fixtures and purchases made during this session.
  List<MockOrder> get merchantOrders => _orders
      .where((o) => o.id.startsWith('TRS-') || o.id.startsWith('PK-'))
      .where(_manages)
      .toList();

  /// Most recent purchase by this buyer.
  MockOrder? get latest => buyerOrders.firstOrNull;

  /// The most recent receipt including this product.
  MockOrder? orderFor(DemoFood food) => buyerOrders
      .where((o) => o.lines.any((l) => l.food.id == food.id))
      .firstOrNull;

  /// Lookup by receipt reference.
  MockOrder? orderById(String id) =>
      orders.where((o) => o.id == id).firstOrNull;

  /// Looks up an exact, complete pickup code, including previously used codes.
  MockOrder? byCode(String code) =>
      _orders.where((o) => _manages(o) && o.code == code).firstOrNull;

  /// Reference for the next successful payment.
  String get nextOrderId => 'PK-${_serial.toString().padLeft(_idLength, '0')}';

  /// Current stock for the store dashboard.
  List<MockListing> get listings => [
    for (final item in published)
      if (_owner(item.food) == account.identity) item,
  ];

  /// All published details for navigation, including paused products.
  Iterable<MockListing> get published =>
      _inventory.values.where((item) => _owners.containsKey(item.food.id));

  /// Store dashboard fixtures are in the Tembung neighborhood. Publishing
  /// new offers adds them to discovery in the same app session.
  bool _inArea(DemoFood food) => switch (food.id) {
    'croissant' || 'chocolate' => area == 'Medan Tembung',
    _ => true,
  };

  bool _onSale(MockListing item) => !item.paused && item.available > 0;

  /// Current public catalog in discovery order.
  List<DemoFood> get catalog => [
    for (final item in _inventory.values)
      if (_onSale(item) && _inArea(item.food)) item.food,
  ];

  /// Product information remains accessible when a listing is paused.
  MockListing? listingFor(String foodId) => _inventory[foodId];

  /// New IDs are unrelated to the bundled image names.
  String get nextListingId => 'listing-${_owners.length + 1}';

  /// Preserves historical reservations and blocks updates to other stores.
  bool publish(MockListing listing) {
    final id = listing.food.id;
    final old = _inventory[id];
    if (!listing.complete) return false;
    if (listing.available < 0 || listing.food.priceRupiah <= 0) return false;
    if (_owners[id] != account.identity && id != nextListingId) return false;
    _owners[id] = account.identity;
    _inventory[id] = listing.withStock(
      reserved: old?.reserved ?? 0,
      collected: old?.collected ?? 0,
    );
    notifyListeners();
    return true;
  }

  /// Pausing a listing leaves paid orders intact.
  bool pause(String foodId, {required bool paused}) {
    final item = _inventory[foodId];
    return item != null && publish(item.withStock(paused: paused));
  }

  /// Changes the unreserved balance only.
  bool setStock(String foodId, int available) {
    final item = _inventory[foodId];
    return item != null && publish(item.withStock(available: available));
  }

  /// Replaces the quantity in a product's original package label.
  String stockLabel(DemoFood food) =>
      food.stock.replaceFirst(RegExp(r'\d+'), available(food).toString());

  /// All available products from one store, even outside the selected area.
  Iterable<DemoFood> storeProducts(StoreName merchant) => _inventory.values
      .where((item) => item.food.store == merchant && _onSale(item))
      .map((item) => item.food);

  /// Remaining purchasable stock for this offer version.
  int available(DemoFood food) {
    final item = _inventory[food.id];
    return item == null || item.paused || item.food != food
        ? 0
        : item.available;
  }

  bool _sameStore(DemoFood first, DemoFood other) =>
      first.store == other.store && _owner(first) == _owner(other);

  bool _validLine(MockLine line) =>
      line.quantity > 0 && line.unitPrice >= line.food.priceRupiah;

  bool _canReserve(List<MockLine> lines) {
    if (lines.isEmpty) return false;
    final units = <String, int>{};
    for (final line in lines) {
      final food = line.food;
      if (!_validLine(line)) return false;
      if (!_sameStore(lines.first.food, food)) return false;
      final count = units.update(
        food.id,
        (n) => n + line.quantity,
        ifAbsent: () => line.quantity,
      );
      if (count > available(food)) return false;
    }
    return true;
  }

  /// Reserves a complete merchant basket once. No writes occur on failure.
  MockOrder? checkout(
    List<MockLine> lines, {
    required String expectedId,
    String note = '',
    String paymentMethod = 'QRIS',
  }) {
    if (account.identity.isEmpty) return null;
    if (expectedId != nextOrderId) return null;
    if (!MockPaymentMethod.values.any(
      (method) => method.label == paymentMethod,
    )) {
      return null;
    }
    if (!_canReserve(lines)) return null;
    final order = MockOrder(
      id: nextOrderId,
      code: (_firstCode + _serial).toString().padLeft(_codeLength, '0'),
      lines: lines,
      pickup: _inventory[lines.first.food.id]!.pickup,
      buyer: account.name,
      identity: account.identity,
      note: note.trim(),
      paymentMethod: paymentMethod,
    );
    _serial++;
    _orders.insert(0, order);
    _movePackages(order);
    notifyListeners();
    return order;
  }

  void _movePackages(MockOrder order) {
    for (final line in order.lines) {
      final item = _inventory[line.food.id]!;
      final qty = line.quantity;
      final change = order.status == OrderStage.preparing ? qty : -qty;
      final picked = order.status == OrderStage.collected ? qty : 0;
      _inventory[line.food.id] = item.withStock(
        available: item.available - change - picked,
        reserved: item.reserved + change,
        collected: item.collected + picked,
      );
    }
  }

  bool _transition(MockOrder? order, OrderStage from, OrderStage to) {
    if (order == null || order.status != from) return false;
    final next = order.withStage(to);
    if (to == OrderStage.collected) {
      _orders
        ..removeAt(_orders.indexOf(order))
        ..insert(0, next);
    } else {
      _orders[_orders.indexOf(order)] = next;
    }
    if (to != OrderStage.ready) _movePackages(next);
    notifyListeners();
    return true;
  }

  /// A buyer may cancel their own preparing order once.
  bool cancel(String id) {
    final order = orderById(id);
    return order?.identity == account.identity &&
        _transition(order, OrderStage.preparing, OrderStage.canceled);
  }

  bool _authorized(MockOrder? order) => order != null && _manages(order);

  /// Advances an open preparation to pickup.
  bool ready(String id) {
    final order = orderById(id);
    return _authorized(order) &&
        _transition(order, OrderStage.preparing, OrderStage.ready);
  }

  /// A code can be handed off exactly once and only after preparation.
  bool collect(String code) {
    final order = byCode(code);
    return _authorized(order) &&
        _transition(order, OrderStage.ready, OrderStage.collected);
  }

  /// Whether this receipt has already been reviewed.
  bool reviewed(MockOrder receipt) =>
      _reviews.values.any((entries) => entries.containsKey(receipt.id));

  /// Checks the current order, since the screen may hold an older snapshot.
  MockOrder? _completedPurchase(MockOrder receipt, DemoFood food) {
    final order = buyerOrders.where((o) => o.id == receipt.id).firstOrNull;
    if (order == null || order.status != OrderStage.collected) return null;
    return order.food.id == food.id ? order : null;
  }

  /// Saves one review per completed order for the current buyer.
  void review(MockOrder receipt, DemoFood food, ReviewDraft draft) {
    const maximumStars = 5;
    if (draft.stars < 1 || draft.stars > maximumStars) return;
    final order = _completedPurchase(receipt, food);
    if (order == null || reviewed(order)) return;
    final entries = _reviews.putIfAbsent(order.food.store, () => {});
    entries[order.id] = (
      photo: draft.photo,
      author: draft.anonymous ? 'Anonim' : account.name,
      stars: draft.stars,
      text: draft.text.trim(),
    );
    notifyListeners();
  }

  /// Reviews displayed on the storefront.
  Iterable<StoreReview> reviewsFor(StoreName merchant) =>
      _reviews[merchant]?.values ?? const [];

  @override
  void dispose() {
    account
      ..removeListener(notifyListeners)
      ..dispose();
    super.dispose();
  }
}

class _SessionScope extends InheritedNotifier<DemoSession> {
  const new({required DemoSession session, required super.child})
    : super(notifier: session);
}

/// A conversation stays scoped to the active profile and store.
typedef ChatEntry = ({String message, String time, bool incoming});

/// Order issue and the last response kept for this app session.
typedef BuyerReport = ({
  String id,
  String details,
  String issue,
  bool refund,
  bool photo,
  String? reply,
  bool closed,
});

/// Feedback from the form, before resolving authorship and eligibility.
typedef ReviewDraft = ({int stars, String text, bool anonymous, String? photo});

/// A store review saved for the app lifetime.
typedef StoreReview = ({String author, int stars, String text, String? photo});
