/// Named navigation paths for the local Flutter demonstration.
///
/// Product and merchant paths are registered for known fixture IDs.
/// They are not external deep links or server endpoints.
abstract final class AppRoutes {
  /// Initial brand screen.
  static const splash = '/';

  /// Introduction.
  static const welcome = '/welcome';

  /// Demo sign in.
  static const login = '/login';

  /// Choose which role to use for the current account.
  static const chooseRole = '/choose-role';

  /// Continue with a local provider identity.
  static const chooseAccount = '/choose-account';

  /// Registration form after choosing a role.
  static const registerDetails = '/register/details';

  /// Share a product in the local chat or copy its details.
  static String share(String id) => '/products/$id/share';

  /// Registration role selection.
  static const register = '/register';

  /// Demo registration verification.
  static const verify = '/verify';

  /// Demo recovery verification.
  static const recover = '/recover';

  /// Recovery OTP preview.
  static const recoverOtp = '/recover/verify';

  /// Demo password replacement.
  static const password = '/password';

  /// Demo recovery confirmation.
  static const success = '/success';

  /// Path for the known product fixture [id], not a public deep link.
  ///
  /// The caller must use an ID registered by the root application.
  static String product(String id) => '/products/$id';

  /// Read-only food information for a known product example [id].
  static String foodInformation(String id) => '${product(id)}/food-information';

  /// Session-only shopping preview.
  static const cart = '/cart';

  /// Read-only pickup checkout simulation.
  static const checkout = '/checkout';

  /// Local order preview. Pass an [OrdersTab] to select a tab;
  /// missing or invalid route arguments default to active orders.
  static const orders = '/orders';

  /// Example order detail. Expects a DemoFood route argument;
  /// other arguments display an unavailable-example fallback.
  static const orderDetail = '/orders/detail';

  /// Fixed customer report-status demonstration, unrelated to live orders.
  static const orderReportStatusPreview = '/orders/report-status-preview';

  /// Customer report form preview for a DemoFood argument.
  /// No report or requested resolution is submitted.
  static const orderReportPreview = '/orders/report-preview';

  /// Display-only chat list; no messages are exchanged.
  static const chat = '/chat';

  /// Merchant chat preview; accepts a record with a DemoFood and
  /// an optional message. Other arguments show a fallback screen.
  static const merchantChat = '/chat/merchant';

  /// Display-only notification examples; no push service is connected.
  static const notifications = '/notifications';

  /// Status of the local checkout preview; no payment is created.
  static const paymentStatus = '/checkout/status';

  /// Illustrative success layout; no payment is confirmed.
  static const paymentSuccessPreview = '/checkout/success-preview';

  /// Illustrative unsuccessful-payment layout; no attempt is recorded.
  static const paymentFailedPreview = '/checkout/failed-preview';

  /// Pickup preview; expects a record with DemoFood and int quantity.
  /// No pickup is recorded, and invalid arguments show a fallback.
  static const pickup = '/orders/pickup';

  /// Review preview; expects a record with DemoFood and int quantity.
  /// No review is submitted, and invalid arguments show a fallback.
  static const review = '/orders/review';

  /// Local food examples.
  static const home = '/home';

  /// Illustrative merchant surplus dashboard; no inventory is connected.
  static const merchantSurplusPreview = '/merchant/surplus-preview';

  /// Read-only in-session review of the current merchant Editor form.
  static const merchantOfferReviewPreview = '/merchant/offer-review-preview';

  /// Merchant offer details preview. No listing is published or persisted.
  static const merchantOfferEditorPreview = '/merchant/offer-editor-preview';

  /// The schedule and storage step of the local merchant offer preview.
  static const merchantOfferTimingPreview = '/merchant/offer-timing-preview';

  /// A separate mock draft based on one finished offer example.
  static const merchantOfferCopyDraftPreview =
      '/merchant/offer-copy-draft-preview';

  /// Ingredients preview in the existing in-memory merchant offer flow.
  static const merchantOfferIngredientsPreview =
      '/merchant/offer-ingredients-preview';

  /// Illustrative management detail for the Surplus croissant example.
  static const merchantOfferManagementPreview =
      '/merchant/offer-management-preview';

  /// Session-only merchant setup preview. No store account is updated.
  static const merchantStoreSetupPreview = '/merchant/store-setup-preview';

  /// Empty and illustrative weekly merchant results, never measured values.
  static const merchantResultsPreview = '/merchant/results-preview';

  /// Illustrative merchant order queue; no orders or pickup codes exist.
  static const merchantOrdersPreview = '/merchant/orders-preview';

  /// Synthetic pickup verification without access to device or server state.
  static const merchantPickupVerificationPreview =
      '/merchant/pickup-verification-preview';

  /// Display-only profile example; no account data is loaded.
  static const profile = '/profile';

  /// Local edit-form preview; changes are not saved to an account.
  static const editProfile = '/profile/edit';

  /// Local settings preview. Only the UI language preference persists.
  static const settings = '/profile/settings';

  /// Status of the unpublished terms document in this local prototype.
  static const terms = '/profile/settings/terms';

  /// Status of the unpublished privacy document in this local prototype.
  static const privacy = '/profile/settings/privacy';

  /// Local favorites example without persistence.
  static const favorites = '/profile/favorites';

  /// Display-only customer support conversation example.
  static const support = '/profile/support';

  /// Search across local listing examples.
  static const search = '/search';

  /// Selects an illustrative area without device location access.
  static const location = '/location';

  /// Display-only nearby merchant examples; no live location is used.
  static const nearbyStores = '/stores/nearby';

  /// Illustrative map of local merchant examples.
  static const nearbyMap = '/stores/map';

  /// Path to illustrative directions for a registered merchant [id].
  ///
  /// Returns a string; no map route or GPS coordinates are calculated.
  static String directions(String id) => '/stores/$id/directions';

  /// Path to the local merchant detail preview for a fixture [id].
  ///
  /// Returns a string and does not retrieve merchant data.
  static String store(String id) => '/stores/$id';
}

/// Typed argument for [AppRoutes.orders] to choose an orders tab.
///
/// An absent or unrecognized route argument opens the active tab.
enum OrdersTab {
  /// Show active-order examples.
  active,

  /// Show completed-order examples.
  completed,

  /// Show canceled-order examples.
  canceled,
}

/// Distinguishes tab navigation from the ordinary nearby-store drill-down.
enum NearbyOrigin {
  /// The map replaces the previous bottom destination.
  bottomNavigation,

  /// The list sits above the map tab and can return to its selection.
  mapTab,

  /// The home banner opens the store list ranked by mock sales.
  bestSellers,
}
