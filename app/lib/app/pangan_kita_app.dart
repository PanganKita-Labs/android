import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/food_information_page.dart';
import 'package:pangankita/features/discovery/home_cart_badge_scope.dart';
import 'package:pangankita/features/discovery/home_page.dart';
import 'package:pangankita/features/discovery/location_selection_page.dart';
import 'package:pangankita/features/discovery/product_detail_page.dart';
import 'package:pangankita/features/discovery/search_page.dart';
import 'package:pangankita/features/discovery/share_product_page.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_copy_draft_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_draft.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_editor_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_ingredients_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_management_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_data.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_review_page.dart';
import 'package:pangankita/features/merchant_preview/offers/merchant_offer_timing_page.dart';
import 'package:pangankita/features/merchant_preview/orders/merchant_orders_page.dart';
import 'package:pangankita/features/merchant_preview/pickup/merchant_pickup_verification_page.dart';
import 'package:pangankita/features/merchant_preview/results/merchant_results_page.dart';
import 'package:pangankita/features/merchant_preview/store_setup/merchant_store_setup_page.dart';
import 'package:pangankita/features/merchant_preview/surplus/surplus_page.dart';
import 'package:pangankita/features/merchants/directions_page.dart';
import 'package:pangankita/features/merchants/nearby_map_page.dart';
import 'package:pangankita/features/merchants/nearby_stores_page.dart';
import 'package:pangankita/features/merchants/store_detail_page.dart';
import 'package:pangankita/features/messaging/chat_page.dart';
import 'package:pangankita/features/messaging/merchant_chat_page.dart';
import 'package:pangankita/features/messaging/support_page.dart';
import 'package:pangankita/features/notifications/notifications_page.dart';
import 'package:pangankita/features/onboarding/account_picker_page.dart';
import 'package:pangankita/features/onboarding/auth_page.dart';
import 'package:pangankita/features/onboarding/otp_page.dart';
import 'package:pangankita/features/onboarding/password_success_page.dart';
import 'package:pangankita/features/onboarding/recovery_page.dart';
import 'package:pangankita/features/onboarding/role_page.dart';
import 'package:pangankita/features/onboarding/splash_page.dart';
import 'package:pangankita/features/onboarding/welcome_page.dart';
import 'package:pangankita/features/orders/history/pickup_page.dart';
import 'package:pangankita/features/orders/history/review_page.dart';
import 'package:pangankita/features/orders/order_detail_page.dart';
import 'package:pangankita/features/orders/orders_page.dart';
import 'package:pangankita/features/orders/reports/order_report_preview_page.dart';
import 'package:pangankita/features/orders/reports/order_report_status_page.dart';
import 'package:pangankita/features/profile/edit_profile_page.dart';
import 'package:pangankita/features/profile/favorites_page.dart';
import 'package:pangankita/features/profile/profile_page.dart';
import 'package:pangankita/features/profile/settings_document_page.dart';
import 'package:pangankita/features/profile/settings_page.dart';
import 'package:pangankita/features/profile/terms_page.dart';
import 'package:pangankita/features/shopping/cart/cart_page.dart';
import 'package:pangankita/features/shopping/checkout/checkout_page.dart';
import 'package:pangankita/features/shopping/demo_cart.dart';
import 'package:pangankita/features/shopping/payment/payment_failed_page.dart';
import 'package:pangankita/features/shopping/payment/payment_status_page.dart';
import 'package:pangankita/features/shopping/payment/payment_success_page.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Root widget for routes, localization, and local demonstration state.
///
/// The cart, selected area, and merchant draft are kept only for this
/// widget's lifetime.
/// Device preferences also remember completion of the first launch intro.
class PanganKitaApp extends StatefulWidget {
  /// Creates the local prototype without server authentication or payments.
  /// [initialLocale] is the starting language, not a forced override.
  const new({
    this.initialLocale = const Locale('id'),
    this.preferences,
    super.key,
  });

  /// Storage for non-sensitive preferences only, supplied by the host.
  final SharedPreferencesAsync? preferences;

  /// Initial locale, defaulting to Indonesian.
  ///
  /// The app entry point may restore a saved preference and pass it here;
  /// this widget does not independently read preference storage.
  final Locale initialLocale;

  @override
  State<PanganKitaApp> createState() => _PanganKitaAppState();
}

/// Owns the session cart, example area, merchant draft, and active UI locale.
///
/// Routes share one session cart. The app entry point restores a saved
/// language into [PanganKitaApp.initialLocale]; this widget applies that
/// value and writes subsequent language changes to device preferences.
class _PanganKitaAppState extends State<PanganKitaApp> {
  /// Shared by product, cart, checkout, and payment preview routes.
  /// Disposed with the root application widget.
  final _carts = <String, DemoCart>{};
  DemoCart get _cart => _carts.putIfAbsent(
    _session.account.identity,
    () => DemoCart(session: _session),
  );

  final _session = DemoSession();
  final _merchants = <String, MerchantPreviewSession>{};
  MerchantPreviewSession get _merchantSession => _merchants.putIfAbsent(
    _session.account.identity,
    MerchantPreviewSession.new,
  );

  final _drafts = <String, _StoreDrafts>{};
  _StoreDrafts get _currentDrafts =>
      _drafts.putIfAbsent(_session.account.identity, _StoreDrafts.new);

  Locale _locale = const Locale('id');

  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale;
    _session.account.preferences = widget.preferences;
  }

  /// Applies [locale] immediately, then attempts device persistence.
  ///
  /// Simplified Chinese is stored as `zh_Hans`; other choices use their
  /// language code. A storage [Exception] is logged rather than propagated,
  /// and the newly selected locale stays active for this session.
  Future<void> _setLocale(Locale locale) async {
    if (_locale == locale) return;
    setState(() => _locale = locale);
    final value = locale.languageCode == 'zh' ? 'zh_Hans' : locale.languageCode;
    try {
      await SharedPreferencesAsync().setString('pangankita.ui.locale', value);
    } on Exception catch (error) {
      debugPrint('Unable to save language preference: $error');
    }
  }

  @override
  void dispose() {
    for (final cart in _carts.values) {
      cart.dispose();
    }
    _session.dispose();
    for (final owner in _merchants.values) {
      owner.dispose();
    }
    for (final drafts in _drafts.values) {
      drafts.dispose();
    }
    super.dispose();
  }

  Widget _copyDraftRoute(BuildContext context) {
    final owner = ModalRoute.of(context)?.settings.arguments;
    if (owner case (owner: final source, example: MerchantCopyExample.bread)
        when identical(source, _currentDrafts.copy)) {
      return MerchantOfferCopyDraftPage(
        session: _currentDrafts.bread,
        example: MerchantCopyExample.bread,
      );
    }
    return MerchantOfferCopyDraftPage(
      session: identical(owner, _currentDrafts.copy)
          ? _currentDrafts.copy
          : null,
    );
  }

  Widget _reviewOrder(BuildContext context) {
    final order = _order(context);
    if (order != null && order.status == OrderStage.collected) {
      return ReviewPage(
        food: order.food,
        quantity: order.quantity,
        order: order,
      );
    }
    final example = ModalRoute.of(context)?.settings.arguments;
    return example is ({DemoFood food, int quantity})
        ? ReviewPage(food: example.food, quantity: example.quantity)
        : const Scaffold(
            body: Center(child: I18nText('Ulasan tidak ditemukan.')),
          );
  }

  /// Registers welcome, authentication, and recovery preview routes.
  Map<String, WidgetBuilder> get _introRoutes => {
    AppRoutes.splash: (context) => SplashPage(preferences: widget.preferences),
    AppRoutes.welcome: (context) => const WelcomePage(),
    AppRoutes.login: (context) => const AuthPage.login(),
    AppRoutes.chooseRole: (context) => const RolePage(),
    AppRoutes.chooseAccount: (context) => const AccountPickerPage(),
    AppRoutes.register: (context) => const RolePage(registration: true),
    AppRoutes.registerDetails: (context) => const AuthPage.register(),
    AppRoutes.verify: (context) => const OtpPage(),
    AppRoutes.recover: (context) => const RecoveryPage(),
    AppRoutes.recoverOtp: (context) => const OtpPage(recovery: true),
    AppRoutes.password: (context) => const AuthPage.password(),
    AppRoutes.success: (context) => const PasswordSuccessPage(),
  };

  /// Builds profile, search, and settings routes using app-owned state.
  Map<String, WidgetBuilder> get _accountRoutes => {
    AppRoutes.home: (context) => HomeCartBadgeScope(
      cart: _cart,
      child: HomePage(
        initialLocation: DemoSession.of(context).area,
        onLocationChanged: _session.setArea,
      ),
    ),
    AppRoutes.profile: (context) => ProfilePage(
      readLocation: () => _session.area,
      onLocationChanged: _session.setArea,
    ),
    AppRoutes.editProfile: (context) => const EditProfilePage(),
    AppRoutes.settings: (context) =>
        SettingsPage(onLocaleChanged: (locale) => _setLocale(locale).ignore()),
    AppRoutes.terms: (context) => const TermsPage(),
    AppRoutes.privacy: (context) => const SettingsDocumentPage.privacy(),
    AppRoutes.favorites: (context) => const FavoritesPage(),
    AppRoutes.support: (context) => const SupportPage(),
    AppRoutes.location: (context) => LocationSelectionPage(
      initialArea:
          ModalRoute.of(context)?.settings.arguments as String? ??
          _session.area,
    ),
    AppRoutes.search: (context) => SearchPage(
      initialQuery: ModalRoute.of(context)?.settings.arguments as String? ?? '',
    ),
  };

  /// Registers nearby discovery and storefront preview routes.
  Map<String, WidgetBuilder> get _merchantRoutes => {
    AppRoutes.nearbyStores: (context) => const NearbyStoresPage(),
    AppRoutes.nearbyMap: (context) => const NearbyMapPage(),
    AppRoutes.merchantSurplusPreview: (context) => SurplusPage(
      session: _merchantSession,
      offerDraft: _currentDrafts.offer,
      copyDraft: _currentDrafts.copy,
    ),
    AppRoutes.merchantOfferCopyDraftPreview: _copyDraftRoute,
    AppRoutes.merchantPickupVerificationPreview: (context) =>
        const MerchantPickupVerificationPage(),
    AppRoutes.merchantOfferManagementPreview: (context) {
      final args = ModalRoute.settingsOf(context)?.arguments;
      final entry = args is MerchantManagementEntry ? args : null;
      return MerchantOfferManagementPage(
        example: entry?.example,
        session: entry?.session,
      );
    },
    AppRoutes.merchantStoreSetupPreview: (context) {
      final session = ModalRoute.settingsOf(context)?.arguments;
      return MerchantStoreSetupPage(
        session: switch (session) {
          null => _merchantSession,
          final MerchantPreviewSession owner => owner,
          _ => null,
        },
      );
    },
    AppRoutes.merchantResultsPreview: (context) =>
        MerchantResultsPage(session: _merchantSession),
    AppRoutes.merchantOrdersPreview: (context) =>
        MerchantOrdersPage(session: _merchantSession),
    ..._merchantEditorRoutes,
  };

  Map<String, WidgetBuilder> get _merchantEditorRoutes => {
    AppRoutes.merchantOfferReviewPreview: _reviewRoute,
    AppRoutes.merchantOfferEditorPreview: (context) {
      final entry = ModalRoute.of(context)?.settings.arguments;
      if (entry is MerchantOfferEditorEntry &&
          _merchantSession.owns(entry.owner, _currentDrafts.offer)) {
        return MerchantOfferEditorPage(
          draft: entry.owner,
          startFresh: entry.startFresh,
        );
      }
      return MerchantOfferEditorPage(
        draft:
            entry is ValueNotifier<MerchantOfferDraft?> &&
                _merchantSession.owns(entry, _currentDrafts.offer)
            ? entry
            : null,
      );
    },
    AppRoutes.merchantOfferTimingPreview: (context) {
      final entry = ModalRoute.of(context)?.settings.arguments;
      return MerchantOfferTimingPage(
        entry:
            entry is MerchantOfferTimingEntry &&
                _merchantSession.owns(entry.owner, _currentDrafts.offer)
            ? entry
            : null,
      );
    },
    AppRoutes.merchantOfferIngredientsPreview: _ingredientsRoute,
  };

  Widget _reviewRoute(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is MerchantFinalReview) {
      return MerchantOfferReviewPage(offer: args.validated, finalStep: true);
    }
    return MerchantOfferReviewPage(offer: merchantOfferReviewData(args));
  }

  Widget _ingredientsRoute(BuildContext context) {
    final entry = ModalRoute.of(context)?.settings.arguments;
    return MerchantOfferIngredientsPage(
      session: _merchantSession,
      entry:
          entry is MerchantOfferIngredientsEntry &&
              _merchantSession.owns(entry.owner, _currentDrafts.offer) &&
              entry.timing.issue == null
          ? entry
          : null,
    );
  }

  MockOrder? _order(BuildContext context) {
    final args = ModalRoute.settingsOf(context)?.arguments;
    if (args is! MockOrder) return null;
    return _session.buyerOrders
        .where((order) => order.id == args.id)
        .firstOrNull;
  }

  /// Resolves order routes from their supplied arguments.
  ///
  /// The detail route accepts a [DemoFood] argument. Other argument types
  /// display an unavailable-example message rather than an order detail.
  Map<String, WidgetBuilder> get _ordersRoutes => {
    AppRoutes.orders: (context) {
      final tab = ModalRoute.of(context)?.settings.arguments;
      return OrdersPage(initialTab: tab is OrdersTab ? tab.index : 0);
    },
    AppRoutes.orderReportStatusPreview: (context) =>
        OrderReportStatusPage(order: _order(context)),
    AppRoutes.orderDetail: (context) {
      final order = _order(context);
      final food = order?.food ?? ModalRoute.of(context)?.settings.arguments;
      return food is DemoFood
          ? OrderDetailPage(food: food, order: order)
          : const Scaffold(
              body: Center(child: I18nText('Pesanan tidak ditemukan.')),
            );
    },
    AppRoutes.orderReportPreview: (context) {
      final order = _order(context);
      final food = order?.food ?? ModalRoute.of(context)?.settings.arguments;
      return food is DemoFood
          ? OrderReportPreviewPage(food: food, order: order)
          : const Scaffold(
              body: Center(child: I18nText('Pesanan tidak ditemukan.')),
            );
    },
  };

  /// Builds local messaging and notification previews with argument checks.
  Map<String, WidgetBuilder> get _messagesRoutes => {
    AppRoutes.chat: (context) => const ChatPage(),
    AppRoutes.merchantChat: (context) {
      final example = ModalRoute.of(context)?.settings.arguments;
      return example is ({DemoFood food, String? message})
          ? MerchantChatPage(
              food: example.food,
              previewMessage: example.message,
            )
          : const Scaffold(
              body: Center(child: I18nText('Chat toko tidak ditemukan.')),
            );
    },
    AppRoutes.notifications: (context) => const NotificationsPage(),
  };

  /// Provides the shared demo cart to checkout and payment preview screens.
  Map<String, WidgetBuilder> get _shoppingRoutes => {
    AppRoutes.cart: (context) => CartPage(cart: _cart),
    AppRoutes.checkout: (context) => CheckoutPage(cart: _cart),
    AppRoutes.paymentStatus: (context) => PaymentStatusPage(cart: _cart),
    AppRoutes.paymentSuccessPreview: (context) =>
        PaymentSuccessPage(cart: _cart, order: _order(context)),
    AppRoutes.paymentFailedPreview: (context) => PaymentFailedPage(cart: _cart),
  };

  /// Builds pickup and review previews from validated fixture arguments.
  Map<String, WidgetBuilder> get _followupRoutes => {
    AppRoutes.pickup: (context) {
      final order = _order(context);
      if (order != null && order.status == OrderStage.collected) {
        return PickupPage(
          food: order.food,
          quantity: order.quantity,
          order: order,
        );
      }
      final example = ModalRoute.of(context)?.settings.arguments;
      return example is ({DemoFood food, int quantity})
          ? PickupPage(food: example.food, quantity: example.quantity)
          : const Scaffold(
              body: Center(child: I18nText('Pengambilan tidak ditemukan.')),
            );
    },
    AppRoutes.review: _reviewOrder,
  };

  Map<String, WidgetBuilder> _foodRoutes(DemoFood food) => {
    AppRoutes.product(food.id): (context) =>
        ProductDetailPage(food: food, cart: _cart),
    AppRoutes.share(food.id): (context) => ShareProductPage(food: food),
    AppRoutes.foodInformation(food.id): (context) =>
        FoodInformationPage(food: food),
    AppRoutes.directions(food.id): (context) => DirectionsPage(food: food),
    AppRoutes.store(food.id): (context) =>
        StoreDetailPage(food: food, cart: _cart),
  };

  Route<void>? _listingRoute(RouteSettings settings) {
    for (final item in _session.published) {
      final builder = _foodRoutes(item.food)[settings.name];
      if (builder != null) {
        return MaterialPageRoute<void>(settings: settings, builder: builder);
      }
    }
    return null;
  }

  /// Combines all local route groups into the app's named-route map.
  Map<String, WidgetBuilder> get _routes => {
    ..._introRoutes,
    ..._accountRoutes,
    ..._merchantRoutes,
    ..._ordersRoutes,
    ..._messagesRoutes,
    ..._shoppingRoutes,
    ..._followupRoutes,
    for (final food in [...DemoFood.examples, DemoFood.garlicBread])
      ..._foodRoutes(food),
  };

  @override
  Widget build(BuildContext context) => _session.wrap(
    MaterialApp(
      onGenerateRoute: _listingRoute,
      title: 'PanganKita',
      locale: _locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      theme: PanganKitaTheme.light,
      routes: _routes,
    ),
  );
}

class _StoreDrafts {
  final offer = ValueNotifier<MerchantOfferDraft?>(null);
  final copy = ValueNotifier<MerchantOfferCopyDraft?>(null);
  final bread = ValueNotifier<MerchantOfferCopyDraft?>(null);
  void dispose() {
    offer.dispose();
    copy.dispose();
    bread.dispose();
  }
}
