/// An illustrative listing already shown in the merchant Surplus preview.
enum MerchantOfferExample {
  /// Cream-filled croissant sample.
  croissant(15000, 30000, 3, 4, 0);

  new(
    this.priceRupiah,
    this.originalPriceRupiah,
    this.available,
    this.reserved,
    this.collected,
  );

  /// Current example price in whole rupiah.
  final int priceRupiah;

  /// Original example price in whole rupiah.
  final int originalPriceRupiah;

  /// Illustrative quantity available; never an inventory record.
  final int available;

  /// Illustrative quantity reserved; never an order record.
  final int reserved;

  /// Example pickup count, unrelated to real orders.
  final int collected;
}
