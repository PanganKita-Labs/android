import 'package:pangankita/shared/models/demo_food.dart';

/// Store-supplied display data and package counts for a local offer.
class MockListing {
  /// Captures all information that accompanies a posted offer.
  const new({
    required this.food,
    required this.available,
    required this.contents,
    required this.made,
    required this.pickup,
    required this.limit,
    required this.storage,
    required this.handling,
    required this.ingredients,
    required this.allergens,
    required this.contact,
    this.note = '',
    this.reserved = 0,
    this.collected = 0,
    this.paused = false,
  });

  /// Offer details.
  final DemoFood food;

  /// Free packages.
  final int available;

  /// Paid packages awaiting pickup.
  final int reserved;

  /// Completed handoffs in packages.
  final int collected;

  /// Availability switch.
  final bool paused;

  /// Package contents.
  final String contents;

  /// Preparation time, as supplied by the store.
  final String made;

  /// Pickup interval.
  final String pickup;

  /// Store's consumption limit.
  final String limit;

  /// Storage while awaiting pickup.
  final String storage;

  /// Instructions after pickup.
  final String handling;

  /// Main ingredients.
  final String ingredients;

  /// Declared allergens.
  final String allergens;

  /// Cross-contact statement.
  final String contact;

  /// Additional handling information.
  final String note;

  /// The store must complete all disclosure fields before publication.
  bool get complete => [
    food.title,
    food.merchant,
    contents,
    made,
    pickup,
    limit,
    storage,
    handling,
    ingredients,
    allergens,
    contact,
  ].every((field) => field.trim().isNotEmpty);

  /// Returns updated stock with all store-provided fields unchanged.
  MockListing withStock({
    int? available,
    int? reserved,
    int? collected,
    bool? paused,
  }) => MockListing(
    food: food,
    available: available ?? this.available,
    contents: contents,
    made: made,
    pickup: pickup,
    limit: limit,
    storage: storage,
    handling: handling,
    ingredients: ingredients,
    allergens: allergens,
    contact: contact,
    note: note,
    reserved: reserved ?? this.reserved,
    collected: collected ?? this.collected,
    paused: paused ?? this.paused,
  );
}
