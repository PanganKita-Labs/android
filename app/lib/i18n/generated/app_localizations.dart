import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('id'),
    Locale('en'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale('zh'),
  ];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get navOrders;

  /// No description provided for @navChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get navChat;

  /// No description provided for @navMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @navNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get navNotifications;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @backToProfile.
  ///
  /// In en, this message translates to:
  /// **'Back to my profile'**
  String get backToProfile;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsDemo.
  ///
  /// In en, this message translates to:
  /// **'Notification settings are for demonstration only and are not saved.'**
  String get notificationsDemo;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @aboutPanganKita.
  ///
  /// In en, this message translates to:
  /// **'About PanganKita'**
  String get aboutPanganKita;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get terms;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy;

  /// No description provided for @helpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get helpCenter;

  /// No description provided for @settingsFooter.
  ///
  /// In en, this message translates to:
  /// **'PanganKita • Demo settings'**
  String get settingsFooter;

  /// No description provided for @ordersUpdate.
  ///
  /// In en, this message translates to:
  /// **'Order updates'**
  String get ordersUpdate;

  /// No description provided for @ordersUpdateDescription.
  ///
  /// In en, this message translates to:
  /// **'Receive updates about your order status.'**
  String get ordersUpdateDescription;

  /// No description provided for @merchantMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages from stores'**
  String get merchantMessages;

  /// No description provided for @merchantMessagesDescription.
  ///
  /// In en, this message translates to:
  /// **'Receive messages from your selected stores.'**
  String get merchantMessagesDescription;

  /// No description provided for @promotions.
  ///
  /// In en, this message translates to:
  /// **'Promotions & offers'**
  String get promotions;

  /// No description provided for @promotionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Get updates about promotions, discounts and special offers.'**
  String get promotionsDescription;

  /// No description provided for @languageIndonesian.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Indonesia'**
  String get languageIndonesian;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageChinese.
  ///
  /// In en, this message translates to:
  /// **'Simplified Chinese'**
  String get languageChinese;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example order unavailable.'**
  String get uiExampleOrderUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example merchant chat unavailable.'**
  String get uiExampleMerchantChatUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example pickup unavailable.'**
  String get uiExamplePickupUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example review unavailable.'**
  String get uiExampleReviewUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Mandala by Pass, Medan · sample location'**
  String get uiMandalaByPassMedanSampleLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} sample food items found'**
  String uiValueSampleFoodItemsFound(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get uiFilter;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Distance unavailable'**
  String get uiDistanceUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pick up at {arg0} (demo)'**
  String uiPickUpAtValueDemo(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Can\'t find your food?'**
  String get uiCanTFindYourFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Try another keyword from the available sample foods.'**
  String get uiTryAnotherKeywordFromTheAvailableSampleFoods;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Edit Search'**
  String get uiEditSearch;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Reset Filters'**
  String get uiResetFilters;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'You May Also Like'**
  String get uiYouMayAlsoLike;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search Filters'**
  String get uiSearchFilters;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get uiReset;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get uiCategory;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Price range (Rp)'**
  String get uiPriceRangeRp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get uiDistance;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Distance filtering is unavailable in the demo data.'**
  String get uiDistanceFilteringIsUnavailableInTheDemoData;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get uiSortBy;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Open stores only'**
  String get uiOpenStoresOnly;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Store opening status is unavailable in the demo data.'**
  String get uiStoreOpeningStatusIsUnavailableInTheDemoData;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Show Results'**
  String get uiShowResults;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example sorting'**
  String get uiExampleSorting;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Lowest price'**
  String get uiLowestPrice;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'FLASH SALE'**
  String get uiFLASHSALE;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Your Favorite Croissants,\nUp to 60% Off'**
  String get uiYourFavoriteCroissantsUpTo60Off;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order Now!'**
  String get uiOrderNow;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Offline demo · All offers, locations, ratings, and stock are sample data.'**
  String get uiOfflineDemoAllOffersLocationsRatingsAndStockAreSampleData;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sorted by nearest pickup distance'**
  String get uiSortedByNearestPickupDistance;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get uiViewAll;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No foods match your search.'**
  String get uiNoFoodsMatchYourSearch;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Best-selling stores'**
  String get uiWantToBrowseByStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Discover local customer favorites.'**
  String get uiExploreNearbyMerchants;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Choose Location'**
  String get uiChooseLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Use current location'**
  String get uiUseCurrentLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Location access is unavailable'**
  String get uiLocationAccessIsUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Selected location'**
  String get uiSelectedLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get uiRecentSearches;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample area not found.'**
  String get uiSampleAreaNotFound;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This area is for display only; distance-based results are not available.'**
  String get uiThisAreaIsForDisplayOnlyDistanceBasedResultsAreNotAvailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Use This Location'**
  String get uiUseThisLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Illustrative map — not a live location'**
  String get uiIllustrativeMapNotALiveLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo pickup: {arg0} · {arg1}'**
  String uiDemoPickupValueValue(String arg0, String arg1);

  /// No description provided for @discoveryOrder.
  ///
  /// In en, this message translates to:
  /// **'Order now'**
  String get discoveryOrder;

  /// No description provided for @discoverySlide.
  ///
  /// In en, this message translates to:
  /// **'Offer {current} of {count}. View next'**
  String discoverySlide(String current, String count);

  /// No description provided for @discoveryDetail.
  ///
  /// In en, this message translates to:
  /// **'Food details'**
  String get discoveryDetail;

  /// No description provided for @discoveryUseBy.
  ///
  /// In en, this message translates to:
  /// **'Consume by'**
  String get discoveryUseBy;

  /// No description provided for @discoveryBuns.
  ///
  /// In en, this message translates to:
  /// **'1 box · 5 pieces · Sample item'**
  String get discoveryBuns;

  /// No description provided for @discoverySavings.
  ///
  /// In en, this message translates to:
  /// **'Save {amount} per item'**
  String discoverySavings(String amount);

  /// No description provided for @discoveryBoxSavings.
  ///
  /// In en, this message translates to:
  /// **'Save {amount} per box'**
  String discoveryBoxSavings(String amount);

  /// No description provided for @discoveryPickup.
  ///
  /// In en, this message translates to:
  /// **'Pick up by {time}'**
  String discoveryPickup(String time);

  /// No description provided for @discoveryUnknown.
  ///
  /// In en, this message translates to:
  /// **'Ingredients and allergens unknown'**
  String get discoveryUnknown;

  /// No description provided for @discoveryQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get discoveryQuantity;

  /// No description provided for @discoveryExtras.
  ///
  /// In en, this message translates to:
  /// **'Optional extras'**
  String get discoveryExtras;

  /// No description provided for @discoveryPackageNumber.
  ///
  /// In en, this message translates to:
  /// **'Package {number}'**
  String discoveryPackageNumber(int number);

  /// No description provided for @discoveryTotal.
  ///
  /// In en, this message translates to:
  /// **'Order total'**
  String get discoveryTotal;

  /// No description provided for @discoveryCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get discoveryCart;

  /// No description provided for @discoveryLocal.
  ///
  /// In en, this message translates to:
  /// **'Preview only. Changing the quantity does not reserve stock or create an order.'**
  String get discoveryLocal;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample product'**
  String get uiSampleProduct;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Choose Add-ons'**
  String get uiChooseAddOns;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Make it even tastier! (demo)'**
  String get uiMakeItEvenTastierDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Customer Reviews'**
  String get uiCustomerReviews;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo Customer'**
  String get uiDemoCustomer;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample review'**
  String get uiSampleReview;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This is a sample customer review. There are no real reviews for this demo product.'**
  String
  get uiThisIsASampleCustomerReviewThereAreNoRealReviewsForThisDemoProduct;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart (Demo)'**
  String get uiAddToCartDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Offline demo · Favorites last only while this page is open. Products, locations, add-ons, and reviews are examples. Selecting 1–10 items does not change inventory or place an order.'**
  String
  get uiOfflineDemoFavoritesLastOnlyWhileThisPageIsOpenProductsLocationsAd;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get uiTermsConditions;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Information about using the PanganKita demo'**
  String get uiInformationAboutUsingThePanganKitaDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get uiPrivacyPolicy;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy unavailable'**
  String get uiPrivacyPolicyUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'The official document is not yet available in this demo.'**
  String get uiTheOfficialDocumentIsNotYetAvailableInThisDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back to Settings'**
  String get uiBackToSettings;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get uiEditProfile;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get uiChangePhoto;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get uiSecurity;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get uiChangePassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get uiSaveChanges;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get uiFullName;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get uiEmail;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get uiPhoneNumber;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'A phone number helps merchants contact you.'**
  String get uiAPhoneNumberHelpsMerchantsContactYou;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get uiMyProfile;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Thank you for helping save food.'**
  String get uiThankYouForHelpingSaveFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get uiMyFavorites;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Save what you love and find it anytime.'**
  String get uiSaveWhatYouLoveAndFindItAnytime;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo favorites. Prices and availability are not connected.'**
  String get uiDemoFavoritesPricesAndAvailabilityAreNotConnected;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample favorite store'**
  String get uiSampleFavoriteStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo view · No completed orders yet.'**
  String get uiDemoViewNoCompletedOrdersYet;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No matching sample orders.'**
  String get uiNoMatchingSampleOrders;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample payment total'**
  String get uiSamplePaymentTotal;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get uiDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup time: Unavailable'**
  String get uiPickupTimeUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get uiViewDetails;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Write Review'**
  String get uiWriteReview;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get uiOrders;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Your favorite food, ready to enjoy.'**
  String get uiYourFavoriteFoodReadyToEnjoy;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample active orders'**
  String get uiSampleActiveOrders;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo view · There are no real orders.'**
  String get uiDemoViewThereAreNoRealOrders;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup code'**
  String get uiPickupCode;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get uiUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Message Store'**
  String get uiMessageStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get uiOrderDetails;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order Help'**
  String get uiOrderHelp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'How can we help?'**
  String get uiHowCanWeHelp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get uiContactCustomerSupport;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order ID unavailable'**
  String get uiOrderIDUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get uiPickup;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order picked up!'**
  String get uiOrderPickedUp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample completed pickup view.\nNo real pickup has been confirmed.'**
  String get uiSampleCompletedPickupViewNoRealPickupHasBeenConfirmed;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Thank you for choosing surplus food.'**
  String get uiThankYouForChoosingSurplusFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get uiBackToHome;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo view · No canceled orders yet.'**
  String get uiDemoViewNoCanceledOrdersYet;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Canceled orders will appear here.'**
  String get uiCanceledOrdersWillAppearHere;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No payment yet'**
  String get uiNoPaymentYet;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Cancellation reason: Unavailable'**
  String get uiCancellationReasonUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Browse Other Food'**
  String get uiBrowseOtherFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No order or code has been created.'**
  String get uiNoOrderOrCodeHasBeenCreated;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup Information'**
  String get uiPickupInformation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment Details'**
  String get uiPaymentDetails;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample order details'**
  String get uiSampleOrderDetails;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order status unavailable.'**
  String get uiOrderStatusUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'How was your food?'**
  String get uiHowWasYourFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your experience'**
  String get uiTellUsAboutYourExperience;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Display my name'**
  String get uiDisplayMyName;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This option is a demo and is not saved.'**
  String get uiThisOptionIsADemoAndIsNotSaved;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Submit Review'**
  String get uiSubmitReview;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Add photo (optional)'**
  String get uiAddPhotoOptional;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get uiAddPhoto;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'PanganKita Help'**
  String get uiPanganKitaHelp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Customer Support • demo'**
  String get uiCustomerSupportDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup • demo'**
  String get uiReadyForPickupDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample conversation'**
  String get uiSampleConversation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get uiChat;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Stay connected with your favorite stores.'**
  String get uiStayConnectedWithYourFavoriteStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo view · No real conversations yet.'**
  String get uiDemoViewNoRealConversationsYet;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No matching examples.'**
  String get uiNoMatchingExamples;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get uiUnread;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get uiAll;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No sample messages for this store.'**
  String get uiNoSampleMessagesForThisStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample conversation. Messages are not sent or saved.'**
  String get uiSampleConversationMessagesAreNotSentOrSaved;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Stores Near You'**
  String get uiStoresNearYou;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Illustrative map • sample store locations'**
  String get uiIllustrativeMapSampleStoreLocations;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View List'**
  String get uiViewList;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get uiDirections;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View Store'**
  String get uiViewStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo view · No live location or store data is used.'**
  String get uiDemoViewNoLiveLocationOrStoreDataIsUsed;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No matching sample stores.'**
  String get uiNoMatchingSampleStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Featured Stores'**
  String get uiFeaturedStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'4 sample stores to preview'**
  String get ui4SampleStoresToPreview;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View Map'**
  String get uiViewMap;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'My location (demo)'**
  String get uiMyLocationDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Illustrative route'**
  String get uiIllustrativeRoute;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} • distance and time unavailable'**
  String uiValueDistanceAndTimeUnavailable(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo pickup deadline: {arg0}'**
  String uiDemoPickupDeadlineValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Open in Maps'**
  String get uiOpenInMaps;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample store name copied.'**
  String get uiSampleStoreNameCopied;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Store Details'**
  String get uiStoreDetails;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View map ›'**
  String get uiViewMap2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pack of 5'**
  String get uiPackOf5;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Garlic butter and cheese toast · demo'**
  String get uiGarlicButterAndCheeseToastDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Store Reviews'**
  String get uiStoreReviews;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample ratings, not verified.'**
  String get uiSampleRatingsNotVerified;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No store reviews in the offline demo.'**
  String get uiNoStoreReviewsInTheOfflineDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'About Store'**
  String get uiAboutStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Category: {arg0}'**
  String uiCategoryValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo pickup location: {arg0}'**
  String uiDemoPickupLocationValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This store information comes from offline demo data.'**
  String get uiThisStoreInformationComesFromOfflineDemoData;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} items · {arg1}'**
  String uiValueItemsValue(String arg0, String arg1);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View Cart'**
  String get uiViewCart;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get uiPayment;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment unavailable'**
  String get uiPaymentUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This is a demo screen. No QR code, bill, transaction, or order is created.'**
  String get uiThisIsADemoScreenNoQRCodeBillTransactionOrOrderIsCreated;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get uiClose;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Cart is empty. No payment status available.'**
  String get uiCartIsEmptyNoPaymentStatusAvailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'There is no bill to pay.'**
  String get uiThereIsNoBillToPay;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment deadline'**
  String get uiPaymentDeadline;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Total payment'**
  String get uiTotalPayment;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get uiPaymentMethod;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Save QR'**
  String get uiSaveQR;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Preview Status'**
  String get uiPreviewStatus;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get uiOrderID;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'QR unavailable'**
  String get uiQRUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View example successful payment'**
  String get uiViewExampleSuccessfulPayment;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back to Checkout'**
  String get uiBackToCheckout;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View example unsuccessful payment'**
  String get uiViewExampleUnsuccessfulPayment;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get uiCheckout;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Offline demo. Stores, schedules, profiles, prices, and QRIS are examples. No payment or order is created.'**
  String
  get uiOfflineDemoStoresSchedulesProfilesPricesAndQRISAreExamplesNoPaymen;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty. Add products before checkout.'**
  String get uiYourCartIsEmptyAddProductsBeforeCheckout;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pick up your order at the store'**
  String get uiPickUpYourOrderAtTheStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No delivery fee, save more!'**
  String get uiNoDeliveryFeeSaveMore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup until {arg0}'**
  String uiPickupUntilValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Location Details'**
  String get uiLocationDetails;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order recipient'**
  String get uiOrderRecipient;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get uiChange;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment Summary'**
  String get uiPaymentSummary;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup Terms (Demo)'**
  String get uiPickupTermsDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This page is a simulation. Stores, locations, and schedules are examples. No payment, order, or reservation is created. Actual service terms are not yet available.'**
  String
  get uiThisPageIsASimulationStoresLocationsAndSchedulesAreExamplesNoPayme;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get uiIAgreeToThe;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'pickup terms.'**
  String get uiPickupTerms;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pay Now'**
  String get uiPayNow;

  /// No description provided for @payDemo.
  ///
  /// In en, this message translates to:
  /// **'Simulation'**
  String get payDemo;

  /// No description provided for @payNoBill.
  ///
  /// In en, this message translates to:
  /// **'Nothing to pay'**
  String get payNoBill;

  /// No description provided for @paySample.
  ///
  /// In en, this message translates to:
  /// **'Choose an example result to see the next step. Your cart stays unchanged.'**
  String get paySample;

  /// No description provided for @paySampleMethod.
  ///
  /// In en, this message translates to:
  /// **'QRIS · Example only'**
  String get paySampleMethod;

  /// No description provided for @payOutcomes.
  ///
  /// In en, this message translates to:
  /// **'Example payment outcomes'**
  String get payOutcomes;

  /// No description provided for @paySuccess.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get paySuccess;

  /// No description provided for @payFailed.
  ///
  /// In en, this message translates to:
  /// **'Unsuccessful'**
  String get payFailed;

  /// No description provided for @payReceipt.
  ///
  /// In en, this message translates to:
  /// **'Show fictional receipt'**
  String get payReceipt;

  /// No description provided for @payHideReceipt.
  ///
  /// In en, this message translates to:
  /// **'Hide fictional receipt'**
  String get payHideReceipt;

  /// No description provided for @payReceiptDemo.
  ///
  /// In en, this message translates to:
  /// **'Simulation · Fictional data\nNo payment or order has been made.'**
  String get payReceiptDemo;

  /// No description provided for @payReceiptStatus.
  ///
  /// In en, this message translates to:
  /// **'Successful · Simulation'**
  String get payReceiptStatus;

  /// No description provided for @payReceiptTime.
  ///
  /// In en, this message translates to:
  /// **'14 Dec 2026 · 19:15 WIB'**
  String get payReceiptTime;

  /// No description provided for @reportLocal.
  ///
  /// In en, this message translates to:
  /// **'{id} · Local check'**
  String reportLocal(String id);

  /// No description provided for @reportDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Problem details'**
  String get reportDetailsTitle;

  /// No description provided for @reportPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample photo · Optional'**
  String get reportPhotoTitle;

  /// No description provided for @reportHint.
  ///
  /// In en, this message translates to:
  /// **'At least 10 characters'**
  String get reportHint;

  /// No description provided for @reportLocalHint.
  ///
  /// In en, this message translates to:
  /// **'Details stay on this page. No report is sent.'**
  String get reportLocalHint;

  /// No description provided for @reportValidate.
  ///
  /// In en, this message translates to:
  /// **'Check details'**
  String get reportValidate;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get uiCart;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get uiClearAll;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Offline demo. Prices, add-ons, locations, and schedules are examples. The cart clears when the app closes. No inventory is reserved and no payment is created.'**
  String
  get uiOfflineDemoPricesAddOnsLocationsAndSchedulesAreExamplesTheCartClea;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get uiYourCartIsEmpty;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Select food from Home to see it here.'**
  String get uiSelectFoodFromHomeToSeeItHere;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Continue Shopping'**
  String get uiContinueShopping;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample store location'**
  String get uiSampleStoreLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Add More Food'**
  String get uiAddMoreFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup at Store'**
  String get uiPickupAtStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup deadline: {arg0}'**
  String uiPickupDeadlineValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Notes for Store'**
  String get uiNotesForStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get uiOrderSummary;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Make sure you can arrive on time. The actual schedule is unavailable in the demo.'**
  String
  get uiMakeSureYouCanArriveOnTimeTheActualScheduleIsUnavailableInTheDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Continue to Checkout'**
  String get uiContinueToCheckout;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Cart is empty. No demo payment available.'**
  String get uiCartIsEmptyNoDemoPaymentAvailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example unsuccessful payment'**
  String get uiExampleUnsuccessfulPayment;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No payment has been processed or confirmed. This is just a sample screen.'**
  String get uiNoPaymentHasBeenProcessedOrConfirmedThisIsJustASampleScreen;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get uiStatus;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'What You Can Do'**
  String get uiWhatYouCanDo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Try Paying Again'**
  String get uiTryPayingAgain;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Change Payment Method'**
  String get uiChangePaymentMethod;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get uiNeedHelp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get uiOrderDetails2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample Order Details'**
  String get uiSampleOrderDetails2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example successful payment'**
  String get uiExampleSuccessfulPayment;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Preview of the post-payment screen.\nNo transaction or order has been created.'**
  String get uiPreviewOfThePostPaymentScreenNoTransactionOrOrderHasBeenCreated;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample merchant'**
  String get uiSampleMerchant;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This schedule is not an order confirmation.'**
  String get uiThisScheduleIsNotAnOrderConfirmation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'View sample orders'**
  String get uiViewSampleOrders;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Choose Payment Method'**
  String get uiChoosePaymentMethod;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Only QRIS is shown as an example. No payment or QR code is generated.'**
  String get uiOnlyQRISIsShownAsAnExampleNoPaymentOrQRCodeIsGenerated;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample payment method'**
  String get uiSamplePaymentMethod;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Use QRIS (Demo)'**
  String get uiUseQRISDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Password Updated!'**
  String get uiPasswordUpdated;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again using your\nnew password.'**
  String get uiPleaseSignInAgainUsingYourNewPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get uiBackToLogin;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Local simulation. No passwords or accounts are saved.'**
  String get uiLocalSimulationNoPasswordsOrAccountsAreSaved;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Quality Food,\nFriendlier Prices.'**
  String get uiQualityFoodFriendlierPrices;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Discover quality surplus food from trusted nearby businesses before pickup time ends.'**
  String
  get uiDiscoverQualitySurplusFoodFromTrustedNearbyBusinessesBeforePickupT;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get uiSignUp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get uiAlreadyHaveAnAccount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get uiLogIn;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Remembered your password?'**
  String get uiRememberedYourPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: no email or code is sent.'**
  String get uiDemoModeNoEmailOrCodeIsSent;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Send OTP Code'**
  String get uiSendOTPCode;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get uiForgotPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry, we\'ll help recover your account.'**
  String get uiDonTWorryWeLlHelpRecoverYourAccount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get uiVerify;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: use code 5102.\nNo email or SMS is sent.'**
  String get uiDemoModeUseCode5102NoEmailOrSMSIsSent;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code?'**
  String get uiDidnTReceiveTheCode;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get uiResend;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP Code'**
  String get uiVerifyOTPCode;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sign up and enjoy delicious food\nat lower prices.'**
  String get uiSignUpAndEnjoyDeliciousFoodAtLowerPrices;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo view · No real notifications yet.'**
  String get uiDemoViewNoRealNotificationsYet;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get uiNotifications;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Mark as Read'**
  String get uiMarkAsRead;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Your latest updates.'**
  String get uiYourLatestUpdates;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This feature is unavailable in the offline demo.'**
  String get uiThisFeatureIsUnavailableInTheOfflineDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Open demo profile'**
  String get uiOpenDemoProfile;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Choose location'**
  String get uiChooseLocation2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get uiBack;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search for food...'**
  String get uiSearchForFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get uiClearSearch;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search filters'**
  String get uiSearchFilters2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get uiMinimum;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get uiMaximum;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample badge; merchant not verified'**
  String get uiSampleBadgeMerchantNotVerified;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'QRIS Promotion'**
  String get uiQRISPromotion;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Flash Sale'**
  String get uiFlashSale;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo pickup {arg0}, {arg1}'**
  String uiDemoPickupValueValue2(String arg0, String arg1);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Near Your Location'**
  String get uiNearYourLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Find delicious food near you...'**
  String get uiFindDeliciousFoodNearYou;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Filter food'**
  String get uiFilterFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search sample areas'**
  String get uiSearchSampleAreas;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Copy product information'**
  String get uiCopyProductInformation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample product photo from {arg0}'**
  String uiSampleProductPhotoFromValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Decrease demo quantity'**
  String get uiDecreaseDemoQuantity;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo quantity {arg0}'**
  String uiDemoQuantityValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Increase demo quantity'**
  String get uiIncreaseDemoQuantity;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get uiAccount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Products and Orders'**
  String get uiProductsAndOrders;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment and Pickup'**
  String get uiPaymentAndPickup;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back to My Profile'**
  String get uiBackToMyProfile;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Changing photos is unavailable'**
  String get uiChangingPhotosIsUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample email'**
  String get uiSampleEmail;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Add phone number'**
  String get uiAddPhoneNumber;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get uiOpenSettings;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get uiFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get uiStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No sample favorite stores.'**
  String get uiNoSampleFavoriteStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No sample favorite foods.'**
  String get uiNoSampleFavoriteFoods;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Remove {arg0} from favorites'**
  String uiRemoveValueFromDemoFavorites(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search orders'**
  String get uiSearchOrders;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search sample product or store name'**
  String get uiSearchSampleProductOrStoreName;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Close Order Help'**
  String get uiCloseOrderHelp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'How do I pick up my order?'**
  String get uiHowDoIPickUpMyOrder;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order not ready'**
  String get uiOrderNotReady;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Store closed or hard to find'**
  String get uiStoreClosedOrHardToFind;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Incorrect order'**
  String get uiIncorrectOrder;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment issue'**
  String get uiPaymentIssue;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Pickup time'**
  String get uiPickupTime;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo total'**
  String get uiDemoTotal;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Open Order Help'**
  String get uiOpenOrderHelp;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Store location'**
  String get uiStoreLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo pickup deadline'**
  String get uiDemoPickupDeadline;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo subtotal'**
  String get uiDemoSubtotal;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'How was the food and pickup experience?'**
  String get uiHowWasTheFoodAndPickupExperience;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Give {arg0} stars'**
  String uiGiveValueStars(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Tasty food'**
  String get uiTastyFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Good portion'**
  String get uiGoodPortion;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Neat packaging'**
  String get uiNeatPackaging;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Friendly store'**
  String get uiFriendlyStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Help options unavailable'**
  String get uiHelpOptionsUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Hello! How can we help with your sample order?'**
  String get uiHelloHowCanWeHelpWithYourSampleOrder;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'I\'m at the store, but my order isn\'t ready.'**
  String get uiIMAtTheStoreButMyOrderIsnTReady;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Of course. Could you describe what\'s happening at the store?'**
  String get uiOfCourseCouldYouDescribeWhatSHappeningAtTheStore;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Attachments unavailable'**
  String get uiAttachmentsUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get uiWriteAMessage;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Emoji unavailable'**
  String get uiEmojiUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Send sample message'**
  String get uiSendSampleMessage;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Your order is ready for pickup!'**
  String get uiYourOrderIsReadyForPickup;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'We\'re preparing your order now.'**
  String get uiWeRePreparingYourOrderNow;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Thank you for shopping with us!'**
  String get uiThankYouForShoppingWithUs;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Okay, thank you!'**
  String get uiOkayThankYou;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search stores or messages...'**
  String get uiSearchStoresOrMessages;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Write a sample message...'**
  String get uiWriteASampleMessage;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Add sample message'**
  String get uiAddSampleMessage;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back to store list'**
  String get uiBackToStoreList;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Map filters unavailable'**
  String get uiMapFiltersUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Device location unavailable'**
  String get uiDeviceLocationUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search store name or category...'**
  String get uiSearchStoreNameOrCategory;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Store filters unavailable'**
  String get uiStoreFiltersUnavailable;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} sample reviews'**
  String uiValueSampleReviews(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'distance unavailable'**
  String get uiDistanceUnavailable2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'sample products'**
  String get uiSampleProducts;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get uiWalking;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle'**
  String get uiMotorcycle;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get uiCar;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Back to store map'**
  String get uiBackToStoreMap;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Copy store name'**
  String get uiCopyStoreName;

  /// Labels the copy action on a ready order's pickup code.
  ///
  /// In en, this message translates to:
  /// **'Copy pickup code'**
  String get uiCopyPickupCode;

  /// Confirms that the clipboard accepted the pickup code.
  ///
  /// In en, this message translates to:
  /// **'Pickup code copied.'**
  String get uiPickupCodeCopied;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Add sample product to cart'**
  String get uiAddSampleProductToCart;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'About the payment preview'**
  String get uiAboutThePaymentPreview;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'QRIS logo, sample payment method'**
  String get uiQRISLogoSamplePaymentMethod;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Subtotal ({arg0} items)'**
  String uiSubtotalValueItems(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Service fee'**
  String get uiServiceFee;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'I agree to the demo pickup terms'**
  String get uiIAgreeToTheDemoPickupTerms;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Example: separate packaging, less sweet, etc.'**
  String get uiExampleSeparatePackagingLessSweetEtc;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Service fee (demo)'**
  String get uiServiceFeeDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Check internet connection'**
  String get uiCheckInternetConnection;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Make sure your connection is stable before retrying.'**
  String get uiMakeSureYourConnectionIsStableBeforeRetrying;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Check transaction history'**
  String get uiCheckTransactionHistory;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Check your payment app before trying again.'**
  String get uiCheckYourPaymentAppBeforeTryingAgain;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Decrease {arg0}'**
  String uiDecreaseValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Quantity of {arg0}: {arg1}'**
  String uiQuantityOfValueValue(String arg0, String arg1);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Increase {arg0}'**
  String uiIncreaseValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Remove {arg0}'**
  String uiRemoveValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment status'**
  String get uiPaymentStatus;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Payment time'**
  String get uiPaymentTime;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get uiOrderID2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'QRIS logo'**
  String get uiQRISLogo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Continue to welcome'**
  String get uiContinueToWelcome;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'PanganKita logo'**
  String get uiPanganKitaLogo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Digit {arg0}'**
  String uiDigitValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Continue with {arg0}'**
  String uiContinueWithValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order ready for pickup!'**
  String get uiOrderReadyForPickup;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Soto Kesawan is preparing your favorite food.'**
  String get uiSotoKesawanIsPreparingYourFavoriteFood;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Your favorites are on sale!'**
  String get uiYourFavoritesAreOnSale;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Save up to 60% on selected bread and snacks today.'**
  String get uiSaveUpTo60OnSelectedBreadAndSnacksToday;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order completed'**
  String get uiOrderCompleted;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Something tasty near you'**
  String get uiSomethingTastyNearYou;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Find your favorite food at better prices.'**
  String get uiFindYourFavoriteFoodAtBetterPrices;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Rice Dishes'**
  String get uiRiceDishes;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Bread & Pastries'**
  String get uiBreadPastries;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Cakes & Desserts'**
  String get uiCakesDesserts;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Save {arg0}%'**
  String uiSaveValue(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample stock'**
  String get uiSampleStock;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} boxes left'**
  String uiValueBoxesLeft(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} portions left'**
  String uiValuePortionsLeft(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} boxes left'**
  String uiValueBoxesLeft2(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} pieces left'**
  String uiValuePiecesLeft(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} minutes left'**
  String uiValueMinutesLeft(String arg0);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get uiActive;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get uiCompleted;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get uiCanceled;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Open Now'**
  String get uiOpenNow;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Biggest Discount'**
  String get uiBiggestDiscount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Nearest'**
  String get uiNearest;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get uiRating;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'All stores'**
  String get uiAllStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get uiDiscount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Promotions'**
  String get uiPromotions;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get uiToday;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get uiYesterday;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Good Morning, '**
  String get uiGoodMorning;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Save '**
  String get uiSave;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'vincent@example.com • demo'**
  String get uiVincentExampleComDemo;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'(Pack of 5)'**
  String get uiPackOf52;

  /// No description provided for @introTitle.
  ///
  /// In en, this message translates to:
  /// **'Save more with\nsurplus food'**
  String get introTitle;

  /// No description provided for @introBody.
  ///
  /// In en, this message translates to:
  /// **'Find food at nearby stores.\nPick it up at the scheduled time.'**
  String get introBody;

  /// No description provided for @authWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get authWelcome;

  /// No description provided for @authCreate.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get authCreate;

  /// No description provided for @authReset.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get authReset;

  /// No description provided for @authWelcomeHint.
  ///
  /// In en, this message translates to:
  /// **'Demo mode. Use sample details to sign in.'**
  String get authWelcomeHint;

  /// No description provided for @authCreateHint.
  ///
  /// In en, this message translates to:
  /// **'This is a registration demo. Use sample details.'**
  String get authCreateHint;

  /// No description provided for @authResetHint.
  ///
  /// In en, this message translates to:
  /// **'Use a sample password. Changes will not be saved.'**
  String get authResetHint;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authNew.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNew;

  /// No description provided for @authConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get authConfirm;

  /// No description provided for @authMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get authMismatch;

  /// No description provided for @authRule.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, including letters and numbers.'**
  String get authRule;

  /// No description provided for @authFinish.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get authFinish;

  /// No description provided for @authForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgot;

  /// No description provided for @authSocial.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get authSocial;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'name@email.com'**
  String get authEmailHint;

  /// No description provided for @settingsDevice.
  ///
  /// In en, this message translates to:
  /// **'Account and device'**
  String get settingsDevice;

  /// No description provided for @settingsRecovery.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get settingsRecovery;

  /// No description provided for @settingsExamples.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsExamples;

  /// No description provided for @settingsReset.
  ///
  /// In en, this message translates to:
  /// **'Choose the notifications you want to receive.'**
  String get settingsReset;

  /// No description provided for @termsDemo.
  ///
  /// In en, this message translates to:
  /// **'Official terms are unavailable. This page explains the limits of the demo.'**
  String get termsDemo;

  /// No description provided for @termsAccount.
  ///
  /// In en, this message translates to:
  /// **'Registration and password recovery are simulated. No account is created.'**
  String get termsAccount;

  /// No description provided for @termsFood.
  ///
  /// In en, this message translates to:
  /// **'Food, prices, stock and orders are examples. The cart does not reserve items.'**
  String get termsFood;

  /// No description provided for @termsPayment.
  ///
  /// In en, this message translates to:
  /// **'No bills, payments or pickups are processed.'**
  String get termsPayment;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get uiWelcomeBack;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get uiCreateAccount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get uiCreateNewPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Find your favorite foods\nat better prices.'**
  String get uiFindYourFavoriteFoodsAtBetterPrices;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Choose a password that\'s easy to remember\nbut hard to guess.'**
  String get uiChooseAPasswordThatSEasyToRememberButHardToGuess;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get uiPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Create password'**
  String get uiCreatePassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get uiNewPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get uiSignIn;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Save Password'**
  String get uiSavePassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get uiDonTHaveAnAccount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get uiPasswordsDoNotMatch;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo mode. No authentication or server account.'**
  String get uiDemoModeNoAuthenticationOrServerAccount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get uiConfirmNewPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get uiConfirmPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get uiThisFieldIsRequired;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get uiEnterAValidEmailAddress;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters, including letters and numbers.'**
  String get uiUseAtLeast8CharactersIncludingLettersAndNumbers;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Incorrect demo code. Use 5102.'**
  String get uiIncorrectDemoCodeUse5102;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'The demo code remains 5102. No SMS or email is sent.'**
  String get uiTheDemoCodeRemains5102NoSMSOrEmailIsSent;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get uiShowPassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get uiHidePassword;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name.'**
  String get uiEnterYourFullName;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get uiEnterAValidEmailAddress2;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo changes cannot be saved to an account.'**
  String get uiDemoChangesCannotBeSavedToAnAccount;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Sample product added to local cart.'**
  String get uiSampleProductAddedToLocalCart;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo cart quantity limit reached.'**
  String get uiDemoCartQuantityLimitReached;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo product information copied.'**
  String get uiDemoProductInformationCopied;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo limit: 10 items per configuration. Change the quantity in your cart.'**
  String get uiDemoLimit10ItemsPerConfigurationChangeTheQuantityInYourCart;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Search food or stores'**
  String get uiSearchFoodOrStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Remove temporary favorite'**
  String get uiRemoveTemporaryFavorite;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Temporarily favorite'**
  String get uiTemporarilyFavorite;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'No inventory is reserved or payment created.'**
  String get uiNoInventoryIsReservedOrPaymentCreated;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order updates'**
  String get uiOrderUpdates;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Thank you for helping reduce food waste with Soto Kesawan.'**
  String get uiThankYouForHelpingReduceFoodWasteWithSotoKesawan;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Mawar Bakery & Cake has prepared your order. Please collect it before 20:30.'**
  String get uiMawarBakeryCakeHasPreparedYourOrderPleaseCollectItBefore2030;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Welcome to PanganKita'**
  String get uiWelcomeToPanganKita;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo pickup deadline: {arg0} · {arg1}'**
  String uiDemoPickupDeadlineValueValue(String arg0, String arg1);

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Demo data'**
  String get uiDemoData;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get uiSettings;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'About PanganKita'**
  String get uiAboutPanganKita;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Messages from stores'**
  String get uiMessagesFromStores;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Promotions & offers'**
  String get uiPromotionsOffers;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Order History'**
  String get uiOrderHistory;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'My Location'**
  String get uiMyLocation;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get uiHelpCenter;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get uiLogOut;

  /// Localizes a previously hard-coded UI message.
  ///
  /// In en, this message translates to:
  /// **'Try another search term.'**
  String get uiTryAnotherSearchTerm;

  /// No description provided for @merchantLoadingEntry.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get merchantLoadingEntry;

  /// No description provided for @merchantOfflineEntry.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get merchantOfflineEntry;

  /// No description provided for @merchantOfflineStatus.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get merchantOfflineStatus;

  /// No description provided for @merchantOfflineUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated at 18:20 WIB'**
  String get merchantOfflineUpdated;

  /// Stock in a read-only example from the offline preview.
  ///
  /// In en, this message translates to:
  /// **'{count} available as of 18:20 WIB'**
  String merchantOfflineStock(int count);

  /// No description provided for @merchantOfflineDeadline.
  ///
  /// In en, this message translates to:
  /// **'Pick up by 20:00 WIB'**
  String get merchantOfflineDeadline;

  /// No description provided for @merchantOfflineLock.
  ///
  /// In en, this message translates to:
  /// **'Offline · Stock locked'**
  String get merchantOfflineLock;

  /// Stock in a read-only example from the offline preview.
  ///
  /// In en, this message translates to:
  /// **'Last stock count · {count} packs'**
  String merchantOfflineCount(int count);

  /// No description provided for @merchantOfflineDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a draft offline'**
  String get merchantOfflineDraftTitle;

  /// No description provided for @merchantOfflineDraftHint.
  ///
  /// In en, this message translates to:
  /// **'Save a draft and continue once reconnected.'**
  String get merchantOfflineDraftHint;

  /// No description provided for @merchantOfflineDraft.
  ///
  /// In en, this message translates to:
  /// **'Create offline draft'**
  String get merchantOfflineDraft;

  /// No description provided for @merchantOfflineRetry.
  ///
  /// In en, this message translates to:
  /// **'Retrying…'**
  String get merchantOfflineRetry;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'View merchant preview'**
  String get uiMerchantPreviewLink;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Manage surplus'**
  String get uiManageSurplus;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get uiAddFood;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Toko Roti Sore in Medan'**
  String get uiDemoStoreMedan;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Merchant preview · sample data and stock'**
  String get uiMerchantDemoStock;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Monday, 14 December 2026'**
  String get uiDemoDate;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'8 packages available today'**
  String get uiEightPackagesToday;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'3 orders to prepare · sample'**
  String get uiThreeOrdersToPrepare;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Nearest deadline 19:00 WIB'**
  String get uiNearestDeadline;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get uiView;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'8 surplus packages expire at 20:00 WIB'**
  String get uiEightPackagesExpire;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Edit offer'**
  String get uiEditOffer;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Save 50%'**
  String get uiSaveFiftyPercent;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Pick up 18:00–20:00 WIB'**
  String get uiPickupTimeDemo;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Back to customer home'**
  String get uiBackToCustomerHome;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Sample store'**
  String get uiDemoStore;

  /// Merchant preview label.
  ///
  /// In en, this message translates to:
  /// **'Sample offer options'**
  String get uiDemoOfferOptions;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get merchantSurplusNav;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get merchantSurplusResultsNav;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'Active (2)'**
  String get merchantSurplusActiveTab;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'Drafts (1)'**
  String get merchantSurplusDraftTab;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get merchantSurplusClosedTab;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'No saved drafts yet.'**
  String get merchantSurplusDraftEmpty;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'No closed offers yet'**
  String get merchantSurplusClosedEmpty;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'This merchant page is unavailable.'**
  String get merchantSurplusUnavailableNav;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'Cream-filled croissant'**
  String get merchantSurplusCroissant;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'Chocolate-filled bread'**
  String get merchantSurplusChocolateBread;

  /// Localized text for the merchant Surplus fixture, not live data.
  ///
  /// In en, this message translates to:
  /// **'{available} available · {reserved} reserved'**
  String merchantSurplusStock(int available, int reserved);

  /// Merchant orders preview label.
  ///
  /// In en, this message translates to:
  /// **'Store orders'**
  String get uiMerchantOrdersTitle;

  /// Merchant orders preview label.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get uiMerchantScanQr;

  /// Merchant orders preview label.
  ///
  /// In en, this message translates to:
  /// **'Store preview · all orders are samples'**
  String get uiMerchantOrdersDemo;

  /// Merchant orders preview label.
  ///
  /// In en, this message translates to:
  /// **'Sort: Earliest pickup deadline'**
  String get uiMerchantOrdersSort;

  /// Merchant orders preview label.
  ///
  /// In en, this message translates to:
  /// **'Mark ready for pickup'**
  String get uiMerchantReadyAction;

  /// Merchant orders preview label.
  ///
  /// In en, this message translates to:
  /// **'Sample order · sample buyer'**
  String get uiMerchantSampleBuyer;

  /// Merchant orders preview label.
  ///
  /// In en, this message translates to:
  /// **'Chat about sample order'**
  String get uiMerchantChatTooltip;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get merchantOrdersPreparingTab;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get merchantOrdersReadyTab;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get merchantOrdersCompletedTab;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'{label}, {count} orders'**
  String merchantOrdersTabCount(String label, int count);

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'No orders are ready for pickup yet.'**
  String get merchantOrdersReadyEmpty;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'No completed orders yet.'**
  String get merchantOrdersCompletedEmpty;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'{count} orders to prepare'**
  String merchantOrdersQueueAlert(int count);

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Earliest deadline: {time} WIB'**
  String merchantOrdersEarliest(String time);

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Pickup deadline: Before {time} WIB'**
  String merchantOrdersDeadline(String time);

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Cream-filled croissant'**
  String get merchantOrdersCroissant;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Chocolate-filled bread'**
  String get merchantOrdersChocolateBread;

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'{reference} • {buyer}'**
  String merchantOrdersBuyer(String reference, String buyer);

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'{product} × {quantity}'**
  String merchantOrdersProduct(int quantity, String product);

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'{amount} · Pay at store'**
  String merchantOrdersPayment(String amount);

  /// Text for the local merchant order queue, not real transactions.
  ///
  /// In en, this message translates to:
  /// **'Note: keep chilled for handoff'**
  String get merchantOrdersColdNote;

  /// Merchant offer editor preview: Title.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get merchantOfferTitle;

  /// Merchant offer editor preview: Preview.
  ///
  /// In en, this message translates to:
  /// **'Merchant preview · sample data'**
  String get merchantOfferPreview;

  /// Merchant offer editor preview: Merchant.
  ///
  /// In en, this message translates to:
  /// **'Toko Roti Sore in Medan'**
  String get merchantOfferMerchant;

  /// Merchant offer editor preview: Step.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 4 · Offer details'**
  String get merchantOfferStep;

  /// Merchant offer editor preview: ChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get merchantOfferChangePhoto;

  /// Merchant offer editor preview: PhotoHelp.
  ///
  /// In en, this message translates to:
  /// **'Food photo'**
  String get merchantOfferPhotoHelp;

  /// Merchant offer editor preview: Croissant.
  ///
  /// In en, this message translates to:
  /// **'Cream-filled croissant'**
  String get merchantOfferCroissant;

  /// Merchant offer editor preview: ChocolateBread.
  ///
  /// In en, this message translates to:
  /// **'Chocolate-filled bun'**
  String get merchantOfferChocolateBread;

  /// Merchant offer editor preview: SampleContents.
  ///
  /// In en, this message translates to:
  /// **'1 cream-filled croissant'**
  String get merchantOfferSampleContents;

  /// Merchant offer editor preview: FoodName.
  ///
  /// In en, this message translates to:
  /// **'Food name'**
  String get merchantOfferFoodName;

  /// Merchant offer editor preview: Category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get merchantOfferCategory;

  /// Merchant offer editor preview: Bakery.
  ///
  /// In en, this message translates to:
  /// **'Bread & pastries'**
  String get merchantOfferBakery;

  /// Merchant offer editor preview: Rice.
  ///
  /// In en, this message translates to:
  /// **'Rice dishes'**
  String get merchantOfferRice;

  /// Merchant offer editor preview: Snacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get merchantOfferSnacks;

  /// Merchant offer editor preview: OriginalPrice.
  ///
  /// In en, this message translates to:
  /// **'Original price'**
  String get merchantOfferOriginalPrice;

  /// Merchant offer editor preview: SurplusPrice.
  ///
  /// In en, this message translates to:
  /// **'Surplus price'**
  String get merchantOfferSurplusPrice;

  /// Merchant offer editor preview: Savings.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String merchantOfferSavings(int percent);

  /// Merchant offer editor preview: Packages.
  ///
  /// In en, this message translates to:
  /// **'Available packs'**
  String get merchantOfferPackages;

  /// Merchant offer editor preview: PackagesHelp.
  ///
  /// In en, this message translates to:
  /// **'Count only unreserved packages.'**
  String get merchantOfferPackagesHelp;

  /// Merchant offer editor preview: AddPack.
  ///
  /// In en, this message translates to:
  /// **'Add one pack'**
  String get merchantOfferAddPack;

  /// Merchant offer editor preview: RemovePack.
  ///
  /// In en, this message translates to:
  /// **'Remove one pack'**
  String get merchantOfferRemovePack;

  /// Merchant offer editor preview: Contents.
  ///
  /// In en, this message translates to:
  /// **'Contents per pack'**
  String get merchantOfferContents;

  /// Merchant offer editor preview: ContentsHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 1 croissant, 2 buns, etc.'**
  String get merchantOfferContentsHint;

  /// Merchant offer editor preview: SaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get merchantOfferSaveDraft;

  /// Draft saving is unavailable outside the normal merchant preview entry.
  ///
  /// In en, this message translates to:
  /// **'Saving is not available from this entry.'**
  String get merchantOfferSaveUnavailable;

  /// Merchant offer editor preview: Saved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved · {time}'**
  String merchantOfferSaved(String time);

  /// Merchant offer editor preview: LocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Drafts are kept only in the preview session.'**
  String get merchantOfferLocalOnly;

  /// Merchant offer editor preview: Next.
  ///
  /// In en, this message translates to:
  /// **'Continue to timing & storage'**
  String get merchantOfferNext;

  /// Merchant offer editor preview: NextUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Reopen the draft from Surplus.'**
  String get merchantOfferNextUnavailable;

  /// Merchant offer editor preview: Required.
  ///
  /// In en, this message translates to:
  /// **'Required.'**
  String get merchantOfferRequired;

  /// Merchant offer editor preview: PriceError.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive whole-rupiah price.'**
  String get merchantOfferPriceError;

  /// Merchant offer editor preview: DiscountError.
  ///
  /// In en, this message translates to:
  /// **'Surplus price must be below the original price.'**
  String get merchantOfferDiscountError;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'View sample report status'**
  String get uiOrderReportStatusEntry;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Report status'**
  String get uiOrderReportStatusTitle;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'#LP-DEMO-0241 · Order #PK-DEMO-1042'**
  String get uiOrderReportStatusIdentifiers;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Offline preview · not a real report'**
  String get uiOrderReportStatusDisclaimer;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Sample attachment'**
  String get uiOrderReportStatusPhoto;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get uiOrderReportStatusReviewed;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Example of a report received and being processed.'**
  String get uiOrderReportStatusReviewedHint;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Sample request'**
  String get uiOrderReportStatusRequest;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Refund request · Rp30,000'**
  String get uiOrderReportStatusRefund;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Decision pending'**
  String get uiOrderReportStatusPending;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'1 sample attachment'**
  String get uiOrderReportStatusSampleAttachment;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Have more information?'**
  String get uiOrderReportStatusMoreInfo;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Details and photos cannot be sent in the offline preview.'**
  String get uiOrderReportStatusNoUpload;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Add information'**
  String get uiOrderReportStatusAddInfo;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Live support is not connected in the offline preview.'**
  String get uiOrderReportStatusNoSupport;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get uiOrderReportStatusContact;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Illustration only. No photo was uploaded.'**
  String get uiOrderReportStatusPhotoDisclaimer;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Report received'**
  String get uiOrderReportStatusReceived;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 19:32 WIB'**
  String get uiOrderReportStatusReceivedTime;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Evidence under review'**
  String get uiOrderReportStatusEvidenceReview;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 19:40 WIB'**
  String get uiOrderReportStatusReviewTime;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'In this example, the details are reviewed with the store.'**
  String get uiOrderReportStatusReviewNote;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'Report decision'**
  String get uiOrderReportStatusDecision;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'There is no decision in this example yet.'**
  String get uiOrderReportStatusDecisionNote;

  /// Customer report status preview label.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get uiOrderReportStatusViewPhoto;

  /// No description provided for @reportStatusPreviewOptions.
  ///
  /// In en, this message translates to:
  /// **'Report status preview options'**
  String get reportStatusPreviewOptions;

  /// No description provided for @reportStatusNeedsInfo.
  ///
  /// In en, this message translates to:
  /// **'More information needed'**
  String get reportStatusNeedsInfo;

  /// No description provided for @reportStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Report closed'**
  String get reportStatusClosed;

  /// No description provided for @reportStatusClosedSample.
  ///
  /// In en, this message translates to:
  /// **'Report closed · example'**
  String get reportStatusClosedSample;

  /// No description provided for @reportStatusPhotoNeeded.
  ///
  /// In en, this message translates to:
  /// **'Packaging photo requested'**
  String get reportStatusPhotoNeeded;

  /// No description provided for @reportStatusPhotoRequest.
  ///
  /// In en, this message translates to:
  /// **'In this example, the store asks for a photo of the product label or packaging.'**
  String get reportStatusPhotoRequest;

  /// No description provided for @reportStatusReplyHint.
  ///
  /// In en, this message translates to:
  /// **'No photo? You can also preview replying without a photo.'**
  String get reportStatusReplyHint;

  /// No description provided for @reportStatusSampleRequest.
  ///
  /// In en, this message translates to:
  /// **'Example request'**
  String get reportStatusSampleRequest;

  /// No description provided for @reportStatusReplyWithoutPhoto.
  ///
  /// In en, this message translates to:
  /// **'Reply without a photo'**
  String get reportStatusReplyWithoutPhoto;

  /// No description provided for @reportStatusSampleReceivedAt.
  ///
  /// In en, this message translates to:
  /// **'Example time · 19:32 WIB'**
  String get reportStatusSampleReceivedAt;

  /// No description provided for @reportStatusInfoRequested.
  ///
  /// In en, this message translates to:
  /// **'Information requested'**
  String get reportStatusInfoRequested;

  /// No description provided for @reportStatusSampleRequestedAt.
  ///
  /// In en, this message translates to:
  /// **'Example time · 20:05 WIB'**
  String get reportStatusSampleRequestedAt;

  /// No description provided for @reportStatusRefundOutcome.
  ///
  /// In en, this message translates to:
  /// **'Refund received'**
  String get reportStatusRefundOutcome;

  /// No description provided for @reportStatusSampleConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Customer confirmation · example'**
  String get reportStatusSampleConfirmation;

  /// No description provided for @reportStatusAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get reportStatusAmount;

  /// No description provided for @reportStatusSampleAmount.
  ///
  /// In en, this message translates to:
  /// **'Rp30,000 · example'**
  String get reportStatusSampleAmount;

  /// No description provided for @reportStatusMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get reportStatusMethod;

  /// No description provided for @reportStatusSampleMethod.
  ///
  /// In en, this message translates to:
  /// **'Returned directly by the store · example'**
  String get reportStatusSampleMethod;

  /// No description provided for @reportStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get reportStatusConfirmed;

  /// No description provided for @reportStatusSampleDoneAt.
  ///
  /// In en, this message translates to:
  /// **'Example time · 20:20 WIB'**
  String get reportStatusSampleDoneAt;

  /// No description provided for @reportStatusStoreApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved by the store'**
  String get reportStatusStoreApproved;

  /// No description provided for @reportStatusSampleApprovalAt.
  ///
  /// In en, this message translates to:
  /// **'Example time · 18:00 WIB'**
  String get reportStatusSampleApprovalAt;

  /// No description provided for @reportStatusReceiptConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Receipt confirmed'**
  String get reportStatusReceiptConfirmed;

  /// No description provided for @reportStatusNoRefund.
  ///
  /// In en, this message translates to:
  /// **'This is only an example. No money was refunded.'**
  String get reportStatusNoRefund;

  /// No description provided for @reportStatusBackToOrder.
  ///
  /// In en, this message translates to:
  /// **'Back to order'**
  String get reportStatusBackToOrder;

  /// No description provided for @reportStatusStillAnIssue.
  ///
  /// In en, this message translates to:
  /// **'Still having an issue?'**
  String get reportStatusStillAnIssue;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Food information'**
  String get uiFoodInformationTitle;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'View food information'**
  String get uiFoodInformationOpen;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Ingredients, storage and handling details'**
  String get uiFoodInformationSubtitle;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Prepared'**
  String get uiFoodInformationPrepared;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Sample pickup time'**
  String get uiFoodInformationExamplePickup;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Offline preview · no store data connection'**
  String get uiFoodInformationOffline;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Ask the store (preview)'**
  String get uiFoodInformationAsk;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Store-provided consumption limit'**
  String get uiFoodInformationUseBy;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'No store-provided consumption limit in this preview.'**
  String get uiFoodInformationNoLimit;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Storage and handling'**
  String get uiFoodInformationStorage;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'At the store'**
  String get uiFoodInformationAtStore;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'After pickup'**
  String get uiFoodInformationAfterPickup;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Ingredients and allergens'**
  String get uiFoodInformationIngredients;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Main ingredients'**
  String get uiFoodInformationMainIngredients;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Allergens and cross-contact are unknown'**
  String get uiFoodInformationAllergenUnknown;

  /// Customer food information preview label.
  ///
  /// In en, this message translates to:
  /// **'Missing information does not mean allergen-free.'**
  String get uiFoodInformationNoAssumption;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Report a problem (preview)'**
  String get orderReportLink;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get orderReportTitle;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Sample order'**
  String get orderReportSampleOrder;

  /// Clearly fictional reference of the active order fixture.
  ///
  /// In en, this message translates to:
  /// **'Sample order · {reference}'**
  String orderReportSampleReference(String reference);

  /// Product title and the quantity displayed on the active order fixture.
  ///
  /// In en, this message translates to:
  /// **'Quantity {quantity} · {title}'**
  String orderReportQuantityTitle(int quantity, String title);

  /// Limit and local-only behavior on the normal report example attachment.
  ///
  /// In en, this message translates to:
  /// **'One sample illustration at most. No file is uploaded.'**
  String get orderReportAttachmentLimit;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Offline preview. Entries are not sent or saved.'**
  String get orderReportOffline;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Problem type'**
  String get orderReportIssue;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Food quality'**
  String get orderReportQuality;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Pickup problem'**
  String get orderReportPickup;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Choose a problem type.'**
  String get orderReportChooseIssue;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem'**
  String get orderReportDetails;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Describe the problem in at least {count} characters.'**
  String orderReportMinimum(int count);

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Supporting photo (optional)'**
  String get orderReportPhoto;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Sample illustration'**
  String get orderReportSamplePhoto;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Add a sample photo'**
  String get orderReportAddPhoto;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Remove the sample photo'**
  String get orderReportRemovePhoto;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Preferred resolution'**
  String get orderReportResolution;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Meal replacement'**
  String get orderReportReplacement;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get orderReportRefund;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Choose a preferred resolution.'**
  String get orderReportChooseResolution;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'No replacement or refund request is processed.'**
  String get orderReportResolutionNote;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'Check demo inputs'**
  String get orderReportCheck;

  /// Customer problem-report preview text.
  ///
  /// In en, this message translates to:
  /// **'The demo form is complete. No report was sent.'**
  String get orderReportChecked;

  /// No description provided for @orderReportDemoOptions.
  ///
  /// In en, this message translates to:
  /// **'Report simulation options'**
  String get orderReportDemoOptions;

  /// No description provided for @orderReportDemoNormal.
  ///
  /// In en, this message translates to:
  /// **'Standard form'**
  String get orderReportDemoNormal;

  /// No description provided for @orderReportDemoSendOption.
  ///
  /// In en, this message translates to:
  /// **'Simulate report submission'**
  String get orderReportDemoSendOption;

  /// No description provided for @orderReportDemoPhotoOption.
  ///
  /// In en, this message translates to:
  /// **'Simulate a photo upload failure'**
  String get orderReportDemoPhotoOption;

  /// No description provided for @orderReportDemoStart.
  ///
  /// In en, this message translates to:
  /// **'Simulate sending'**
  String get orderReportDemoStart;

  /// No description provided for @orderReportDemoSending.
  ///
  /// In en, this message translates to:
  /// **'Simulating submission…'**
  String get orderReportDemoSending;

  /// No description provided for @orderReportDemoProgressHint.
  ///
  /// In en, this message translates to:
  /// **'One moment. This simulation does not create a report number.'**
  String get orderReportDemoProgressHint;

  /// No description provided for @orderReportDemoSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Report not sent · simulation'**
  String get orderReportDemoSendFailed;

  /// No description provided for @orderReportDemoFailureRetains.
  ///
  /// In en, this message translates to:
  /// **'Your entries remain while this page is open.'**
  String get orderReportDemoFailureRetains;

  /// No description provided for @orderReportDemoRetryHint.
  ///
  /// In en, this message translates to:
  /// **'Retry the simulation without sending data.'**
  String get orderReportDemoRetryHint;

  /// No description provided for @orderReportDemoRetrySend.
  ///
  /// In en, this message translates to:
  /// **'Simulate sending again'**
  String get orderReportDemoRetrySend;

  /// No description provided for @orderReportDemoKeepDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get orderReportDemoKeepDraft;

  /// No description provided for @orderReportDemoDraftKept.
  ///
  /// In en, this message translates to:
  /// **'Your entries stay in this form until the page closes.'**
  String get orderReportDemoDraftKept;

  /// No description provided for @orderReportDemoPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'Photo upload failed · simulation'**
  String get orderReportDemoPhotoFailed;

  /// No description provided for @orderReportDemoRetryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get orderReportDemoRetryPhoto;

  /// No description provided for @orderReportDemoNoPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'No files were accessed. You can continue the simulation without a photo.'**
  String get orderReportDemoNoPhotoHint;

  /// No description provided for @orderReportDemoSendWithoutPhoto.
  ///
  /// In en, this message translates to:
  /// **'Simulate sending without a photo'**
  String get orderReportDemoSendWithoutPhoto;

  /// No description provided for @orderReportDemoPhotoReady.
  ///
  /// In en, this message translates to:
  /// **'The illustration is ready for the simulation. No photo was uploaded.'**
  String get orderReportDemoPhotoReady;

  /// No description provided for @orderReportDemoRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get orderReportDemoRemovePhoto;

  /// No description provided for @orderReportDemoOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline simulation. Entries stay only while this page is open.'**
  String get orderReportDemoOffline;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Food information examples'**
  String get foodPreviewMenu;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'This product · details unavailable'**
  String get foodPreviewMissing;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Populated example'**
  String get foodPreviewLoaded;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Loading example'**
  String get foodPreviewLoading;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Offline example'**
  String get foodPreviewOffline;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Demo · separate sample product'**
  String get foodPreviewDemo;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Loading food information…'**
  String get foodPreviewFetching;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Offline · sample copy at 17:40 WIB'**
  String get foodPreviewCached;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Saved information'**
  String get foodPreviewSaved;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Try reconnecting'**
  String get foodPreviewRetry;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Updates cannot be checked.'**
  String get foodPreviewStale;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Sample store update · 14 Dec, 17:40 WIB'**
  String get foodPreviewUpdated;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 21:00 WIB'**
  String get foodPreviewLimit;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'If kept chilled as directed by the sample store.'**
  String get foodPreviewCondition;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 14:00 WIB'**
  String get foodPreviewMade;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 18:00–20:00 WIB'**
  String get foodPreviewWindow;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Chilled (0–4°C)'**
  String get foodPreviewChilled;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Use a cooler bag and refrigerate promptly.'**
  String get foodPreviewCarry;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Keep the milk cream filling chilled.'**
  String get foodPreviewCream;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Wheat flour, milk, eggs, butter, sugar, yeast, milk cream.'**
  String get foodPreviewIngredients;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Contains wheat, milk and eggs.'**
  String get foodPreviewAllergens;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Cross-contact information unavailable.'**
  String get foodPreviewContact;

  /// Food information demo only. Fictional bakery example from the supplied UI reference.
  ///
  /// In en, this message translates to:
  /// **'Separate example. This store is offline.'**
  String get foodPreviewAsk;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Toko Roti Sore bakery'**
  String get foodDemoBakery;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'In Medan'**
  String get foodDemoCity;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Contains allergens'**
  String get foodDemoAllergyHeading;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Wheat'**
  String get foodDemoWheat;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get foodDemoMilk;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get foodDemoEggs;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get foodDemoIngredientsHeading;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Allergens'**
  String get foodDemoAllergensHeading;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Details will appear when loading finishes.'**
  String get foodDemoLoadingHint;

  /// Label in the separate fictional bakery information example.
  ///
  /// In en, this message translates to:
  /// **'Special handling'**
  String get foodDemoHandling;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Timing & storage'**
  String get merchantTimingTitle;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 4 · Timing & storage'**
  String get merchantTimingStep;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Store preview, not food-safety guidance. Save draft keeps the offer details and timing together for this session.'**
  String get merchantTimingNotice;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Preparation date and time'**
  String get merchantTimingPrepared;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Preparation date'**
  String get merchantTimingPreparedDate;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Preparation time'**
  String get merchantTimingPreparedTime;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Store\'s consumption deadline'**
  String get merchantTimingLimit;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Deadline date'**
  String get merchantTimingLimitDate;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Deadline time'**
  String get merchantTimingLimitTime;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Deadline is based on the stated storage conditions.'**
  String get merchantTimingCondition;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Same-day pickup · WIB'**
  String get merchantTimingPickup;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup on the preparation date.'**
  String get merchantTimingSameDay;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get merchantTimingPickupStart;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get merchantTimingPickupEnd;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Storage since preparation'**
  String get merchantTimingStorage;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Select a condition'**
  String get merchantTimingStorageSelect;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Chilled'**
  String get merchantTimingChilled;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Frozen'**
  String get merchantTimingFrozen;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Room temperature'**
  String get merchantTimingRoom;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Not known yet'**
  String get merchantTimingUnknown;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Store notes (optional)'**
  String get merchantTimingStoreNote;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Add your own instructions (optional)'**
  String get merchantTimingAfterPickup;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Enter pickup instructions (optional)'**
  String get merchantTimingCustomerNote;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Details and times saved.'**
  String get merchantTimingSaved;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Continue to ingredients & allergens'**
  String get merchantTimingNext;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Reopen the draft from Surplus.'**
  String get merchantTimingNextUnavailable;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Complete the date, time and storage fields.'**
  String get merchantTimingIncomplete;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'The deadline must be after preparation.'**
  String get merchantTimingLimitError;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup must end after it starts.'**
  String get merchantTimingPickupError;

  /// Merchant time and storage demo form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup must start at or after preparation and end before the store deadline.'**
  String get merchantTimingBoundsError;

  /// Inline error when pickup ends at or after the entered example limit.
  ///
  /// In en, this message translates to:
  /// **'Pickup must end before the store deadline.'**
  String get merchantTimingEndAfterLimit;

  /// Applies an earlier example pickup end on explicit tap, not food guidance.
  ///
  /// In en, this message translates to:
  /// **'Use {time} WIB (suggested)'**
  String merchantTimingUseSuggestedEnd(String time);

  /// Demo-only post-pickup note text, never checked or sent.
  ///
  /// In en, this message translates to:
  /// **'Sample text only · not food-safety guidance'**
  String get merchantTimingExampleInstructions;

  /// Demo-only post-pickup note text, never checked or sent.
  ///
  /// In en, this message translates to:
  /// **'Refrigerate promptly'**
  String get merchantTimingExampleRefrigerate;

  /// Demo-only post-pickup note text, never checked or sent.
  ///
  /// In en, this message translates to:
  /// **'Consume promptly'**
  String get merchantTimingExampleConsume;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Store options'**
  String get merchantFailureMenu;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Loading error'**
  String get merchantFailureEntry;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Back to list'**
  String get merchantFailureBack;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load offers'**
  String get merchantFailureTitle;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get merchantFailureDescription;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get merchantFailureRetry;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Open draft'**
  String get merchantFailureOpenDraft;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'No saved drafts.'**
  String get merchantFailureNoDraft;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get merchantFailureSupport;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Merchant support is not connected in this simulation.'**
  String get merchantFailureNoSupport;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get merchantFailureTabActive;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get merchantFailureTabDraft;

  /// Text for the explicitly simulated Surplus loading failure.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get merchantFailureTabClosed;

  /// Local wait announcement while the retry simulation restores the example list.
  ///
  /// In en, this message translates to:
  /// **'Retrying…'**
  String get merchantFailureRetrying;

  /// Opens the one offer draft explicitly saved in this app session.
  ///
  /// In en, this message translates to:
  /// **'Open draft (1)'**
  String get merchantFailureSavedDraft;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Store options'**
  String get merchantEmptyMenu;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Empty surplus'**
  String get merchantEmptyEntry;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Back to list'**
  String get merchantEmptyBack;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'No active offers'**
  String get merchantEmptyTitle;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Add food to get started.'**
  String get merchantEmptyNotice;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Prepare 3 things'**
  String get merchantEmptyChecklist;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Photo and description'**
  String get merchantEmptyPhoto;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Pickup time and consumption limit'**
  String get merchantEmptyTiming;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Surplus price and quantity'**
  String get merchantEmptyPriceQuantity;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get merchantEmptyAdd;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Resume draft (1)'**
  String get merchantEmptyResume;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'No saved drafts yet.'**
  String get merchantEmptyNoDraft;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Saving a new draft replaces the previous draft.'**
  String get merchantEmptyReplacementNote;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get merchantEmptyTabActive;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get merchantEmptyTabDraft;

  /// Merchant preview copy for the intentional empty Active state.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get merchantEmptyTabClosed;

  /// Draft tab when there is one saved app-session draft.
  ///
  /// In en, this message translates to:
  /// **'Drafts (1)'**
  String get merchantEmptyTabSaved;

  /// Warns that explicit save replaces a saved app-session draft.
  ///
  /// In en, this message translates to:
  /// **'New draft. Saving replaces your previous session draft.'**
  String get merchantEmptyEditorFresh;

  /// Accessible placeholder for an unselected sample illustration.
  ///
  /// In en, this message translates to:
  /// **'Choose a food photo'**
  String get merchantEmptyEditorMissingArtwork;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Copied Draft'**
  String get merchantCopyTitle;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Unpublished'**
  String get merchantCopyUnpublished;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'The name and prices cannot be changed here.'**
  String get merchantCopyNotice;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Copied to draft'**
  String get merchantCopyBanner;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup window ended'**
  String get merchantCopyClosedSample;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Offer again'**
  String get merchantCopyEntry;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get merchantCopyProductName;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Cream-filled croissant'**
  String get merchantCopySampleName;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Regular price'**
  String get merchantCopyNormalPrice;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Surplus price'**
  String get merchantCopyDiscountPrice;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'50% off'**
  String get merchantCopyDiscount;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Complete the new batch details'**
  String get merchantCopyBatch;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'New package count'**
  String get merchantCopyQuantity;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Prepared / cooked on'**
  String get merchantCopyPrepared;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Store\'s consumption deadline'**
  String get merchantCopyLimit;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup schedule · WIB'**
  String get merchantCopyPickup;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Preparation date'**
  String get merchantCopyPreparedDate;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Preparation time'**
  String get merchantCopyPreparedTime;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Deadline date'**
  String get merchantCopyLimitDate;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Deadline time'**
  String get merchantCopyLimitTime;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup start time'**
  String get merchantCopyPickupStart;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup end time'**
  String get merchantCopyPickupEnd;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get merchantCopyStart;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get merchantCopyEnd;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get merchantCopyChooseDate;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Choose time'**
  String get merchantCopyChooseTime;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup is on the preparation date.'**
  String get merchantCopyFresh;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get merchantCopySave;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Copied draft saved.'**
  String get merchantCopySaved;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive package count and batch dates and times.'**
  String get merchantCopyIncomplete;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'The deadline must be after preparation.'**
  String get merchantCopyLimitOrder;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'The end must be after the start.'**
  String get merchantCopyPickupOrder;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Pickup must begin at or after preparation and end before the consumption deadline.'**
  String get merchantCopyPickupBounds;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'No offer was published. This button is for preview only.'**
  String get merchantCopyUnavailable;

  /// Merchant copied draft preview form text.
  ///
  /// In en, this message translates to:
  /// **'Check draft'**
  String get merchantCopyCheck;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Check code'**
  String get uiMerchantVerificationAction;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Check pickup code'**
  String get uiMerchantVerificationEnterTitle;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Pickup Verification'**
  String get uiMerchantVerificationTitle;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Pickup status'**
  String get uiMerchantVerificationStatus;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Offline preview · sample orders and codes only'**
  String get uiMerchantVerificationDisclaimer;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Sample checks before handing over food'**
  String get uiMerchantVerificationHandoffIntro;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'This code was not found in the store demo.'**
  String get uiMerchantVerificationMismatch;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Enter a six-digit sample code.'**
  String get uiMerchantVerificationLength;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable in the demo'**
  String get uiMerchantVerificationCameraTitle;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'The camera is not accessed. Enter a sample code manually.'**
  String get uiMerchantVerificationCameraHelp;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Enter a sample pickup code.'**
  String get uiMerchantVerificationEnterInstruction;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Try 000000 for a match or 000001 for an uncertain status. Do not use customer codes.'**
  String get uiMerchantVerificationSampleCodes;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Preview QR scan'**
  String get uiMerchantVerificationQrPreview;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'6 digits'**
  String get uiMerchantVerificationSixDigits;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Check code'**
  String get uiMerchantVerificationCheck;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get uiMerchantVerificationRetry;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Code matches · Order #DEMO-VER-1042'**
  String get uiMerchantVerificationMatch;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Cold handling example'**
  String get uiMerchantVerificationKeepCold;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Sample store note, not food safety guidance.'**
  String get uiMerchantVerificationStoreNote;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Simulation only. Orders are not changed.'**
  String get uiMerchantVerificationSimulateOnly;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Simulate handoff'**
  String get uiMerchantVerificationConfirm;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Check another code'**
  String get uiMerchantVerificationOtherCode;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'The sample items and quantity match.'**
  String get uiMerchantVerificationFoodCheck;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'The sample payment has been received.'**
  String get uiMerchantVerificationPaymentCheck;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get uiMerchantVerificationVerificationCode;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Pickup window'**
  String get uiMerchantVerificationWindowLabel;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'18:00–19:00 WIB'**
  String get uiMerchantVerificationWindow;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'In-store payment'**
  String get uiMerchantVerificationAtStore;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Rp30,000 · unpaid'**
  String get uiMerchantVerificationUnpaid;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Nadia (sample)'**
  String get uiMerchantVerificationBuyer;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'2 packs · Cream-filled croissants'**
  String get uiMerchantVerificationItem;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup (sample)'**
  String get uiMerchantVerificationReady;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Pickup simulation completed'**
  String get uiMerchantVerificationSuccess;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Nadia received 2 packs in the simulation.'**
  String get uiMerchantVerificationSuccessBody;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'This only illustrates a surplus food handoff. No transaction was recorded.'**
  String get uiMerchantVerificationNoTransaction;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Back to queue'**
  String get uiMerchantVerificationReturn;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get uiMerchantVerificationViewDetails;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Cream-filled croissants'**
  String get uiMerchantVerificationProduct;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'2 packs'**
  String get uiMerchantVerificationPacks;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Sample confirmation time'**
  String get uiMerchantVerificationConfirmationTime;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 18:42 WIB'**
  String get uiMerchantVerificationConfirmationDate;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Sample order already picked up'**
  String get uiMerchantVerificationUsed;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'This sample code has already been used in this simulation.'**
  String get uiMerchantVerificationUsedHelp;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'View order details'**
  String get uiMerchantVerificationViewOrderDetails;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Pickup status uncertain'**
  String get uiMerchantVerificationUncertain;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Example of a lost connection. Check the status before retrying.'**
  String get uiMerchantVerificationUncertainHelp;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a sample status check'**
  String get uiMerchantVerificationPending;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Do not hand over the same order twice.'**
  String get uiMerchantVerificationDuplicateGuard;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Status checks are unavailable in the offline demo.'**
  String get uiMerchantVerificationStatusUnavailable;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get uiMerchantVerificationCheckStatus;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Store support is not connected in the offline demo.'**
  String get uiMerchantVerificationSupportUnavailable;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Store support'**
  String get uiMerchantVerificationStoreSupport;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Check all six digits of the sample code again.'**
  String get uiMerchantVerificationCorrection;

  /// No description provided for @sellerAvailable.
  ///
  /// In en, this message translates to:
  /// **'{count} packs available until 20:00 WIB'**
  String sellerAvailable(String count);

  /// No description provided for @sellerManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get sellerManage;

  /// No description provided for @sellerReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get sellerReceived;

  /// No description provided for @sellerStepThree.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 4'**
  String get sellerStepThree;

  /// No description provided for @sellerExpand.
  ///
  /// In en, this message translates to:
  /// **'Show details'**
  String get sellerExpand;

  /// No description provided for @sellerCollapse.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get sellerCollapse;

  /// No description provided for @sellerBuyerPreview.
  ///
  /// In en, this message translates to:
  /// **'Buyer preview'**
  String get sellerBuyerPreview;

  /// No description provided for @sellerOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original price'**
  String get sellerOriginal;

  /// No description provided for @sellerHandling.
  ///
  /// In en, this message translates to:
  /// **'Special handling'**
  String get sellerHandling;

  /// No description provided for @sellerOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get sellerOptional;

  /// No description provided for @sellerMainHint.
  ///
  /// In en, this message translates to:
  /// **'Enter main ingredients'**
  String get sellerMainHint;

  /// No description provided for @sellerReviewed.
  ///
  /// In en, this message translates to:
  /// **'Information reviewed by the store.'**
  String get sellerReviewed;

  /// No description provided for @sellerDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get sellerDate;

  /// No description provided for @sellerHour.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get sellerHour;

  /// No description provided for @sellerMade.
  ///
  /// In en, this message translates to:
  /// **'Prepared or cooked'**
  String get sellerMade;

  /// No description provided for @sellerLimit.
  ///
  /// In en, this message translates to:
  /// **'Store’s consume-by time'**
  String get sellerLimit;

  /// No description provided for @sellerSameDay.
  ///
  /// In en, this message translates to:
  /// **'Same-day pickup · WIB'**
  String get sellerSameDay;

  /// No description provided for @sellerNote.
  ///
  /// In en, this message translates to:
  /// **'Store note'**
  String get sellerNote;

  /// No description provided for @sellerInstructions.
  ///
  /// In en, this message translates to:
  /// **'Customer instructions'**
  String get sellerInstructions;

  /// No description provided for @sellerCopy.
  ///
  /// In en, this message translates to:
  /// **'Offer again'**
  String get sellerCopy;

  /// No description provided for @sellerCopyLock.
  ///
  /// In en, this message translates to:
  /// **'Copied draft · Name and prices cannot be changed here.'**
  String get sellerCopyLock;

  /// No description provided for @sellerNewQuantity.
  ///
  /// In en, this message translates to:
  /// **'New pack quantity'**
  String get sellerNewQuantity;

  /// No description provided for @sellerCopyTime.
  ///
  /// In en, this message translates to:
  /// **'The times and quantity apply only to this copy.'**
  String get sellerCopyTime;

  /// No description provided for @sellerCheckDraft.
  ///
  /// In en, this message translates to:
  /// **'Check draft'**
  String get sellerCheckDraft;

  /// Sample pickup queue with no real order data.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get merchantOrdersHandledTitle;

  /// Sample pickup queue with no real order data.
  ///
  /// In en, this message translates to:
  /// **'Sample packages picked up today: {count}.'**
  String merchantOrdersPickupTotal(int count);

  /// Sample pickup queue with no real order data.
  ///
  /// In en, this message translates to:
  /// **'View completed orders'**
  String get merchantOrdersViewCompleted;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'Camera help'**
  String get pickupSimulateDenied;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'Camera access denied'**
  String get pickupPermissionTitle;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access to scan a pickup code.'**
  String get pickupPermissionPrompt;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get pickupPermissionSettings;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'Camera access'**
  String get pickupPermissionDemoTitle;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'Use a pickup code to continue without the camera.'**
  String get pickupPermissionDemoBody;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'Or enter a code'**
  String get pickupPermissionOrCode;

  /// Local merchant pickup preview. No device settings or camera access.
  ///
  /// In en, this message translates to:
  /// **'You can use a code without a camera.'**
  String get pickupPermissionHint;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Enter a code without a camera'**
  String get uiMerchantVerificationManualFallback;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'This sample code cannot be used again.'**
  String get uiMerchantVerificationAlreadyUsed;

  /// Offline merchant pickup verification sample label.
  ///
  /// In en, this message translates to:
  /// **'Not paid (sample)'**
  String get uiMerchantVerificationUnpaidStatus;

  /// No description provided for @merchantDemoCashier.
  ///
  /// In en, this message translates to:
  /// **'Recorded by cashier'**
  String get merchantDemoCashier;

  /// Merchant offer review preview: Title.
  ///
  /// In en, this message translates to:
  /// **'Review offer'**
  String get merchantReviewTitle;

  /// Merchant offer review preview: Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Double-check the offer details in this draft.'**
  String get merchantReviewSubtitle;

  /// Merchant offer review preview: Draft.
  ///
  /// In en, this message translates to:
  /// **'Draft · Not visible to customers'**
  String get merchantReviewDraft;

  /// Merchant offer review preview: Packages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 pack in this draft} other{{count} packs in this draft}}'**
  String merchantReviewPackages(int count);

  /// Merchant offer review preview: Details.
  ///
  /// In en, this message translates to:
  /// **'Offer details'**
  String get merchantReviewDetails;

  /// Merchant offer review preview: Pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get merchantReviewPickup;

  /// Merchant offer review preview: Preparation.
  ///
  /// In en, this message translates to:
  /// **'Preparation time'**
  String get merchantReviewPreparation;

  /// Merchant offer review preview: ConsumeBy.
  ///
  /// In en, this message translates to:
  /// **'Store-provided consume-by time'**
  String get merchantReviewConsumeBy;

  /// Merchant offer review preview: Storage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get merchantReviewStorage;

  /// Merchant offer review preview: Allergens.
  ///
  /// In en, this message translates to:
  /// **'Ingredients & allergens'**
  String get merchantReviewAllergens;

  /// Merchant offer review preview: Missing.
  ///
  /// In en, this message translates to:
  /// **'Not entered'**
  String get merchantReviewMissing;

  /// Merchant offer review preview: PreviewNote.
  ///
  /// In en, this message translates to:
  /// **'Edit your draft in the editor before publishing.'**
  String get merchantReviewPreviewNote;

  /// Merchant offer review preview: Back.
  ///
  /// In en, this message translates to:
  /// **'Back to draft'**
  String get merchantReviewBack;

  /// Merchant offer review preview: Unavailable.
  ///
  /// In en, this message translates to:
  /// **'Open from the offer editor.'**
  String get merchantReviewUnavailable;

  /// Open a read-only preview of the current merchant Editor form.
  ///
  /// In en, this message translates to:
  /// **'Review draft'**
  String get merchantReviewOpen;

  /// No description provided for @closedSold.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get closedSold;

  /// No description provided for @closedZero.
  ///
  /// In en, this message translates to:
  /// **'0 left'**
  String get closedZero;

  /// Illustrative merchant preview count.
  ///
  /// In en, this message translates to:
  /// **'{count} store orders in preparation'**
  String closedQueue(int count);

  /// Illustrative merchant preview count.
  ///
  /// In en, this message translates to:
  /// **'View orders ({count})'**
  String closedOrderLink(int count);

  /// No description provided for @closedRepeatBread.
  ///
  /// In en, this message translates to:
  /// **'Offer bread again'**
  String get closedRepeatBread;

  /// No description provided for @closedEnd.
  ///
  /// In en, this message translates to:
  /// **'Ended at 20:00 WIB · 3 packs unsold'**
  String get closedEnd;

  /// No description provided for @closedLimit.
  ///
  /// In en, this message translates to:
  /// **'Store consumption deadline · 21:00 WIB'**
  String get closedLimit;

  /// No description provided for @closedTip.
  ///
  /// In en, this message translates to:
  /// **'The end of the pickup window closes the offer. Check the food’s condition again before making a new offer.'**
  String get closedTip;

  /// No description provided for @publishedEntry.
  ///
  /// In en, this message translates to:
  /// **'View offer'**
  String get publishedEntry;

  /// No description provided for @publishedTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer published'**
  String get publishedTitle;

  /// No description provided for @publishedNote.
  ///
  /// In en, this message translates to:
  /// **'This offer appears on the buyer home page.'**
  String get publishedNote;

  /// No description provided for @publishedReset.
  ///
  /// In en, this message translates to:
  /// **'Reset stock'**
  String get publishedReset;

  /// No description provided for @publishedStock.
  ///
  /// In en, this message translates to:
  /// **'Adjust remaining stock'**
  String get publishedStock;

  /// No description provided for @publishedLess.
  ///
  /// In en, this message translates to:
  /// **'Decrease stock'**
  String get publishedLess;

  /// No description provided for @publishedMore.
  ///
  /// In en, this message translates to:
  /// **'Increase stock'**
  String get publishedMore;

  /// No description provided for @publishedShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get publishedShare;

  /// No description provided for @publishedShareNote.
  ///
  /// In en, this message translates to:
  /// **'Share with customers'**
  String get publishedShareNote;

  /// No description provided for @publishedBuyer.
  ///
  /// In en, this message translates to:
  /// **'Preview buyer view'**
  String get publishedBuyer;

  /// Illustrative merchant preview count.
  ///
  /// In en, this message translates to:
  /// **'{count} packages available'**
  String publishedAvailable(int count);

  /// No description provided for @merchantReviewPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish offer'**
  String get merchantReviewPublish;

  /// No description provided for @merchantReviewChecked.
  ///
  /// In en, this message translates to:
  /// **'I checked the price, stock and food information.'**
  String get merchantReviewChecked;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Manage offer'**
  String get merchantManageTitle;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Toko Roti Sore · Medan (sample)'**
  String get merchantManageMerchant;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Store simulation · sample data and stock'**
  String get merchantManageDemo;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get merchantManageActive;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get merchantManagePaused;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Active offer'**
  String get merchantManageActiveTitle;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Offer paused'**
  String get merchantManagePausedTitle;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'This offer appears on the buyer home page.'**
  String get merchantManageActiveDescription;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'New orders are paused.'**
  String get merchantManagePausedDescription;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Dismiss notice'**
  String get merchantManageDismiss;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get merchantManageAvailable;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get merchantManageReserved;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Sample counts · stock cannot be changed here'**
  String get merchantManageSampleStats;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Offer details'**
  String get merchantManageDetails;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Pickup 18:00–20:00 WIB'**
  String get merchantManagePickup;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Store deadline · 14 Dec · 21:00 WIB'**
  String get merchantManageConsume;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Chilled (0–4°C)'**
  String get merchantManageStorage;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Pause offer'**
  String get merchantManagePause;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Resume offer'**
  String get merchantManageResume;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Pause offer?'**
  String get merchantManagePauseQuestion;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'New orders will be blocked until this offer resumes.'**
  String get merchantManagePauseExplanation;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Cancel (keep active)'**
  String get merchantManageCancel;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Back to surplus'**
  String get merchantManageBack;

  /// Localized label for the merchant offer management simulation.
  ///
  /// In en, this message translates to:
  /// **'Offer not found.'**
  String get merchantManageUnavailable;

  /// What stays unchanged when pausing an illustrative offer on the merchant preview.
  ///
  /// In en, this message translates to:
  /// **'{count} packages are reserved. Existing orders remain valid.'**
  String merchantManagePauseOrders(int count);

  /// What stays unchanged when pausing an illustrative offer on the merchant preview.
  ///
  /// In en, this message translates to:
  /// **'Pickup still ends at {deadline} WIB.'**
  String merchantManagePauseSchedule(String deadline);

  /// No description provided for @merchantManageCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get merchantManageCollected;

  /// No description provided for @merchantManageEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit offer'**
  String get merchantManageEdit;

  /// No description provided for @merchantManageEditHint.
  ///
  /// In en, this message translates to:
  /// **'This sample offer cannot be edited.'**
  String get merchantManageEditHint;

  /// No description provided for @merchantManageOrdersHint.
  ///
  /// In en, this message translates to:
  /// **'Sample orders are not linked to this offer.'**
  String get merchantManageOrdersHint;

  /// No description provided for @merchantManageHandling.
  ///
  /// In en, this message translates to:
  /// **'Carry in an insulated bag.'**
  String get merchantManageHandling;

  /// No description provided for @merchantManageOrders.
  ///
  /// In en, this message translates to:
  /// **'View orders ({count})'**
  String merchantManageOrders(int count);

  /// No description provided for @merchantManageMixed.
  ///
  /// In en, this message translates to:
  /// **'1 active · 1 paused'**
  String get merchantManageMixed;

  /// No description provided for @merchantManagePausedStock.
  ///
  /// In en, this message translates to:
  /// **'5 active packages · 3 paused'**
  String get merchantManagePausedStock;

  /// Merchant-only store setup preview: Title.
  ///
  /// In en, this message translates to:
  /// **'Set up shop'**
  String get merchantSetupTitle;

  /// Merchant-only store setup preview: Save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get merchantSetupSave;

  /// Merchant-only store setup preview: Intro.
  ///
  /// In en, this message translates to:
  /// **'Store setup preview. This does not change a shop account.'**
  String get merchantSetupIntro;

  /// Merchant-only store setup preview: StoreName.
  ///
  /// In en, this message translates to:
  /// **'Roti Sore Bakery'**
  String get merchantSetupStoreName;

  /// Merchant-only store setup preview: Region.
  ///
  /// In en, this message translates to:
  /// **'Medan, North Sumatra'**
  String get merchantSetupRegion;

  /// Merchant-only store setup preview: Progress.
  ///
  /// In en, this message translates to:
  /// **'{completed} of 3 sections complete'**
  String merchantSetupProgress(int completed);

  /// Merchant-only store setup preview: Profile.
  ///
  /// In en, this message translates to:
  /// **'Shop profile'**
  String get merchantSetupProfile;

  /// Merchant-only store setup preview: ProfileHelp.
  ///
  /// In en, this message translates to:
  /// **'Store name and contact'**
  String get merchantSetupProfileHelp;

  /// Merchant-only store setup preview: PickupLocation.
  ///
  /// In en, this message translates to:
  /// **'Pickup location'**
  String get merchantSetupPickupLocation;

  /// Merchant-only store setup preview: PickupLocationHelp.
  ///
  /// In en, this message translates to:
  /// **'Medan, North Sumatra'**
  String get merchantSetupPickupLocationHelp;

  /// Merchant-only store setup preview: Hours.
  ///
  /// In en, this message translates to:
  /// **'Pickup hours'**
  String get merchantSetupHours;

  /// Merchant-only store setup preview: Start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get merchantSetupStart;

  /// Merchant-only store setup preview: End.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get merchantSetupEnd;

  /// Merchant-only store setup preview: Zone.
  ///
  /// In en, this message translates to:
  /// **'Store time zone · WIB (UTC+7)'**
  String get merchantSetupZone;

  /// Merchant-only store setup preview: Directions.
  ///
  /// In en, this message translates to:
  /// **'Instructions for customers'**
  String get merchantSetupDirections;

  /// Merchant-only store setup preview: ExampleDirections.
  ///
  /// In en, this message translates to:
  /// **'Collect at the cashier. Give your order code.'**
  String get merchantSetupExampleDirections;

  /// Merchant-only store setup preview: LocalOnly.
  ///
  /// In en, this message translates to:
  /// **'These hours are kept only while the shop preview is open.'**
  String get merchantSetupLocalOnly;

  /// Merchant-only store setup preview: RangeError.
  ///
  /// In en, this message translates to:
  /// **'End time must be after start time on the same day.'**
  String get merchantSetupRangeError;

  /// Merchant-only store setup preview: Saved.
  ///
  /// In en, this message translates to:
  /// **'Store setup saved.'**
  String get merchantSetupSaved;

  /// Merchant-only store setup preview: SaveContinue.
  ///
  /// In en, this message translates to:
  /// **'Save and continue'**
  String get merchantSetupSaveContinue;

  /// Merchant-only store setup preview: Later.
  ///
  /// In en, this message translates to:
  /// **'Continue later'**
  String get merchantSetupLater;

  /// Message when the local store setup is opened without its session draft.
  ///
  /// In en, this message translates to:
  /// **'Open setup from the store page.'**
  String get merchantSetupSaveUnavailable;

  /// No description provided for @merchantSetupEditHelp.
  ///
  /// In en, this message translates to:
  /// **'Profile and location are examples. You can edit pickup hours and customer instructions.'**
  String get merchantSetupEditHelp;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Store results'**
  String get merchantResultsTitle;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Toko Roti Sore in Medan'**
  String get merchantResultsStore;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get merchantResultsStoreButton;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Store profile is unavailable in this preview.'**
  String get merchantResultsStoreUnavailable;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get merchantResultsDay;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get merchantResultsWeek;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get merchantResultsMonth;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get merchantResultsCustom;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Select date range'**
  String get merchantResultsPeriodExample;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Total revenue'**
  String get merchantResultsRevenue;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Packages sold'**
  String get merchantResultsPackages;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get merchantResultsSaved;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get merchantResultsUnavailable;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'No pickups in this period yet'**
  String get merchantResultsEmptyTitle;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Results will appear when pickup data is available.'**
  String get merchantResultsEmptyDescription;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'View active orders'**
  String get merchantResultsViewOrders;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Change period'**
  String get merchantResultsChangePeriod;

  /// Merchant results preview label.
  ///
  /// In en, this message translates to:
  /// **'Store preview: no measured transaction or impact data is available.'**
  String get merchantResultsDemoNotice;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Simulation data. These are not real store results.'**
  String get merchantResultsWeekDemo;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Period results'**
  String get merchantResultsWeekAchievements;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'surplus packages picked up'**
  String get merchantResultsWeekPicked;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'{collected} of {offered} packages picked up'**
  String merchantResultsWeekOffered(String collected, String offered);

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'{count} packages not picked up'**
  String merchantResultsWeekNotPicked(String count);

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Review offers'**
  String get merchantResultsWeekReviewOffers;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Packages picked up per day'**
  String get merchantResultsWeekDaily;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'{day}: {count} pickups'**
  String merchantResultsWeekDayValue(String day, String count);

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Pickup value'**
  String get merchantResultsWeekValue;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Pickup rate'**
  String get merchantResultsWeekRate;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Carbon impact'**
  String get merchantResultsWeekCarbon;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'Not calculated'**
  String get merchantResultsWeekNotCalculated;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'No verified weight data or calculation method.'**
  String get merchantResultsWeekCarbonExplanation;

  /// Merchant weekly result preview only, with synthetic data.
  ///
  /// In en, this message translates to:
  /// **'{start} through {end}'**
  String merchantResultsWeekRange(String start, String end);

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Ingredients & Allergens'**
  String get merchantIngredientsTitle;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 4 · Ingredients & allergens'**
  String get merchantIngredientsStep;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Merchant preview · Unverified sample entries'**
  String get merchantIngredientsNotice;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Main ingredients'**
  String get merchantIngredientsMain;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Enter the main ingredients'**
  String get merchantIngredientsMainHint;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Special ingredients & handling'**
  String get merchantIngredientsSpecial;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get merchantIngredientsSpecialHint;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Contains allergens'**
  String get merchantIngredientsAllergens;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Select all allergens (required).'**
  String get merchantIngredientsAllergenHint;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Wheat'**
  String get merchantIngredientsWheat;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get merchantIngredientsMilk;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Egg'**
  String get merchantIngredientsEgg;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Peanuts'**
  String get merchantIngredientsPeanut;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Soy'**
  String get merchantIngredientsSoy;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Seafood'**
  String get merchantIngredientsSeafood;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'No allergens listed'**
  String get merchantIngredientsNone;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Cross-contact'**
  String get merchantIngredientsCross;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Select status'**
  String get merchantIngredientsCrossSelect;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get merchantIngredientsCrossUnknown;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Possible'**
  String get merchantIngredientsCrossPossible;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'A blank selection does not mean allergen-free.'**
  String get merchantIngredientsAllergenCaution;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'I have reviewed this information.'**
  String get merchantIngredientsConfirmed;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Review offer'**
  String get merchantIngredientsNext;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Ingredient draft saved.'**
  String get merchantIngredientsSaved;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Enter the main ingredients first.'**
  String get merchantIngredientsRequired;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Select allergens or indicate that none are listed.'**
  String get merchantIngredientsAllergenRequired;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Confirm you have reviewed this information.'**
  String get merchantIngredientsReviewRequired;

  /// Merchant ingredients and allergens demo form text.
  ///
  /// In en, this message translates to:
  /// **'Offer review is unavailable from this page.'**
  String get merchantIngredientsNextUnavailable;

  /// No description provided for @merchantIngredientsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get merchantIngredientsClear;

  /// No description provided for @merchantIngredientsCrossHint.
  ///
  /// In en, this message translates to:
  /// **'Possible unintended allergen exposure'**
  String get merchantIngredientsCrossHint;

  /// No description provided for @merchantUsedTitle.
  ///
  /// In en, this message translates to:
  /// **'Code already used'**
  String get merchantUsedTitle;

  /// No description provided for @merchantUsedBody.
  ///
  /// In en, this message translates to:
  /// **'This order was already collected.'**
  String get merchantUsedBody;

  /// No description provided for @merchantUsedStatus.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get merchantUsedStatus;

  /// No description provided for @merchantUsedClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get merchantUsedClear;

  /// No description provided for @merchantUsedScan.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get merchantUsedScan;

  /// No description provided for @merchantCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check Code'**
  String get merchantCheckTitle;

  /// No description provided for @merchantModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Store mode'**
  String get merchantModeLabel;

  /// No description provided for @merchantFinalStep.
  ///
  /// In en, this message translates to:
  /// **'Step 4 of 4 · Check again'**
  String get merchantFinalStep;

  /// No description provided for @merchantFinalPreview.
  ///
  /// In en, this message translates to:
  /// **'Customer card preview'**
  String get merchantFinalPreview;

  /// No description provided for @merchantFinalDetails.
  ///
  /// In en, this message translates to:
  /// **'Details & stock'**
  String get merchantFinalDetails;

  /// No description provided for @merchantFinalTiming.
  ///
  /// In en, this message translates to:
  /// **'Pickup & storage'**
  String get merchantFinalTiming;

  /// No description provided for @merchantFinalSave.
  ///
  /// In en, this message translates to:
  /// **'Back to draft'**
  String get merchantFinalSave;

  /// No description provided for @merchantFinalPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish offer'**
  String get merchantFinalPublish;

  /// No description provided for @merchantFinalUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Store preview · Publishing is unavailable.'**
  String get merchantFinalUnavailable;

  /// No description provided for @merchantFinalEdit.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get merchantFinalEdit;

  /// No description provided for @merchantFinalPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get merchantFinalPickup;

  /// No description provided for @merchantFinalPrice.
  ///
  /// In en, this message translates to:
  /// **'Surplus'**
  String get merchantFinalPrice;

  /// No description provided for @merchantFinalNormal.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get merchantFinalNormal;

  /// No description provided for @merchantFinalStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get merchantFinalStock;

  /// Sample package quantity in final offer review.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 pack} other{{count} packs}}'**
  String merchantFinalPackages(int count);

  /// Sample package quantity in final offer review.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String merchantFinalRemaining(int count);

  /// No description provided for @uiWhoAreYouSigningInAs.
  ///
  /// In en, this message translates to:
  /// **'Who are you signing in as?'**
  String get uiWhoAreYouSigningInAs;

  /// No description provided for @uiWhichAccountWouldYouLike.
  ///
  /// In en, this message translates to:
  /// **'Which account would you like?'**
  String get uiWhichAccountWouldYouLike;

  /// No description provided for @uiChooseHowYouWantToUseTheApp.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to use the app.'**
  String get uiChooseHowYouWantToUseTheApp;

  /// No description provided for @uiChooseTheTypeOfAccountToCreate.
  ///
  /// In en, this message translates to:
  /// **'Choose the type of account to create.'**
  String get uiChooseTheTypeOfAccountToCreate;

  /// No description provided for @uiRememberMyChoiceOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Remember my choice on this device'**
  String get uiRememberMyChoiceOnThisDevice;

  /// No description provided for @uiBuyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get uiBuyer;

  /// No description provided for @uiStorePartner.
  ///
  /// In en, this message translates to:
  /// **'Store partner'**
  String get uiStorePartner;

  /// No description provided for @uiFindAndOrderFood.
  ///
  /// In en, this message translates to:
  /// **'Find and order food.'**
  String get uiFindAndOrderFood;

  /// No description provided for @uiManageStockAndOrders.
  ///
  /// In en, this message translates to:
  /// **'Manage stock and orders.'**
  String get uiManageStockAndOrders;

  /// No description provided for @uiSwitchRolesFromYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Switch roles from your profile.'**
  String get uiSwitchRolesFromYourProfile;

  /// No description provided for @uiChooseARoleThenEnterYourDetails.
  ///
  /// In en, this message translates to:
  /// **'Choose a role, then enter your details.'**
  String get uiChooseARoleThenEnterYourDetails;

  /// No description provided for @uiSwitchRoles.
  ///
  /// In en, this message translates to:
  /// **'Switch roles'**
  String get uiSwitchRoles;

  /// No description provided for @uiChooseAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Choose an account'**
  String get uiChooseAnAccount;

  /// No description provided for @uiChooseAnAccountToContinue.
  ///
  /// In en, this message translates to:
  /// **'Choose an account to continue.'**
  String get uiChooseAnAccountToContinue;

  /// No description provided for @uiBackToSignInOptions.
  ///
  /// In en, this message translates to:
  /// **'Back to sign-in options'**
  String get uiBackToSignInOptions;

  /// No description provided for @uiStoreName.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get uiStoreName;

  /// No description provided for @uiIncorrectCodeTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Incorrect code. Try again.'**
  String get uiIncorrectCodeTryAgain;

  /// No description provided for @uiVerificationCode5102.
  ///
  /// In en, this message translates to:
  /// **'Verification code: 5102'**
  String get uiVerificationCode5102;

  /// No description provided for @uiEmailAlreadyInUse.
  ///
  /// In en, this message translates to:
  /// **'Email already in use.'**
  String get uiEmailAlreadyInUse;

  /// No description provided for @uiNoFavoriteStores.
  ///
  /// In en, this message translates to:
  /// **'No favorite stores.'**
  String get uiNoFavoriteStores;

  /// No description provided for @uiNoFavoriteFoods.
  ///
  /// In en, this message translates to:
  /// **'No favorite foods.'**
  String get uiNoFavoriteFoods;

  /// No description provided for @uiFavoriteStore.
  ///
  /// In en, this message translates to:
  /// **'Favorite store'**
  String get uiFavoriteStore;

  /// No description provided for @uiThankYouForSavingFoodWithRaihanBakeryCake.
  ///
  /// In en, this message translates to:
  /// **'Thank you for saving food with Raihan Bakery & Cake.'**
  String get uiThankYouForSavingFoodWithRaihanBakeryCake;

  /// No description provided for @uiPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get uiPrivacy;

  /// No description provided for @uiDataInTheApp.
  ///
  /// In en, this message translates to:
  /// **'Data in the app'**
  String get uiDataInTheApp;

  /// No description provided for @uiHowYourDataIsUsed.
  ///
  /// In en, this message translates to:
  /// **'How your data is used'**
  String get uiHowYourDataIsUsed;

  /// No description provided for @uiAccountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account information'**
  String get uiAccountInformation;

  /// No description provided for @uiManageYourNamePhotoAndPhoneNumberInEdit.
  ///
  /// In en, this message translates to:
  /// **'Manage your name, photo and phone number in Edit profile.'**
  String get uiManageYourNamePhotoAndPhoneNumberInEdit;

  /// No description provided for @uiOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get uiOnThisDevice;

  /// No description provided for @uiThisDeviceCanRememberYourLanguageAndRole.
  ///
  /// In en, this message translates to:
  /// **'This device can remember your language and role.'**
  String get uiThisDeviceCanRememberYourLanguageAndRole;

  /// No description provided for @uiAccountSecurity.
  ///
  /// In en, this message translates to:
  /// **'Account security'**
  String get uiAccountSecurity;

  /// No description provided for @uiKeepYourPasswordAndVerificationCodesPrivate.
  ///
  /// In en, this message translates to:
  /// **'Keep your password and verification codes private.'**
  String get uiKeepYourPasswordAndVerificationCodesPrivate;

  /// No description provided for @uiTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get uiTermsOfUse;

  /// No description provided for @uiAboutTheService.
  ///
  /// In en, this message translates to:
  /// **'About the service'**
  String get uiAboutTheService;

  /// No description provided for @uiSummaryForUsers.
  ///
  /// In en, this message translates to:
  /// **'Summary for users'**
  String get uiSummaryForUsers;

  /// No description provided for @uiChooseBuyerOrStorePartnerToSuitYourNeeds.
  ///
  /// In en, this message translates to:
  /// **'Choose Buyer or Store partner to suit your needs.'**
  String get uiChooseBuyerOrStorePartnerToSuitYourNeeds;

  /// No description provided for @uiOrdersAndPayments.
  ///
  /// In en, this message translates to:
  /// **'Orders and payments'**
  String get uiOrdersAndPayments;

  /// No description provided for @uiCheckTheQuantityTotalPaymentMethodAndPickupDeadline.
  ///
  /// In en, this message translates to:
  /// **'Check the quantity, total, payment method and pickup deadline before ordering.'**
  String get uiCheckTheQuantityTotalPaymentMethodAndPickupDeadline;

  /// No description provided for @uiCheckTheIngredientsAllergensAndStorageInstructionsFromThe.
  ///
  /// In en, this message translates to:
  /// **'Check the ingredients, allergens and storage instructions from the store before ordering.'**
  String get uiCheckTheIngredientsAllergensAndStorageInstructionsFromThe;

  /// No description provided for @uiNoNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get uiNoNotificationsYet;

  /// No description provided for @uiOrderBeingPrepared.
  ///
  /// In en, this message translates to:
  /// **'Order being prepared'**
  String get uiOrderBeingPrepared;

  /// No description provided for @uiStoreContact.
  ///
  /// In en, this message translates to:
  /// **'Store contact'**
  String get uiStoreContact;

  /// No description provided for @uiNoOrdersToPrepare.
  ///
  /// In en, this message translates to:
  /// **'No orders to prepare.'**
  String get uiNoOrdersToPrepare;

  /// No description provided for @uiOrderChat.
  ///
  /// In en, this message translates to:
  /// **'Order chat'**
  String get uiOrderChat;

  /// No description provided for @uiEnterThe6DigitPickupCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit pickup code.'**
  String get uiEnterThe6DigitPickupCode;

  /// No description provided for @uiPickupCodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Pickup code not found.'**
  String get uiPickupCodeNotFound;

  /// No description provided for @uiThisOrderIsStillBeingPrepared.
  ///
  /// In en, this message translates to:
  /// **'This order is still being prepared.'**
  String get uiThisOrderIsStillBeingPrepared;

  /// No description provided for @uiVerifyPickup.
  ///
  /// In en, this message translates to:
  /// **'Verify pickup'**
  String get uiVerifyPickup;

  /// No description provided for @uiVerifyBeforeHandingOverFood.
  ///
  /// In en, this message translates to:
  /// **'Verify before handing over food'**
  String get uiVerifyBeforeHandingOverFood;

  /// No description provided for @uiScanCode.
  ///
  /// In en, this message translates to:
  /// **'Scan code'**
  String get uiScanCode;

  /// No description provided for @uiOrEnterTheBuyerSCode.
  ///
  /// In en, this message translates to:
  /// **'or enter the buyer\'s code'**
  String get uiOrEnterTheBuyerSCode;

  /// No description provided for @uiNoCodeReadyToScan.
  ///
  /// In en, this message translates to:
  /// **'No code ready to scan'**
  String get uiNoCodeReadyToScan;

  /// No description provided for @uiEnterTheBuyerSCodeManually.
  ///
  /// In en, this message translates to:
  /// **'Enter the buyer\'s code manually.'**
  String get uiEnterTheBuyerSCodeManually;

  /// No description provided for @uiCheckAllSixDigits.
  ///
  /// In en, this message translates to:
  /// **'Check all six digits.'**
  String get uiCheckAllSixDigits;

  /// No description provided for @uiCodeMatchedOrder.
  ///
  /// In en, this message translates to:
  /// **'Code matched · Order'**
  String get uiCodeMatchedOrder;

  /// No description provided for @uiReadyForPickup.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup'**
  String get uiReadyForPickup;

  /// No description provided for @uiQrisPayment.
  ///
  /// In en, this message translates to:
  /// **'QRIS payment'**
  String get uiQrisPayment;

  /// No description provided for @uiUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get uiUnpaid;

  /// No description provided for @uiTheFoodAndQuantityMatch.
  ///
  /// In en, this message translates to:
  /// **'The food and quantity match.'**
  String get uiTheFoodAndQuantityMatch;

  /// No description provided for @uiPaymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment received.'**
  String get uiPaymentReceived;

  /// No description provided for @uiConfirmHandoff.
  ///
  /// In en, this message translates to:
  /// **'Confirm handoff'**
  String get uiConfirmHandoff;

  /// No description provided for @uiPickupSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Pickup successful'**
  String get uiPickupSuccessful;

  /// No description provided for @uiReceivedBy.
  ///
  /// In en, this message translates to:
  /// **'received by'**
  String get uiReceivedBy;

  /// No description provided for @uiConfirmationTime.
  ///
  /// In en, this message translates to:
  /// **'Confirmation time'**
  String get uiConfirmationTime;

  /// No description provided for @uiOrderCompleteThePickupCodeHasBeenUsed.
  ///
  /// In en, this message translates to:
  /// **'Order complete. The pickup code has been used.'**
  String get uiOrderCompleteThePickupCodeHasBeenUsed;

  /// No description provided for @uiThisCodeCannotBeReused.
  ///
  /// In en, this message translates to:
  /// **'This code cannot be reused.'**
  String get uiThisCodeCannotBeReused;

  /// No description provided for @uiCheckTheStatusBeforeTryingAgain.
  ///
  /// In en, this message translates to:
  /// **'Check the status before trying again.'**
  String get uiCheckTheStatusBeforeTryingAgain;

  /// No description provided for @uiAwaitingStatusCheck.
  ///
  /// In en, this message translates to:
  /// **'Awaiting status check'**
  String get uiAwaitingStatusCheck;

  /// No description provided for @uiDraftDetailsAreComplete.
  ///
  /// In en, this message translates to:
  /// **'Draft details are complete.'**
  String get uiDraftDetailsAreComplete;

  /// No description provided for @uiThePricesStockAndFoodInformationAreCorrect.
  ///
  /// In en, this message translates to:
  /// **'The prices, stock and food information are correct.'**
  String get uiThePricesStockAndFoodInformationAreCorrect;

  /// No description provided for @uiCompleteCustomerInstructionsAndCrossContactInformation.
  ///
  /// In en, this message translates to:
  /// **'Complete customer instructions and cross-contact information.'**
  String get uiCompleteCustomerInstructionsAndCrossContactInformation;

  /// No description provided for @uiPleaseCheckTheOfferDetailsAgain.
  ///
  /// In en, this message translates to:
  /// **'Please check the offer details again.'**
  String get uiPleaseCheckTheOfferDetailsAgain;

  /// No description provided for @uiPleasePackSeparately.
  ///
  /// In en, this message translates to:
  /// **'Please pack separately.'**
  String get uiPleasePackSeparately;

  /// No description provided for @uiMakeSureYouCanArriveOnTime.
  ///
  /// In en, this message translates to:
  /// **'Make sure you can arrive on time.'**
  String get uiMakeSureYouCanArriveOnTime;

  /// No description provided for @uiPickupTermsLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup terms'**
  String get uiPickupTermsLabel;

  /// No description provided for @uiArriveBeforeThePickupDeadlineAndShowTheCashier.
  ///
  /// In en, this message translates to:
  /// **'Arrive before the pickup deadline and show the cashier your code.'**
  String get uiArriveBeforeThePickupDeadlineAndShowTheCashier;

  /// No description provided for @uiIAgreeToThePickupTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the pickup terms'**
  String get uiIAgreeToThePickupTerms;

  /// No description provided for @uiPaymentUnsuccessful.
  ///
  /// In en, this message translates to:
  /// **'Payment unsuccessful'**
  String get uiPaymentUnsuccessful;

  /// No description provided for @uiPaymentHasNotBeenProcessedOrConfirmedPleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Payment has not been processed or confirmed. Please try again.'**
  String get uiPaymentHasNotBeenProcessedOrConfirmedPleaseTry;

  /// No description provided for @uiChooseAPaymentMethodForThisOrder.
  ///
  /// In en, this message translates to:
  /// **'Choose a payment method for this order.'**
  String get uiChooseAPaymentMethodForThisOrder;

  /// No description provided for @uiUseQris.
  ///
  /// In en, this message translates to:
  /// **'Use QRIS'**
  String get uiUseQris;

  /// No description provided for @uiQrPayment.
  ///
  /// In en, this message translates to:
  /// **'QR payment'**
  String get uiQrPayment;

  /// No description provided for @uiCheckingPayment.
  ///
  /// In en, this message translates to:
  /// **'Checking payment'**
  String get uiCheckingPayment;

  /// No description provided for @uiOrderDetailsComplete.
  ///
  /// In en, this message translates to:
  /// **'Order details complete'**
  String get uiOrderDetailsComplete;

  /// No description provided for @uiCheckingPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Checking payment status'**
  String get uiCheckingPaymentStatus;

  /// No description provided for @uiAwaitingStoreConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Awaiting store confirmation'**
  String get uiAwaitingStoreConfirmation;

  /// No description provided for @uiPaymentReceipt.
  ///
  /// In en, this message translates to:
  /// **'Payment receipt'**
  String get uiPaymentReceipt;

  /// No description provided for @uiPaymentSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get uiPaymentSuccessful;

  /// No description provided for @uiTheStoreIsPreparingYourOrder.
  ///
  /// In en, this message translates to:
  /// **'The store is preparing your order.'**
  String get uiTheStoreIsPreparingYourOrder;

  /// No description provided for @uiShowTheCashierYourPickupCode.
  ///
  /// In en, this message translates to:
  /// **'Show the cashier your pickup code.'**
  String get uiShowTheCashierYourPickupCode;

  /// No description provided for @uiViewOrder.
  ///
  /// In en, this message translates to:
  /// **'View order'**
  String get uiViewOrder;

  /// No description provided for @uiTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get uiTime;

  /// No description provided for @uiPricePerPack.
  ///
  /// In en, this message translates to:
  /// **'Price per pack'**
  String get uiPricePerPack;

  /// No description provided for @uiNoMatchingOrders.
  ///
  /// In en, this message translates to:
  /// **'No matching orders.'**
  String get uiNoMatchingOrders;

  /// No description provided for @uiActiveOrders.
  ///
  /// In en, this message translates to:
  /// **'Active orders'**
  String get uiActiveOrders;

  /// No description provided for @uiSearchByProductOrStore.
  ///
  /// In en, this message translates to:
  /// **'Search by product or store'**
  String get uiSearchByProductOrStore;

  /// No description provided for @uiCancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get uiCancelOrder;

  /// No description provided for @uiCancelThisOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel this order?'**
  String get uiCancelThisOrder;

  /// No description provided for @uiShowThisCodeToTheCashier.
  ///
  /// In en, this message translates to:
  /// **'Show this code to the cashier.'**
  String get uiShowThisCodeToTheCashier;

  /// No description provided for @uiPickupDeadline.
  ///
  /// In en, this message translates to:
  /// **'Pickup deadline'**
  String get uiPickupDeadline;

  /// No description provided for @uiPickupTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup time'**
  String get uiPickupTimeLabel;

  /// No description provided for @uiSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Order subtotal'**
  String get uiSubtotal;

  /// No description provided for @uiPickUpBefore.
  ///
  /// In en, this message translates to:
  /// **'Pick up before'**
  String get uiPickUpBefore;

  /// No description provided for @uiReasonForCancellationChangeOfPlans.
  ///
  /// In en, this message translates to:
  /// **'Reason for cancellation: Change of plans'**
  String get uiReasonForCancellationChangeOfPlans;

  /// No description provided for @uiPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get uiPaid;

  /// No description provided for @uiViewReportStatus.
  ///
  /// In en, this message translates to:
  /// **'View report status'**
  String get uiViewReportStatus;

  /// No description provided for @uiShowCode.
  ///
  /// In en, this message translates to:
  /// **'Show code'**
  String get uiShowCode;

  /// No description provided for @uiAtTheCounterBefore.
  ///
  /// In en, this message translates to:
  /// **'at the counter before'**
  String get uiAtTheCounterBefore;

  /// No description provided for @uiCheckYourOrderStatusOrMessageTheStore.
  ///
  /// In en, this message translates to:
  /// **'Check your order status or message the store.'**
  String get uiCheckYourOrderStatusOrMessageTheStore;

  /// No description provided for @uiCheckThePickupAddressAndContactTheStore.
  ///
  /// In en, this message translates to:
  /// **'Check the pickup address and contact the store.'**
  String get uiCheckThePickupAddressAndContactTheStore;

  /// No description provided for @uiReportTheIssueAndIncludeYourOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Report the issue and include your order details.'**
  String get uiReportTheIssueAndIncludeYourOrderDetails;

  /// No description provided for @uiCheckYourTransactionHistoryBeforeTryingAgain.
  ///
  /// In en, this message translates to:
  /// **'Check your transaction history before trying again.'**
  String get uiCheckYourTransactionHistoryBeforeTryingAgain;

  /// No description provided for @ui26October2026.
  ///
  /// In en, this message translates to:
  /// **'26 October 2026'**
  String get ui26October2026;

  /// No description provided for @ui14December2026.
  ///
  /// In en, this message translates to:
  /// **'14 December 2026'**
  String get ui14December2026;

  /// No description provided for @ui14Dec20261915Wib.
  ///
  /// In en, this message translates to:
  /// **'14 Dec 2026 · 19:15 WIB'**
  String get ui14Dec20261915Wib;

  /// No description provided for @uiCollectedAt1948Wib.
  ///
  /// In en, this message translates to:
  /// **'Collected at 19:48 WIB'**
  String get uiCollectedAt1948Wib;

  /// No description provided for @uiReviewed.
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get uiReviewed;

  /// No description provided for @uiThanksForSavingFood.
  ///
  /// In en, this message translates to:
  /// **'Thanks for saving food.'**
  String get uiThanksForSavingFood;

  /// No description provided for @uiUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get uiUsed;

  /// No description provided for @uiReviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Review submitted'**
  String get uiReviewSubmitted;

  /// No description provided for @uiRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get uiRemovePhoto;

  /// No description provided for @uiPhotoReadyToAttach.
  ///
  /// In en, this message translates to:
  /// **'Photo ready to attach.'**
  String get uiPhotoReadyToAttach;

  /// No description provided for @uiAllFieldsAreComplete.
  ///
  /// In en, this message translates to:
  /// **'All fields are complete.'**
  String get uiAllFieldsAreComplete;

  /// No description provided for @uiPhotoOptional.
  ///
  /// In en, this message translates to:
  /// **'Photo · Optional'**
  String get uiPhotoOptional;

  /// No description provided for @uiIReceivedOnlyOneOfTheTwoPacks.
  ///
  /// In en, this message translates to:
  /// **'I received only one of the two packs.'**
  String get uiIReceivedOnlyOneOfTheTwoPacks;

  /// No description provided for @uiNoReportForThisOrder.
  ///
  /// In en, this message translates to:
  /// **'No report for this order.'**
  String get uiNoReportForThisOrder;

  /// No description provided for @uiConfirmReceipt.
  ///
  /// In en, this message translates to:
  /// **'Confirm receipt'**
  String get uiConfirmReceipt;

  /// No description provided for @uiHasTheStoreResolvedYourIssue.
  ///
  /// In en, this message translates to:
  /// **'Has the store resolved your issue?'**
  String get uiHasTheStoreResolvedYourIssue;

  /// No description provided for @uiConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get uiConfirm;

  /// No description provided for @uiAttachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get uiAttachment;

  /// No description provided for @uiReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get uiReply;

  /// No description provided for @uiCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get uiCancel;

  /// No description provided for @uiSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get uiSend;

  /// No description provided for @uiReportOptions.
  ///
  /// In en, this message translates to:
  /// **'Report options'**
  String get uiReportOptions;

  /// No description provided for @uiRequest.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get uiRequest;

  /// No description provided for @ui1Attachment.
  ///
  /// In en, this message translates to:
  /// **'1 attachment'**
  String get ui1Attachment;

  /// No description provided for @uiPhotoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Photo upload failed'**
  String get uiPhotoUploadFailed;

  /// No description provided for @uiYouCanContinueWithoutAPhoto.
  ///
  /// In en, this message translates to:
  /// **'You can continue without a photo.'**
  String get uiYouCanContinueWithoutAPhoto;

  /// No description provided for @uiReplacementReceived.
  ///
  /// In en, this message translates to:
  /// **'Replacement received'**
  String get uiReplacementReceived;

  /// No description provided for @uiCustomerConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Customer confirmation'**
  String get uiCustomerConfirmation;

  /// No description provided for @uiReturnedDirectlyByTheStore.
  ///
  /// In en, this message translates to:
  /// **'Returned directly by the store'**
  String get uiReturnedDirectlyByTheStore;

  /// No description provided for @uiUpToOnePhoto.
  ///
  /// In en, this message translates to:
  /// **'Up to one photo.'**
  String get uiUpToOnePhoto;

  /// No description provided for @uiPackagePhoto.
  ///
  /// In en, this message translates to:
  /// **'Package photo'**
  String get uiPackagePhoto;

  /// No description provided for @uiNoPhotoReplyWithTheNumberOfPacksReceived.
  ///
  /// In en, this message translates to:
  /// **'No photo? Reply with the number of packs received.'**
  String get uiNoPhotoReplyWithTheNumberOfPacksReceived;

  /// No description provided for @uiTheStoreRequestedAPhotoOfTheLabelOr.
  ///
  /// In en, this message translates to:
  /// **'The store requested a photo of the label or packaging.'**
  String get uiTheStoreRequestedAPhotoOfTheLabelOr;

  /// No description provided for @uiResendLabel.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get uiResendLabel;

  /// No description provided for @uiSendWithoutPhoto.
  ///
  /// In en, this message translates to:
  /// **'Send without photo'**
  String get uiSendWithoutPhoto;

  /// No description provided for @uiSubmitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get uiSubmitReport;

  /// No description provided for @uiPleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait.'**
  String get uiPleaseWait;

  /// No description provided for @uiCheckYourDetailsAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Check your details and try again.'**
  String get uiCheckYourDetailsAndTryAgain;

  /// No description provided for @uiCheckTheDetailsOfYourReport.
  ///
  /// In en, this message translates to:
  /// **'Check the details of your report.'**
  String get uiCheckTheDetailsOfYourReport;

  /// No description provided for @uiSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get uiSending;

  /// No description provided for @uiReportNotSent.
  ///
  /// In en, this message translates to:
  /// **'Report not sent'**
  String get uiReportNotSent;

  /// No description provided for @uiPendingSubmission.
  ///
  /// In en, this message translates to:
  /// **'Pending submission'**
  String get uiPendingSubmission;

  /// No description provided for @uiAttachmentIssue.
  ///
  /// In en, this message translates to:
  /// **'Attachment issue'**
  String get uiAttachmentIssue;

  /// No description provided for @uiDetailsAreBeingCheckedWithTheStore.
  ///
  /// In en, this message translates to:
  /// **'Details are being checked with the store.'**
  String get uiDetailsAreBeingCheckedWithTheStore;

  /// No description provided for @uiAwaitingTheStoreSDecision.
  ///
  /// In en, this message translates to:
  /// **'Awaiting the store’s decision.'**
  String get uiAwaitingTheStoreSDecision;

  /// No description provided for @uiPacks.
  ///
  /// In en, this message translates to:
  /// **'packs'**
  String get uiPacks;

  /// No description provided for @uiOutOf.
  ///
  /// In en, this message translates to:
  /// **'out of'**
  String get uiOutOf;

  /// No description provided for @uiStars.
  ///
  /// In en, this message translates to:
  /// **'stars'**
  String get uiStars;

  /// No description provided for @ui14Dec1955Wib.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 19:55 WIB'**
  String get ui14Dec1955Wib;

  /// No description provided for @ui14Dec1957Wib.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 19:57 WIB'**
  String get ui14Dec1957Wib;

  /// No description provided for @ui14Dec2005Wib.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 20:05 WIB'**
  String get ui14Dec2005Wib;

  /// No description provided for @ui14Dec2018Wib.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 20:18 WIB'**
  String get ui14Dec2018Wib;

  /// No description provided for @ui14Dec2020Wib.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · 20:20 WIB'**
  String get ui14Dec2020Wib;

  /// No description provided for @uiAllergens.
  ///
  /// In en, this message translates to:
  /// **'Allergens'**
  String get uiAllergens;

  /// No description provided for @uiPickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick up'**
  String get uiPickUp;

  /// No description provided for @uiPickUpToday.
  ///
  /// In en, this message translates to:
  /// **'Pick up today'**
  String get uiPickUpToday;

  /// No description provided for @uiPickUpBy.
  ///
  /// In en, this message translates to:
  /// **'Pick up by'**
  String get uiPickUpBy;

  /// No description provided for @uiAreaNotFound.
  ///
  /// In en, this message translates to:
  /// **'Area not found.'**
  String get uiAreaNotFound;

  /// No description provided for @uiResetFiltersLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get uiResetFiltersLabel;

  /// No description provided for @uiShareInChat.
  ///
  /// In en, this message translates to:
  /// **'Share in chat'**
  String get uiShareInChat;

  /// No description provided for @uiShareProduct.
  ///
  /// In en, this message translates to:
  /// **'Share product'**
  String get uiShareProduct;

  /// No description provided for @uiIngredientsAllergensStorage.
  ///
  /// In en, this message translates to:
  /// **'Ingredients, allergens & storage'**
  String get uiIngredientsAllergensStorage;

  /// No description provided for @uiOpenProfile.
  ///
  /// In en, this message translates to:
  /// **'Open profile'**
  String get uiOpenProfile;

  /// No description provided for @uiOpenNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get uiOpenNowLabel;

  /// No description provided for @uiFindAnArea.
  ///
  /// In en, this message translates to:
  /// **'Find an area'**
  String get uiFindAnArea;

  /// No description provided for @uiOrderNote.
  ///
  /// In en, this message translates to:
  /// **'Order note'**
  String get uiOrderNote;

  /// No description provided for @uiStoreChatNotFound.
  ///
  /// In en, this message translates to:
  /// **'Store chat not found.'**
  String get uiStoreChatNotFound;

  /// No description provided for @uiTryADifferentFoodKeyword.
  ///
  /// In en, this message translates to:
  /// **'Try a different food keyword.'**
  String get uiTryADifferentFoodKeyword;

  /// No description provided for @uiCustomerSupport.
  ///
  /// In en, this message translates to:
  /// **'Customer support'**
  String get uiCustomerSupport;

  /// No description provided for @uiProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get uiProductDetails;

  /// No description provided for @uiDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get uiDrafts;

  /// No description provided for @uiChooseEmoji.
  ///
  /// In en, this message translates to:
  /// **'Choose emoji'**
  String get uiChooseEmoji;

  /// No description provided for @uiMatchingResults.
  ///
  /// In en, this message translates to:
  /// **'Matching results'**
  String get uiMatchingResults;

  /// No description provided for @uiInformationFromTheStore.
  ///
  /// In en, this message translates to:
  /// **'Information from the store'**
  String get uiInformationFromTheStore;

  /// No description provided for @uiMaximumDistance.
  ///
  /// In en, this message translates to:
  /// **'Maximum distance'**
  String get uiMaximumDistance;

  /// No description provided for @uiIfRefrigeratedAsDirectedByTheStore.
  ///
  /// In en, this message translates to:
  /// **'If refrigerated as directed by the store.'**
  String get uiIfRefrigeratedAsDirectedByTheStore;

  /// No description provided for @uiNumberOfPacks.
  ///
  /// In en, this message translates to:
  /// **'Number of packs'**
  String get uiNumberOfPacks;

  /// No description provided for @uiReconnectToPublishTheOffer.
  ///
  /// In en, this message translates to:
  /// **'Reconnect to publish the offer.'**
  String get uiReconnectToPublishTheOffer;

  /// No description provided for @uiSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get uiSendMessage;

  /// No description provided for @uiDecreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get uiDecreaseQuantity;

  /// No description provided for @uiAttachOrder.
  ///
  /// In en, this message translates to:
  /// **'Attach order'**
  String get uiAttachOrder;

  /// No description provided for @uiAttachProduct.
  ///
  /// In en, this message translates to:
  /// **'Attach product'**
  String get uiAttachProduct;

  /// No description provided for @uiViewOrderCode.
  ///
  /// In en, this message translates to:
  /// **'View order code →'**
  String get uiViewOrderCode;

  /// No description provided for @uiMyLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get uiMyLocationLabel;

  /// No description provided for @uiMin.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get uiMin;

  /// No description provided for @uiNameEmailCom.
  ///
  /// In en, this message translates to:
  /// **'name@email.com'**
  String get uiNameEmailCom;

  /// No description provided for @uiConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get uiConnected;

  /// No description provided for @uiOfferOptions.
  ///
  /// In en, this message translates to:
  /// **'Offer options'**
  String get uiOfferOptions;

  /// No description provided for @uiPopularSearches.
  ///
  /// In en, this message translates to:
  /// **'Popular searches'**
  String get uiPopularSearches;

  /// No description provided for @uiPickupNotFound.
  ///
  /// In en, this message translates to:
  /// **'Pickup not found.'**
  String get uiPickupNotFound;

  /// No description provided for @uiRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get uiRefund;

  /// No description provided for @uiFoodReplacement.
  ///
  /// In en, this message translates to:
  /// **'Food replacement'**
  String get uiFoodReplacement;

  /// No description provided for @uiMyOrders.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get uiMyOrders;

  /// No description provided for @uiOrderNotFound.
  ///
  /// In en, this message translates to:
  /// **'Order not found.'**
  String get uiOrderNotFound;

  /// No description provided for @uiActiveProducts.
  ///
  /// In en, this message translates to:
  /// **'active products'**
  String get uiActiveProducts;

  /// No description provided for @uiQrisPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'QRIS payment'**
  String get uiQrisPaymentLabel;

  /// No description provided for @uiGarlicButterAndCheeseToast.
  ///
  /// In en, this message translates to:
  /// **'Garlic butter and cheese toast'**
  String get uiGarlicButterAndCheeseToast;

  /// No description provided for @uiGreatBreadAndQuickPickup.
  ///
  /// In en, this message translates to:
  /// **'Great bread and quick pickup.'**
  String get uiGreatBreadAndQuickPickup;

  /// No description provided for @uiSoldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get uiSoldOut;

  /// No description provided for @uiIncreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get uiIncreaseQuantity;

  /// No description provided for @uiAddProductToCart.
  ///
  /// In en, this message translates to:
  /// **'Add product to cart'**
  String get uiAddProductToCart;

  /// No description provided for @uiAskTheStore.
  ///
  /// In en, this message translates to:
  /// **'Ask the store'**
  String get uiAskTheStore;

  /// No description provided for @uiAskTheShop.
  ///
  /// In en, this message translates to:
  /// **'Ask the shop'**
  String get uiAskTheShop;

  /// No description provided for @uiNoMatchingConversations.
  ///
  /// In en, this message translates to:
  /// **'No matching conversations.'**
  String get uiNoMatchingConversations;

  /// No description provided for @uiNoMatchingStores.
  ///
  /// In en, this message translates to:
  /// **'No matching stores.'**
  String get uiNoMatchingStores;

  /// No description provided for @uiTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get uiTotalAmount;

  /// No description provided for @uiShowYourOrderCodeAtTheCounter.
  ///
  /// In en, this message translates to:
  /// **'Show your order code at the counter.'**
  String get uiShowYourOrderCodeAtTheCounter;

  /// No description provided for @uiReviewNotFound.
  ///
  /// In en, this message translates to:
  /// **'Review not found.'**
  String get uiReviewNotFound;

  /// No description provided for @uiSortByLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get uiSortByLabel;

  /// No description provided for @uiVincent5Stars.
  ///
  /// In en, this message translates to:
  /// **'Vincent · 5 stars'**
  String get uiVincent5Stars;

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'Results for “{arg0}”'**
  String uiResultsForArg0(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'Show {arg0} offers'**
  String uiShowArg0Offers(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'{arg0} offers'**
  String uiArg0Offers(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'{arg0} packs left'**
  String uiArg0PacksLeft(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'{arg0} stores'**
  String uiArg0Stores(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'Pick up {arg0}'**
  String uiPickUpArg0(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'{arg0} reviews'**
  String uiArg0Reviews(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'{arg0} packs · {arg1}'**
  String uiArg0PacksArg1(String arg0, String arg1);

  /// No description provided for @uiNearby.
  ///
  /// In en, this message translates to:
  /// **'Nearby'**
  String get uiNearby;

  /// No description provided for @uiAddToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get uiAddToFavorites;

  /// No description provided for @uiRemoveFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get uiRemoveFromFavorites;

  /// No description provided for @uiOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get uiOpen;

  /// No description provided for @uiCopyFailedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Copy failed. Try again.'**
  String get uiCopyFailedTryAgain;

  /// No description provided for @uiProductInformationCopied.
  ///
  /// In en, this message translates to:
  /// **'Product information copied.'**
  String get uiProductInformationCopied;

  /// No description provided for @uiStoreNameCopied.
  ///
  /// In en, this message translates to:
  /// **'Store name copied.'**
  String get uiStoreNameCopied;

  /// No description provided for @uiProductAddedToCart.
  ///
  /// In en, this message translates to:
  /// **'Product added to cart.'**
  String get uiProductAddedToCart;

  /// No description provided for @uiCartQuantityLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Cart quantity limit reached.'**
  String get uiCartQuantityLimitReached;

  /// No description provided for @uiQuantityExceedsAvailableStock.
  ///
  /// In en, this message translates to:
  /// **'Quantity exceeds available stock.'**
  String get uiQuantityExceedsAvailableStock;

  /// No description provided for @uiHiYourOrderIsReady.
  ///
  /// In en, this message translates to:
  /// **'Hi! Your order is ready.'**
  String get uiHiYourOrderIsReady;

  /// No description provided for @uiIVeArrived.
  ///
  /// In en, this message translates to:
  /// **'I\'ve arrived.'**
  String get uiIVeArrived;

  /// No description provided for @uiPleaseShowYourOrderCodeAtTheCounter.
  ///
  /// In en, this message translates to:
  /// **'Please show your order code at the counter.'**
  String get uiPleaseShowYourOrderCodeAtTheCounter;

  /// No description provided for @uiHiAnyQuestionsAboutThisProduct.
  ///
  /// In en, this message translates to:
  /// **'Hi! Any questions about this product?'**
  String get uiHiAnyQuestionsAboutThisProduct;

  /// No description provided for @uiThankYouWeLlCheckOnThat.
  ///
  /// In en, this message translates to:
  /// **'Thank you. We’ll check on that.'**
  String get uiThankYouWeLlCheckOnThat;

  /// No description provided for @uiIsThisCroissantPreparedInAnAreaThatAlso.
  ///
  /// In en, this message translates to:
  /// **'Is this croissant prepared in an area that also handles nuts?'**
  String get uiIsThisCroissantPreparedInAnAreaThatAlso;

  /// No description provided for @uiIsThisProductPreparedInAnAreaThatAlso.
  ///
  /// In en, this message translates to:
  /// **'Is this product prepared in an area that also handles nuts?'**
  String get uiIsThisProductPreparedInAnAreaThatAlso;

  /// No description provided for @uiCrossContactIsPossible.
  ///
  /// In en, this message translates to:
  /// **'Cross-contact is possible.'**
  String get uiCrossContactIsPossible;

  /// No description provided for @uiWheatMilkEggs.
  ///
  /// In en, this message translates to:
  /// **'Wheat, milk, eggs'**
  String get uiWheatMilkEggs;

  /// No description provided for @uiInASealedPackage.
  ///
  /// In en, this message translates to:
  /// **'In a sealed package'**
  String get uiInASealedPackage;

  /// No description provided for @uiFollowTheInstructionsOnTheStoreSPackaging.
  ///
  /// In en, this message translates to:
  /// **'Follow the instructions on the store’s packaging.'**
  String get uiFollowTheInstructionsOnTheStoreSPackaging;

  /// No description provided for @uiHiHowCanWeHelpWithYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Hi! How can we help with your order?'**
  String get uiHiHowCanWeHelpWithYourOrder;

  /// No description provided for @uiIMAtTheStoreButTheOrderIsn.
  ///
  /// In en, this message translates to:
  /// **'I’m at the store, but the order isn’t ready.'**
  String get uiIMAtTheStoreButTheOrderIsn;

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'Pickup location: {arg0}'**
  String uiPickupLocationArg0(String arg0);

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'Pick up by {arg0}'**
  String uiPickUpByArg0(String arg0);

  /// No description provided for @uiProducts.
  ///
  /// In en, this message translates to:
  /// **'products'**
  String get uiProducts;

  /// No description provided for @ui2Products.
  ///
  /// In en, this message translates to:
  /// **'2 products'**
  String get ui2Products;

  /// No description provided for @ui1Product.
  ///
  /// In en, this message translates to:
  /// **'1 product'**
  String get ui1Product;

  /// No description provided for @uiPickUp19302030.
  ///
  /// In en, this message translates to:
  /// **'Pick up 19:30–20:30'**
  String get uiPickUp19302030;

  /// No description provided for @uiLimitOf10PerSelectionChangeTheQuantityIn.
  ///
  /// In en, this message translates to:
  /// **'Limit of 10 per selection. Change the quantity in your cart.'**
  String get uiLimitOf10PerSelectionChangeTheQuantityIn;

  /// No description provided for @uiChicken.
  ///
  /// In en, this message translates to:
  /// **'Chicken'**
  String get uiChicken;

  /// No description provided for @uiBread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get uiBread;

  /// No description provided for @uiSotoSoup.
  ///
  /// In en, this message translates to:
  /// **'Soto soup'**
  String get uiSotoSoup;

  /// Difference between the original and offer price per pack.
  ///
  /// In en, this message translates to:
  /// **'Save {amount} per pack'**
  String merchantOfferSavingsAmount(String amount);

  /// No description provided for @uiMawarCoconutBunsPackOf5.
  ///
  /// In en, this message translates to:
  /// **'Mawar Coconut Buns (Pack of 5)'**
  String get uiMawarCoconutBunsPackOf5;

  /// No description provided for @ui1PackMissing.
  ///
  /// In en, this message translates to:
  /// **'1 pack missing'**
  String get ui1PackMissing;

  /// No description provided for @uiWheatMilk.
  ///
  /// In en, this message translates to:
  /// **'Wheat, milk'**
  String get uiWheatMilk;

  /// No description provided for @uiWheatEgg.
  ///
  /// In en, this message translates to:
  /// **'Wheat, egg'**
  String get uiWheatEgg;

  /// No description provided for @uiSoy.
  ///
  /// In en, this message translates to:
  /// **'Soy'**
  String get uiSoy;

  /// No description provided for @uiWheatFlourMilkEggsButterSugarYeastCream.
  ///
  /// In en, this message translates to:
  /// **'Wheat flour, milk, eggs, butter, sugar, yeast, cream.'**
  String get uiWheatFlourMilkEggsButterSugarYeastCream;

  /// No description provided for @uiWheatFlourMilkEggsButterSugarChocolate.
  ///
  /// In en, this message translates to:
  /// **'Wheat flour, milk, eggs, butter, sugar, chocolate.'**
  String get uiWheatFlourMilkEggsButterSugarChocolate;

  /// No description provided for @uiWheatFlourCoconutMilkEggsSugar.
  ///
  /// In en, this message translates to:
  /// **'Wheat flour, coconut, milk, eggs, sugar.'**
  String get uiWheatFlourCoconutMilkEggsSugar;

  /// No description provided for @uiWheatFlourGarlicCheeseButter.
  ///
  /// In en, this message translates to:
  /// **'Wheat flour, garlic, cheese, butter.'**
  String get uiWheatFlourGarlicCheeseButter;

  /// No description provided for @uiWheatFlourEggsChickenFlossMilk.
  ///
  /// In en, this message translates to:
  /// **'Wheat flour, eggs, chicken floss, milk.'**
  String get uiWheatFlourEggsChickenFlossMilk;

  /// No description provided for @uiRiceOffalSotoBrothSoySauce.
  ///
  /// In en, this message translates to:
  /// **'Rice, offal, soto broth, soy sauce.'**
  String get uiRiceOffalSotoBrothSoySauce;

  /// No description provided for @uiChickenWheatFlourEggs.
  ///
  /// In en, this message translates to:
  /// **'Chicken, wheat flour, eggs.'**
  String get uiChickenWheatFlourEggs;

  /// No description provided for @uiRiceChickenBeefCoconutMilkSoySauce.
  ///
  /// In en, this message translates to:
  /// **'Rice, chicken, beef, coconut milk, soy sauce.'**
  String get uiRiceChickenBeefCoconutMilkSoySauce;

  /// No description provided for @uiUseACoolerBagAndRefrigeratePromptly.
  ///
  /// In en, this message translates to:
  /// **'Use a cooler bag and refrigerate promptly.'**
  String get uiUseACoolerBagAndRefrigeratePromptly;

  /// No description provided for @uiKeepTheCreamFillingChilled.
  ///
  /// In en, this message translates to:
  /// **'Keep the cream filling chilled.'**
  String get uiKeepTheCreamFillingChilled;

  /// No description provided for @uiChilled04C.
  ///
  /// In en, this message translates to:
  /// **'Chilled (0–4°C)'**
  String get uiChilled04C;

  /// No description provided for @uiChocolateBread.
  ///
  /// In en, this message translates to:
  /// **'Chocolate bread'**
  String get uiChocolateBread;

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'14 Dec · {arg0} WIB'**
  String ui14DecArg0Wib(String arg0);

  /// No description provided for @buyerOrderLabel.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get buyerOrderLabel;

  /// No description provided for @merchantSetupFill.
  ///
  /// In en, this message translates to:
  /// **'Fill in'**
  String get merchantSetupFill;

  /// No description provided for @merchantSetupLocationPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose a pickup location'**
  String get merchantSetupLocationPrompt;

  /// No description provided for @merchantSetupProfilePrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter store name and contact details'**
  String get merchantSetupProfilePrompt;

  /// No description provided for @uiBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get uiBankTransfer;

  /// No description provided for @uiSelectThisPayment.
  ///
  /// In en, this message translates to:
  /// **'Use this method'**
  String get uiSelectThisPayment;

  /// No description provided for @uiConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get uiConfirmCancel;

  /// No description provided for @uiNoActiveOrders.
  ///
  /// In en, this message translates to:
  /// **'No active orders yet'**
  String get uiNoActiveOrders;

  /// No description provided for @uiActiveOrdersHint.
  ///
  /// In en, this message translates to:
  /// **'Orders in progress will appear here.'**
  String get uiActiveOrdersHint;

  /// No description provided for @uiNoCompletedOrders.
  ///
  /// In en, this message translates to:
  /// **'No completed orders yet.'**
  String get uiNoCompletedOrders;

  /// No description provided for @uiNoChats.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get uiNoChats;

  /// No description provided for @uiChatsHint.
  ///
  /// In en, this message translates to:
  /// **'Open a product and select Ask the store.'**
  String get uiChatsHint;

  /// No description provided for @uiReadAllChats.
  ///
  /// In en, this message translates to:
  /// **'You’re all caught up.'**
  String get uiReadAllChats;

  /// No description provided for @uiFindFood.
  ///
  /// In en, this message translates to:
  /// **'Find food'**
  String get uiFindFood;

  /// No description provided for @uiHandoffHint.
  ///
  /// In en, this message translates to:
  /// **'Your order is complete once the store checks your code and hands it over.'**
  String get uiHandoffHint;

  /// No description provided for @welcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Save More with\nSurplus Food'**
  String get welcomeHeadline;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose good food from nearby stores.\nPick it up at the scheduled time.'**
  String get welcomeDescription;

  /// No description provided for @welcomeRegisterNow.
  ///
  /// In en, this message translates to:
  /// **'Register Now'**
  String get welcomeRegisterNow;

  /// No description provided for @welcomeExploreStores.
  ///
  /// In en, this message translates to:
  /// **'Skip to explore stores'**
  String get welcomeExploreStores;

  /// Localized text with values supplied by the current screen.
  ///
  /// In en, this message translates to:
  /// **'Distance ≤ {arg0}'**
  String uiDistanceUpTo(String arg0);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
