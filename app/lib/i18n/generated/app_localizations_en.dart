// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navOrders => 'Orders';

  @override
  String get navChat => 'Chat';

  @override
  String get navMap => 'Map';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get backToProfile => 'Back to my profile';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsDemo =>
      'Notification settings are for demonstration only and are not saved.';

  @override
  String get accountTitle => 'Account';

  @override
  String get changePassword => 'Change password';

  @override
  String get languageLabel => 'Language';

  @override
  String get aboutPanganKita => 'About PanganKita';

  @override
  String get terms => 'Terms & Conditions';

  @override
  String get privacy => 'Privacy Policy';

  @override
  String get helpCenter => 'Help Center';

  @override
  String get settingsFooter => 'PanganKita • Demo settings';

  @override
  String get ordersUpdate => 'Order updates';

  @override
  String get ordersUpdateDescription =>
      'Receive updates about your order status.';

  @override
  String get merchantMessages => 'Messages from stores';

  @override
  String get merchantMessagesDescription =>
      'Receive messages from your selected stores.';

  @override
  String get promotions => 'Promotions & offers';

  @override
  String get promotionsDescription =>
      'Get updates about promotions, discounts and special offers.';

  @override
  String get languageIndonesian => 'Bahasa Indonesia';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageChinese => 'Simplified Chinese';

  @override
  String get uiExampleOrderUnavailable => 'Example order unavailable.';

  @override
  String get uiExampleMerchantChatUnavailable =>
      'Example merchant chat unavailable.';

  @override
  String get uiExamplePickupUnavailable => 'Example pickup unavailable.';

  @override
  String get uiExampleReviewUnavailable => 'Example review unavailable.';

  @override
  String get uiMandalaByPassMedanSampleLocation =>
      'Mandala by Pass, Medan · sample location';

  @override
  String uiValueSampleFoodItemsFound(String arg0) {
    return '$arg0 sample food items found';
  }

  @override
  String get uiFilter => 'Filter';

  @override
  String get uiDistanceUnavailable => 'Distance unavailable';

  @override
  String uiPickUpAtValueDemo(String arg0) {
    return 'Pick up at $arg0 (demo)';
  }

  @override
  String get uiCanTFindYourFood => 'Can\'t find your food?';

  @override
  String get uiTryAnotherKeywordFromTheAvailableSampleFoods =>
      'Try another keyword from the available sample foods.';

  @override
  String get uiEditSearch => 'Edit Search';

  @override
  String get uiResetFilters => 'Reset Filters';

  @override
  String get uiYouMayAlsoLike => 'You May Also Like';

  @override
  String get uiSearchFilters => 'Search Filters';

  @override
  String get uiReset => 'Reset';

  @override
  String get uiCategory => 'Category';

  @override
  String get uiPriceRangeRp => 'Price range (Rp)';

  @override
  String get uiDistance => 'Distance';

  @override
  String get uiDistanceFilteringIsUnavailableInTheDemoData =>
      'Distance filtering is unavailable in the demo data.';

  @override
  String get uiSortBy => 'Sort by';

  @override
  String get uiOpenStoresOnly => 'Open stores only';

  @override
  String get uiStoreOpeningStatusIsUnavailableInTheDemoData =>
      'Store opening status is unavailable in the demo data.';

  @override
  String get uiShowResults => 'Show Results';

  @override
  String get uiExampleSorting => 'Example sorting';

  @override
  String get uiLowestPrice => 'Lowest price';

  @override
  String get uiFLASHSALE => 'FLASH SALE';

  @override
  String get uiYourFavoriteCroissantsUpTo60Off =>
      'Your Favorite Croissants,\nUp to 60% Off';

  @override
  String get uiOrderNow => 'Order Now!';

  @override
  String get uiOfflineDemoAllOffersLocationsRatingsAndStockAreSampleData =>
      'Offline demo · All offers, locations, ratings, and stock are sample data.';

  @override
  String get uiSortedByNearestPickupDistance =>
      'Sorted by nearest pickup distance';

  @override
  String get uiViewAll => 'View All';

  @override
  String get uiNoFoodsMatchYourSearch => 'No foods match your search.';

  @override
  String get uiWantToBrowseByStore => 'Best-selling stores';

  @override
  String get uiExploreNearbyMerchants => 'Discover local customer favorites.';

  @override
  String get uiChooseLocation => 'Choose Location';

  @override
  String get uiUseCurrentLocation => 'Use current location';

  @override
  String get uiLocationAccessIsUnavailable => 'Location access is unavailable';

  @override
  String get uiSelectedLocation => 'Selected location';

  @override
  String get uiRecentSearches => 'Recent searches';

  @override
  String get uiSampleAreaNotFound => 'Sample area not found.';

  @override
  String get uiThisAreaIsForDisplayOnlyDistanceBasedResultsAreNotAvailable =>
      'This area is for display only; distance-based results are not available.';

  @override
  String get uiUseThisLocation => 'Use This Location';

  @override
  String get uiIllustrativeMapNotALiveLocation =>
      'Illustrative map — not a live location';

  @override
  String uiDemoPickupValueValue(String arg0, String arg1) {
    return 'Demo pickup: $arg0 · $arg1';
  }

  @override
  String get discoveryOrder => 'Order now';

  @override
  String discoverySlide(String current, String count) {
    return 'Offer $current of $count. View next';
  }

  @override
  String get discoveryDetail => 'Food details';

  @override
  String get discoveryUseBy => 'Consume by';

  @override
  String get discoveryBuns => '1 box · 5 pieces · Sample item';

  @override
  String discoverySavings(String amount) {
    return 'Save $amount per item';
  }

  @override
  String discoveryBoxSavings(String amount) {
    return 'Save $amount per box';
  }

  @override
  String discoveryPickup(String time) {
    return 'Pick up by $time';
  }

  @override
  String get discoveryUnknown => 'Ingredients and allergens unknown';

  @override
  String get discoveryQuantity => 'Quantity';

  @override
  String get discoveryExtras => 'Optional extras';

  @override
  String discoveryPackageNumber(int number) {
    return 'Package $number';
  }

  @override
  String get discoveryTotal => 'Order total';

  @override
  String get discoveryCart => 'Add to cart';

  @override
  String get discoveryLocal =>
      'Preview only. Changing the quantity does not reserve stock or create an order.';

  @override
  String get uiSampleProduct => 'Sample product';

  @override
  String get uiChooseAddOns => 'Choose Add-ons';

  @override
  String get uiMakeItEvenTastierDemo => 'Make it even tastier! (demo)';

  @override
  String get uiCustomerReviews => 'Customer Reviews';

  @override
  String get uiDemoCustomer => 'Demo Customer';

  @override
  String get uiSampleReview => 'Sample review';

  @override
  String
  get uiThisIsASampleCustomerReviewThereAreNoRealReviewsForThisDemoProduct =>
      'This is a sample customer review. There are no real reviews for this demo product.';

  @override
  String get uiAddToCartDemo => 'Add to Cart (Demo)';

  @override
  String
  get uiOfflineDemoFavoritesLastOnlyWhileThisPageIsOpenProductsLocationsAd =>
      'Offline demo · Favorites last only while this page is open. Products, locations, add-ons, and reviews are examples. Selecting 1–10 items does not change inventory or place an order.';

  @override
  String get uiTermsConditions => 'Terms & Conditions';

  @override
  String get uiInformationAboutUsingThePanganKitaDemo =>
      'Information about using the PanganKita demo';

  @override
  String get uiPrivacyPolicy => 'Privacy Policy';

  @override
  String get uiPrivacyPolicyUnavailable => 'Privacy Policy unavailable';

  @override
  String get uiTheOfficialDocumentIsNotYetAvailableInThisDemo =>
      'The official document is not yet available in this demo.';

  @override
  String get uiBackToSettings => 'Back to Settings';

  @override
  String get uiEditProfile => 'Edit Profile';

  @override
  String get uiChangePhoto => 'Change Photo';

  @override
  String get uiSecurity => 'Security';

  @override
  String get uiChangePassword => 'Change Password';

  @override
  String get uiSaveChanges => 'Save Changes';

  @override
  String get uiFullName => 'Full name';

  @override
  String get uiEmail => 'Email';

  @override
  String get uiPhoneNumber => 'Phone number';

  @override
  String get uiAPhoneNumberHelpsMerchantsContactYou =>
      'A phone number helps merchants contact you.';

  @override
  String get uiMyProfile => 'My Profile';

  @override
  String get uiThankYouForHelpingSaveFood => 'Thank you for helping save food.';

  @override
  String get uiMyFavorites => 'My Favorites';

  @override
  String get uiSaveWhatYouLoveAndFindItAnytime =>
      'Save what you love and find it anytime.';

  @override
  String get uiDemoFavoritesPricesAndAvailabilityAreNotConnected =>
      'Demo favorites. Prices and availability are not connected.';

  @override
  String get uiSampleFavoriteStore => 'Sample favorite store';

  @override
  String get uiDemoViewNoCompletedOrdersYet =>
      'Demo view · No completed orders yet.';

  @override
  String get uiNoMatchingSampleOrders => 'No matching sample orders.';

  @override
  String get uiSamplePaymentTotal => 'Sample payment total';

  @override
  String get uiDemo => 'Demo';

  @override
  String get uiPickupTimeUnavailable => 'Pickup time: Unavailable';

  @override
  String get uiViewDetails => 'View Details';

  @override
  String get uiWriteReview => 'Write Review';

  @override
  String get uiOrders => 'Orders';

  @override
  String get uiYourFavoriteFoodReadyToEnjoy =>
      'Your favorite food, ready to enjoy.';

  @override
  String get uiSampleActiveOrders => 'Sample active orders';

  @override
  String get uiDemoViewThereAreNoRealOrders =>
      'Demo view · There are no real orders.';

  @override
  String get uiPickupCode => 'Pickup code';

  @override
  String get uiUnavailable => 'Unavailable';

  @override
  String get uiMessageStore => 'Message Store';

  @override
  String get uiOrderDetails => 'Order Details';

  @override
  String get uiOrderHelp => 'Order Help';

  @override
  String get uiHowCanWeHelp => 'How can we help?';

  @override
  String get uiContactCustomerSupport => 'Contact support';

  @override
  String get uiOrderIDUnavailable => 'Order ID unavailable';

  @override
  String get uiPickup => 'Pickup';

  @override
  String get uiOrderPickedUp => 'Order picked up!';

  @override
  String get uiSampleCompletedPickupViewNoRealPickupHasBeenConfirmed =>
      'Sample completed pickup view.\nNo real pickup has been confirmed.';

  @override
  String get uiThankYouForChoosingSurplusFood =>
      'Thank you for choosing surplus food.';

  @override
  String get uiBackToHome => 'Back to Home';

  @override
  String get uiDemoViewNoCanceledOrdersYet =>
      'Demo view · No canceled orders yet.';

  @override
  String get uiCanceledOrdersWillAppearHere =>
      'Canceled orders will appear here.';

  @override
  String get uiNoPaymentYet => 'No payment yet';

  @override
  String get uiCancellationReasonUnavailable =>
      'Cancellation reason: Unavailable';

  @override
  String get uiBrowseOtherFood => 'Browse Other Food';

  @override
  String get uiNoOrderOrCodeHasBeenCreated =>
      'No order or code has been created.';

  @override
  String get uiPickupInformation => 'Pickup Information';

  @override
  String get uiPaymentDetails => 'Payment Details';

  @override
  String get uiSampleOrderDetails => 'Sample order details';

  @override
  String get uiOrderStatusUnavailable => 'Order status unavailable.';

  @override
  String get uiHowWasYourFood => 'How was your food?';

  @override
  String get uiTellUsAboutYourExperience => 'Tell us about your experience';

  @override
  String get uiDisplayMyName => 'Display my name';

  @override
  String get uiThisOptionIsADemoAndIsNotSaved =>
      'This option is a demo and is not saved.';

  @override
  String get uiSubmitReview => 'Submit Review';

  @override
  String get uiAddPhotoOptional => 'Add photo (optional)';

  @override
  String get uiAddPhoto => 'Add Photo';

  @override
  String get uiPanganKitaHelp => 'PanganKita Help';

  @override
  String get uiCustomerSupportDemo => 'Customer Support • demo';

  @override
  String get uiReadyForPickupDemo => 'Ready for pickup • demo';

  @override
  String get uiSampleConversation => 'Sample conversation';

  @override
  String get uiChat => 'Chat';

  @override
  String get uiStayConnectedWithYourFavoriteStores =>
      'Stay connected with your favorite stores.';

  @override
  String get uiDemoViewNoRealConversationsYet =>
      'Demo view · No real conversations yet.';

  @override
  String get uiNoMatchingExamples => 'No matching examples.';

  @override
  String get uiUnread => 'Unread';

  @override
  String get uiAll => 'All';

  @override
  String get uiNoSampleMessagesForThisStore =>
      'No sample messages for this store.';

  @override
  String get uiSampleConversationMessagesAreNotSentOrSaved =>
      'Sample conversation. Messages are not sent or saved.';

  @override
  String get uiStoresNearYou => 'Stores Near You';

  @override
  String get uiIllustrativeMapSampleStoreLocations =>
      'Illustrative map • sample store locations';

  @override
  String get uiViewList => 'View List';

  @override
  String get uiDirections => 'Directions';

  @override
  String get uiViewStore => 'View Store';

  @override
  String get uiDemoViewNoLiveLocationOrStoreDataIsUsed =>
      'Demo view · No live location or store data is used.';

  @override
  String get uiNoMatchingSampleStores => 'No matching sample stores.';

  @override
  String get uiFeaturedStores => 'Featured Stores';

  @override
  String get ui4SampleStoresToPreview => '4 sample stores to preview';

  @override
  String get uiViewMap => 'View Map';

  @override
  String get uiMyLocationDemo => 'My location (demo)';

  @override
  String get uiIllustrativeRoute => 'Illustrative route';

  @override
  String uiValueDistanceAndTimeUnavailable(String arg0) {
    return '$arg0 • distance and time unavailable';
  }

  @override
  String uiDemoPickupDeadlineValue(String arg0) {
    return 'Demo pickup deadline: $arg0';
  }

  @override
  String get uiOpenInMaps => 'Open in Maps';

  @override
  String get uiSampleStoreNameCopied => 'Sample store name copied.';

  @override
  String get uiStoreDetails => 'Store Details';

  @override
  String get uiViewMap2 => 'View map ›';

  @override
  String get uiPackOf5 => 'Pack of 5';

  @override
  String get uiGarlicButterAndCheeseToastDemo =>
      'Garlic butter and cheese toast · demo';

  @override
  String get uiStoreReviews => 'Store Reviews';

  @override
  String get uiSampleRatingsNotVerified => 'Sample ratings, not verified.';

  @override
  String get uiNoStoreReviewsInTheOfflineDemo =>
      'No store reviews in the offline demo.';

  @override
  String get uiAboutStore => 'About Store';

  @override
  String uiCategoryValue(String arg0) {
    return 'Category: $arg0';
  }

  @override
  String uiDemoPickupLocationValue(String arg0) {
    return 'Demo pickup location: $arg0';
  }

  @override
  String get uiThisStoreInformationComesFromOfflineDemoData =>
      'This store information comes from offline demo data.';

  @override
  String uiValueItemsValue(String arg0, String arg1) {
    return '$arg0 items · $arg1';
  }

  @override
  String get uiViewCart => 'View Cart';

  @override
  String get uiPayment => 'Payment';

  @override
  String get uiPaymentUnavailable => 'Payment unavailable';

  @override
  String get uiThisIsADemoScreenNoQRCodeBillTransactionOrOrderIsCreated =>
      'This is a demo screen. No QR code, bill, transaction, or order is created.';

  @override
  String get uiClose => 'Close';

  @override
  String get uiCartIsEmptyNoPaymentStatusAvailable =>
      'Cart is empty. No payment status available.';

  @override
  String get uiThereIsNoBillToPay => 'There is no bill to pay.';

  @override
  String get uiPaymentDeadline => 'Payment deadline';

  @override
  String get uiTotalPayment => 'Total payment';

  @override
  String get uiPaymentMethod => 'Payment Method';

  @override
  String get uiSaveQR => 'Save QR';

  @override
  String get uiPreviewStatus => 'Preview Status';

  @override
  String get uiOrderID => 'Order ID';

  @override
  String get uiQRUnavailable => 'QR unavailable';

  @override
  String get uiViewExampleSuccessfulPayment =>
      'View example successful payment';

  @override
  String get uiBackToCheckout => 'Back to Checkout';

  @override
  String get uiViewExampleUnsuccessfulPayment =>
      'View example unsuccessful payment';

  @override
  String get uiCheckout => 'Checkout';

  @override
  String
  get uiOfflineDemoStoresSchedulesProfilesPricesAndQRISAreExamplesNoPaymen =>
      'Offline demo. Stores, schedules, profiles, prices, and QRIS are examples. No payment or order is created.';

  @override
  String get uiYourCartIsEmptyAddProductsBeforeCheckout =>
      'Your cart is empty. Add products before checkout.';

  @override
  String get uiPickUpYourOrderAtTheStore => 'Pick up your order at the store';

  @override
  String get uiNoDeliveryFeeSaveMore => 'No delivery fee, save more!';

  @override
  String uiPickupUntilValue(String arg0) {
    return 'Pickup until $arg0';
  }

  @override
  String get uiLocationDetails => 'Location Details';

  @override
  String get uiOrderRecipient => 'Order recipient';

  @override
  String get uiChange => 'Change';

  @override
  String get uiPaymentSummary => 'Payment Summary';

  @override
  String get uiPickupTermsDemo => 'Pickup Terms (Demo)';

  @override
  String
  get uiThisPageIsASimulationStoresLocationsAndSchedulesAreExamplesNoPayme =>
      'This page is a simulation. Stores, locations, and schedules are examples. No payment, order, or reservation is created. Actual service terms are not yet available.';

  @override
  String get uiIAgreeToThe => 'I agree to the ';

  @override
  String get uiPickupTerms => 'pickup terms.';

  @override
  String get uiPayNow => 'Pay Now';

  @override
  String get payDemo => 'Simulation';

  @override
  String get payNoBill => 'Nothing to pay';

  @override
  String get paySample =>
      'Choose an example result to see the next step. Your cart stays unchanged.';

  @override
  String get paySampleMethod => 'QRIS · Example only';

  @override
  String get payOutcomes => 'Example payment outcomes';

  @override
  String get paySuccess => 'Successful';

  @override
  String get payFailed => 'Unsuccessful';

  @override
  String get payReceipt => 'Show fictional receipt';

  @override
  String get payHideReceipt => 'Hide fictional receipt';

  @override
  String get payReceiptDemo =>
      'Simulation · Fictional data\nNo payment or order has been made.';

  @override
  String get payReceiptStatus => 'Successful · Simulation';

  @override
  String get payReceiptTime => '14 Dec 2026 · 19:15 WIB';

  @override
  String reportLocal(String id) {
    return '$id · Local check';
  }

  @override
  String get reportDetailsTitle => 'Problem details';

  @override
  String get reportPhotoTitle => 'Sample photo · Optional';

  @override
  String get reportHint => 'At least 10 characters';

  @override
  String get reportLocalHint => 'Details stay on this page. No report is sent.';

  @override
  String get reportValidate => 'Check details';

  @override
  String get uiCart => 'Cart';

  @override
  String get uiClearAll => 'Clear All';

  @override
  String
  get uiOfflineDemoPricesAddOnsLocationsAndSchedulesAreExamplesTheCartClea =>
      'Offline demo. Prices, add-ons, locations, and schedules are examples. The cart clears when the app closes. No inventory is reserved and no payment is created.';

  @override
  String get uiYourCartIsEmpty => 'Your cart is empty';

  @override
  String get uiSelectFoodFromHomeToSeeItHere =>
      'Select food from Home to see it here.';

  @override
  String get uiContinueShopping => 'Continue Shopping';

  @override
  String get uiSampleStoreLocation => 'Sample store location';

  @override
  String get uiAddMoreFood => 'Add More Food';

  @override
  String get uiPickupAtStore => 'Pickup at Store';

  @override
  String uiPickupDeadlineValue(String arg0) {
    return 'Pickup deadline: $arg0';
  }

  @override
  String get uiNotesForStore => 'Notes for Store';

  @override
  String get uiOrderSummary => 'Order Summary';

  @override
  String
  get uiMakeSureYouCanArriveOnTimeTheActualScheduleIsUnavailableInTheDemo =>
      'Make sure you can arrive on time. The actual schedule is unavailable in the demo.';

  @override
  String get uiContinueToCheckout => 'Continue to Checkout';

  @override
  String get uiCartIsEmptyNoDemoPaymentAvailable =>
      'Cart is empty. No demo payment available.';

  @override
  String get uiExampleUnsuccessfulPayment => 'Example unsuccessful payment';

  @override
  String get uiNoPaymentHasBeenProcessedOrConfirmedThisIsJustASampleScreen =>
      'No payment has been processed or confirmed. This is just a sample screen.';

  @override
  String get uiStatus => 'Status';

  @override
  String get uiWhatYouCanDo => 'What You Can Do';

  @override
  String get uiTryPayingAgain => 'Try Paying Again';

  @override
  String get uiChangePaymentMethod => 'Change Payment Method';

  @override
  String get uiNeedHelp => 'Need help?';

  @override
  String get uiOrderDetails2 => 'Order Details';

  @override
  String get uiSampleOrderDetails2 => 'Sample Order Details';

  @override
  String get uiExampleSuccessfulPayment => 'Example successful payment';

  @override
  String
  get uiPreviewOfThePostPaymentScreenNoTransactionOrOrderHasBeenCreated =>
      'Preview of the post-payment screen.\nNo transaction or order has been created.';

  @override
  String get uiSampleMerchant => 'Sample merchant';

  @override
  String get uiThisScheduleIsNotAnOrderConfirmation =>
      'This schedule is not an order confirmation.';

  @override
  String get uiViewSampleOrders => 'View sample orders';

  @override
  String get uiChoosePaymentMethod => 'Choose Payment Method';

  @override
  String get uiOnlyQRISIsShownAsAnExampleNoPaymentOrQRCodeIsGenerated =>
      'Only QRIS is shown as an example. No payment or QR code is generated.';

  @override
  String get uiSamplePaymentMethod => 'Sample payment method';

  @override
  String get uiUseQRISDemo => 'Use QRIS (Demo)';

  @override
  String get uiPasswordUpdated => 'Password Updated!';

  @override
  String get uiPleaseSignInAgainUsingYourNewPassword =>
      'Please sign in again using your\nnew password.';

  @override
  String get uiBackToLogin => 'Back to Login';

  @override
  String get uiLocalSimulationNoPasswordsOrAccountsAreSaved =>
      'Local simulation. No passwords or accounts are saved.';

  @override
  String get uiQualityFoodFriendlierPrices =>
      'Quality Food,\nFriendlier Prices.';

  @override
  String
  get uiDiscoverQualitySurplusFoodFromTrustedNearbyBusinessesBeforePickupT =>
      'Discover quality surplus food from trusted nearby businesses before pickup time ends.';

  @override
  String get uiSignUp => 'Sign Up';

  @override
  String get uiAlreadyHaveAnAccount => 'Already have an account?';

  @override
  String get uiLogIn => 'Log In';

  @override
  String get uiRememberedYourPassword => 'Remembered your password?';

  @override
  String get uiDemoModeNoEmailOrCodeIsSent =>
      'Demo mode: no email or code is sent.';

  @override
  String get uiSendOTPCode => 'Send OTP Code';

  @override
  String get uiForgotPassword => 'Forgot Password?';

  @override
  String get uiDonTWorryWeLlHelpRecoverYourAccount =>
      'Don\'t worry, we\'ll help recover your account.';

  @override
  String get uiVerify => 'Verify';

  @override
  String get uiDemoModeUseCode5102NoEmailOrSMSIsSent =>
      'Demo mode: use code 5102.\nNo email or SMS is sent.';

  @override
  String get uiDidnTReceiveTheCode => 'Didn\'t receive the code?';

  @override
  String get uiResend => 'Resend';

  @override
  String get uiVerifyOTPCode => 'Verify OTP Code';

  @override
  String get uiSignUpAndEnjoyDeliciousFoodAtLowerPrices =>
      'Sign up and enjoy delicious food\nat lower prices.';

  @override
  String get uiDemoViewNoRealNotificationsYet =>
      'Demo view · No real notifications yet.';

  @override
  String get uiNotifications => 'Notifications';

  @override
  String get uiMarkAsRead => 'Mark as Read';

  @override
  String get uiYourLatestUpdates => 'Your latest updates.';

  @override
  String get uiThisFeatureIsUnavailableInTheOfflineDemo =>
      'This feature is unavailable in the offline demo.';

  @override
  String get uiOpenDemoProfile => 'Open demo profile';

  @override
  String get uiChooseLocation2 => 'Choose location';

  @override
  String get uiBack => 'Back';

  @override
  String get uiSearchForFood => 'Search for food...';

  @override
  String get uiClearSearch => 'Clear search';

  @override
  String get uiSearchFilters2 => 'Search filters';

  @override
  String get uiMinimum => 'Minimum';

  @override
  String get uiMaximum => 'Maximum';

  @override
  String get uiSampleBadgeMerchantNotVerified =>
      'Sample badge; merchant not verified';

  @override
  String get uiQRISPromotion => 'QRIS Promotion';

  @override
  String get uiFlashSale => 'Flash Sale';

  @override
  String uiDemoPickupValueValue2(String arg0, String arg1) {
    return 'Demo pickup $arg0, $arg1';
  }

  @override
  String get uiNearYourLocation => 'Near Your Location';

  @override
  String get uiFindDeliciousFoodNearYou => 'Find delicious food near you...';

  @override
  String get uiFilterFood => 'Filter food';

  @override
  String get uiSearchSampleAreas => 'Search sample areas';

  @override
  String get uiCopyProductInformation => 'Copy product information';

  @override
  String uiSampleProductPhotoFromValue(String arg0) {
    return 'Sample product photo from $arg0';
  }

  @override
  String get uiDecreaseDemoQuantity => 'Decrease demo quantity';

  @override
  String uiDemoQuantityValue(String arg0) {
    return 'Demo quantity $arg0';
  }

  @override
  String get uiIncreaseDemoQuantity => 'Increase demo quantity';

  @override
  String get uiAccount => 'Account';

  @override
  String get uiProductsAndOrders => 'Products and Orders';

  @override
  String get uiPaymentAndPickup => 'Payment and Pickup';

  @override
  String get uiBackToMyProfile => 'Back to My Profile';

  @override
  String get uiChangingPhotosIsUnavailable => 'Changing photos is unavailable';

  @override
  String get uiSampleEmail => 'Sample email';

  @override
  String get uiAddPhoneNumber => 'Add phone number';

  @override
  String get uiOpenSettings => 'Open Settings';

  @override
  String get uiFood => 'Food';

  @override
  String get uiStores => 'Stores';

  @override
  String get uiNoSampleFavoriteStores => 'No sample favorite stores.';

  @override
  String get uiNoSampleFavoriteFoods => 'No sample favorite foods.';

  @override
  String uiRemoveValueFromDemoFavorites(String arg0) {
    return 'Remove $arg0 from favorites';
  }

  @override
  String get uiSearchOrders => 'Search orders';

  @override
  String get uiSearchSampleProductOrStoreName =>
      'Search sample product or store name';

  @override
  String get uiCloseOrderHelp => 'Close Order Help';

  @override
  String get uiHowDoIPickUpMyOrder => 'How do I pick up my order?';

  @override
  String get uiOrderNotReady => 'Order not ready';

  @override
  String get uiStoreClosedOrHardToFind => 'Store closed or hard to find';

  @override
  String get uiIncorrectOrder => 'Incorrect order';

  @override
  String get uiPaymentIssue => 'Payment issue';

  @override
  String get uiPickupTime => 'Pickup time';

  @override
  String get uiDemoTotal => 'Demo total';

  @override
  String get uiOpenOrderHelp => 'Open Order Help';

  @override
  String get uiStoreLocation => 'Store location';

  @override
  String get uiDemoPickupDeadline => 'Demo pickup deadline';

  @override
  String get uiDemoSubtotal => 'Demo subtotal';

  @override
  String get uiHowWasTheFoodAndPickupExperience =>
      'How was the food and pickup experience?';

  @override
  String uiGiveValueStars(String arg0) {
    return 'Give $arg0 stars';
  }

  @override
  String get uiTastyFood => 'Tasty food';

  @override
  String get uiGoodPortion => 'Good portion';

  @override
  String get uiNeatPackaging => 'Neat packaging';

  @override
  String get uiFriendlyStore => 'Friendly store';

  @override
  String get uiHelpOptionsUnavailable => 'Help options unavailable';

  @override
  String get uiHelloHowCanWeHelpWithYourSampleOrder =>
      'Hello! How can we help with your sample order?';

  @override
  String get uiIMAtTheStoreButMyOrderIsnTReady =>
      'I\'m at the store, but my order isn\'t ready.';

  @override
  String get uiOfCourseCouldYouDescribeWhatSHappeningAtTheStore =>
      'Of course. Could you describe what\'s happening at the store?';

  @override
  String get uiAttachmentsUnavailable => 'Attachments unavailable';

  @override
  String get uiWriteAMessage => 'Write a message...';

  @override
  String get uiEmojiUnavailable => 'Emoji unavailable';

  @override
  String get uiSendSampleMessage => 'Send sample message';

  @override
  String get uiYourOrderIsReadyForPickup => 'Your order is ready for pickup!';

  @override
  String get uiWeRePreparingYourOrderNow => 'We\'re preparing your order now.';

  @override
  String get uiThankYouForShoppingWithUs => 'Thank you for shopping with us!';

  @override
  String get uiOkayThankYou => 'Okay, thank you!';

  @override
  String get uiSearchStoresOrMessages => 'Search stores or messages...';

  @override
  String get uiWriteASampleMessage => 'Write a sample message...';

  @override
  String get uiAddSampleMessage => 'Add sample message';

  @override
  String get uiBackToStoreList => 'Back to store list';

  @override
  String get uiMapFiltersUnavailable => 'Map filters unavailable';

  @override
  String get uiDeviceLocationUnavailable => 'Device location unavailable';

  @override
  String get uiSearchStoreNameOrCategory => 'Search store name or category...';

  @override
  String get uiStoreFiltersUnavailable => 'Store filters unavailable';

  @override
  String uiValueSampleReviews(String arg0) {
    return '$arg0 sample reviews';
  }

  @override
  String get uiDistanceUnavailable2 => 'distance unavailable';

  @override
  String get uiSampleProducts => 'sample products';

  @override
  String get uiWalking => 'Walking';

  @override
  String get uiMotorcycle => 'Motorcycle';

  @override
  String get uiCar => 'Car';

  @override
  String get uiBackToStoreMap => 'Back to store map';

  @override
  String get uiCopyStoreName => 'Copy store name';

  @override
  String get uiCopyPickupCode => 'Copy pickup code';

  @override
  String get uiPickupCodeCopied => 'Pickup code copied.';

  @override
  String get uiAddSampleProductToCart => 'Add sample product to cart';

  @override
  String get uiAboutThePaymentPreview => 'About the payment preview';

  @override
  String get uiQRISLogoSamplePaymentMethod =>
      'QRIS logo, sample payment method';

  @override
  String uiSubtotalValueItems(String arg0) {
    return 'Subtotal ($arg0 items)';
  }

  @override
  String get uiServiceFee => 'Service fee';

  @override
  String get uiIAgreeToTheDemoPickupTerms => 'I agree to the demo pickup terms';

  @override
  String get uiExampleSeparatePackagingLessSweetEtc =>
      'Example: separate packaging, less sweet, etc.';

  @override
  String get uiServiceFeeDemo => 'Service fee (demo)';

  @override
  String get uiCheckInternetConnection => 'Check internet connection';

  @override
  String get uiMakeSureYourConnectionIsStableBeforeRetrying =>
      'Make sure your connection is stable before retrying.';

  @override
  String get uiCheckTransactionHistory => 'Check transaction history';

  @override
  String get uiCheckYourPaymentAppBeforeTryingAgain =>
      'Check your payment app before trying again.';

  @override
  String uiDecreaseValue(String arg0) {
    return 'Decrease $arg0';
  }

  @override
  String uiQuantityOfValueValue(String arg0, String arg1) {
    return 'Quantity of $arg0: $arg1';
  }

  @override
  String uiIncreaseValue(String arg0) {
    return 'Increase $arg0';
  }

  @override
  String uiRemoveValue(String arg0) {
    return 'Remove $arg0';
  }

  @override
  String get uiPaymentStatus => 'Payment status';

  @override
  String get uiPaymentTime => 'Payment time';

  @override
  String get uiOrderID2 => 'Order ID';

  @override
  String get uiQRISLogo => 'QRIS logo';

  @override
  String get uiContinueToWelcome => 'Continue to welcome';

  @override
  String get uiPanganKitaLogo => 'PanganKita logo';

  @override
  String uiDigitValue(String arg0) {
    return 'Digit $arg0';
  }

  @override
  String uiContinueWithValue(String arg0) {
    return 'Continue with $arg0';
  }

  @override
  String get uiOrderReadyForPickup => 'Order ready for pickup!';

  @override
  String get uiSotoKesawanIsPreparingYourFavoriteFood =>
      'Soto Kesawan is preparing your favorite food.';

  @override
  String get uiYourFavoritesAreOnSale => 'Your favorites are on sale!';

  @override
  String get uiSaveUpTo60OnSelectedBreadAndSnacksToday =>
      'Save up to 60% on selected bread and snacks today.';

  @override
  String get uiOrderCompleted => 'Order completed';

  @override
  String get uiSomethingTastyNearYou => 'Something tasty near you';

  @override
  String get uiFindYourFavoriteFoodAtBetterPrices =>
      'Find your favorite food at better prices.';

  @override
  String get uiRiceDishes => 'Rice Dishes';

  @override
  String get uiBreadPastries => 'Bread & Pastries';

  @override
  String get uiCakesDesserts => 'Cakes & Desserts';

  @override
  String uiSaveValue(String arg0) {
    return 'Save $arg0%';
  }

  @override
  String get uiSampleStock => 'Sample stock';

  @override
  String uiValueBoxesLeft(String arg0) {
    return '$arg0 boxes left';
  }

  @override
  String uiValuePortionsLeft(String arg0) {
    return '$arg0 portions left';
  }

  @override
  String uiValueBoxesLeft2(String arg0) {
    return '$arg0 boxes left';
  }

  @override
  String uiValuePiecesLeft(String arg0) {
    return '$arg0 pieces left';
  }

  @override
  String uiValueMinutesLeft(String arg0) {
    return '$arg0 minutes left';
  }

  @override
  String get uiActive => 'Active';

  @override
  String get uiCompleted => 'Completed';

  @override
  String get uiCanceled => 'Canceled';

  @override
  String get uiOpenNow => 'Open Now';

  @override
  String get uiBiggestDiscount => 'Biggest Discount';

  @override
  String get uiNearest => 'Nearest';

  @override
  String get uiRating => 'Rating';

  @override
  String get uiAllStores => 'All stores';

  @override
  String get uiDiscount => 'Discount';

  @override
  String get uiPromotions => 'Promotions';

  @override
  String get uiToday => 'Today';

  @override
  String get uiYesterday => 'Yesterday';

  @override
  String get uiGoodMorning => 'Good Morning, ';

  @override
  String get uiSave => 'Save ';

  @override
  String get uiVincentExampleComDemo => 'vincent@example.com • demo';

  @override
  String get uiPackOf52 => '(Pack of 5)';

  @override
  String get introTitle => 'Save more with\nsurplus food';

  @override
  String get introBody =>
      'Find food at nearby stores.\nPick it up at the scheduled time.';

  @override
  String get authWelcome => 'Welcome back';

  @override
  String get authCreate => 'Create an account';

  @override
  String get authReset => 'Set a new password';

  @override
  String get authWelcomeHint => 'Demo mode. Use sample details to sign in.';

  @override
  String get authCreateHint =>
      'This is a registration demo. Use sample details.';

  @override
  String get authResetHint =>
      'Use a sample password. Changes will not be saved.';

  @override
  String get authPassword => 'Password';

  @override
  String get authNew => 'New password';

  @override
  String get authConfirm => 'Confirm password';

  @override
  String get authMismatch => 'Passwords do not match.';

  @override
  String get authRule =>
      'At least 8 characters, including letters and numbers.';

  @override
  String get authFinish => 'Save password';

  @override
  String get authForgot => 'Forgot password?';

  @override
  String get authSocial => 'Or continue with';

  @override
  String get authEmailHint => 'name@email.com';

  @override
  String get settingsDevice => 'Account and device';

  @override
  String get settingsRecovery => 'Reset password';

  @override
  String get settingsExamples => 'Notifications';

  @override
  String get settingsReset => 'Choose the notifications you want to receive.';

  @override
  String get termsDemo =>
      'Official terms are unavailable. This page explains the limits of the demo.';

  @override
  String get termsAccount =>
      'Registration and password recovery are simulated. No account is created.';

  @override
  String get termsFood =>
      'Food, prices, stock and orders are examples. The cart does not reserve items.';

  @override
  String get termsPayment => 'No bills, payments or pickups are processed.';

  @override
  String get uiWelcomeBack => 'Welcome back!';

  @override
  String get uiCreateAccount => 'Create Account';

  @override
  String get uiCreateNewPassword => 'Create New Password';

  @override
  String get uiFindYourFavoriteFoodsAtBetterPrices =>
      'Find your favorite foods\nat better prices.';

  @override
  String get uiChooseAPasswordThatSEasyToRememberButHardToGuess =>
      'Choose a password that\'s easy to remember\nbut hard to guess.';

  @override
  String get uiPassword => 'Password';

  @override
  String get uiCreatePassword => 'Create password';

  @override
  String get uiNewPassword => 'New password';

  @override
  String get uiSignIn => 'Sign In';

  @override
  String get uiSavePassword => 'Save Password';

  @override
  String get uiDonTHaveAnAccount => 'Don\'t have an account?';

  @override
  String get uiPasswordsDoNotMatch => 'Passwords do not match.';

  @override
  String get uiDemoModeNoAuthenticationOrServerAccount =>
      'Demo mode. No authentication or server account.';

  @override
  String get uiConfirmNewPassword => 'Confirm new password';

  @override
  String get uiConfirmPassword => 'Confirm password';

  @override
  String get uiThisFieldIsRequired => 'This field is required.';

  @override
  String get uiEnterAValidEmailAddress => 'Enter a valid email address.';

  @override
  String get uiUseAtLeast8CharactersIncludingLettersAndNumbers =>
      'Use at least 8 characters, including letters and numbers.';

  @override
  String get uiIncorrectDemoCodeUse5102 => 'Incorrect demo code. Use 5102.';

  @override
  String get uiTheDemoCodeRemains5102NoSMSOrEmailIsSent =>
      'The demo code remains 5102. No SMS or email is sent.';

  @override
  String get uiShowPassword => 'Show password';

  @override
  String get uiHidePassword => 'Hide password';

  @override
  String get uiEnterYourFullName => 'Enter your full name.';

  @override
  String get uiEnterAValidEmailAddress2 => 'Enter a valid email address.';

  @override
  String get uiDemoChangesCannotBeSavedToAnAccount =>
      'Demo changes cannot be saved to an account.';

  @override
  String get uiSampleProductAddedToLocalCart =>
      'Sample product added to local cart.';

  @override
  String get uiDemoCartQuantityLimitReached =>
      'Demo cart quantity limit reached.';

  @override
  String get uiDemoProductInformationCopied =>
      'Demo product information copied.';

  @override
  String get uiDemoLimit10ItemsPerConfigurationChangeTheQuantityInYourCart =>
      'Demo limit: 10 items per configuration. Change the quantity in your cart.';

  @override
  String get uiSearchFoodOrStores => 'Search food or stores';

  @override
  String get uiRemoveTemporaryFavorite => 'Remove temporary favorite';

  @override
  String get uiTemporarilyFavorite => 'Temporarily favorite';

  @override
  String get uiNoInventoryIsReservedOrPaymentCreated =>
      'No inventory is reserved or payment created.';

  @override
  String get uiOrderUpdates => 'Order updates';

  @override
  String get uiThankYouForHelpingReduceFoodWasteWithSotoKesawan =>
      'Thank you for helping reduce food waste with Soto Kesawan.';

  @override
  String get uiMawarBakeryCakeHasPreparedYourOrderPleaseCollectItBefore2030 =>
      'Mawar Bakery & Cake has prepared your order. Please collect it before 20:30.';

  @override
  String get uiWelcomeToPanganKita => 'Welcome to PanganKita';

  @override
  String uiDemoPickupDeadlineValueValue(String arg0, String arg1) {
    return 'Demo pickup deadline: $arg0 · $arg1';
  }

  @override
  String get uiDemoData => 'Demo data';

  @override
  String get uiSettings => 'Settings';

  @override
  String get uiAboutPanganKita => 'About PanganKita';

  @override
  String get uiMessagesFromStores => 'Messages from stores';

  @override
  String get uiPromotionsOffers => 'Promotions & offers';

  @override
  String get uiOrderHistory => 'Order History';

  @override
  String get uiMyLocation => 'My Location';

  @override
  String get uiHelpCenter => 'Help Center';

  @override
  String get uiLogOut => 'Log Out';

  @override
  String get uiTryAnotherSearchTerm => 'Try another search term.';

  @override
  String get merchantLoadingEntry => 'Reload';

  @override
  String get merchantOfflineEntry => 'Disconnected';

  @override
  String get merchantOfflineStatus => 'Offline';

  @override
  String get merchantOfflineUpdated => 'Updated at 18:20 WIB';

  @override
  String merchantOfflineStock(int count) {
    return '$count available as of 18:20 WIB';
  }

  @override
  String get merchantOfflineDeadline => 'Pick up by 20:00 WIB';

  @override
  String get merchantOfflineLock => 'Offline · Stock locked';

  @override
  String merchantOfflineCount(int count) {
    return 'Last stock count · $count packs';
  }

  @override
  String get merchantOfflineDraftTitle => 'Create a draft offline';

  @override
  String get merchantOfflineDraftHint =>
      'Save a draft and continue once reconnected.';

  @override
  String get merchantOfflineDraft => 'Create offline draft';

  @override
  String get merchantOfflineRetry => 'Retrying…';

  @override
  String get uiMerchantPreviewLink => 'View merchant preview';

  @override
  String get uiManageSurplus => 'Manage surplus';

  @override
  String get uiAddFood => 'Add food';

  @override
  String get uiDemoStoreMedan => 'Toko Roti Sore in Medan';

  @override
  String get uiMerchantDemoStock => 'Merchant preview · sample data and stock';

  @override
  String get uiDemoDate => 'Monday, 14 December 2026';

  @override
  String get uiEightPackagesToday => '8 packages available today';

  @override
  String get uiThreeOrdersToPrepare => '3 orders to prepare · sample';

  @override
  String get uiNearestDeadline => 'Nearest deadline 19:00 WIB';

  @override
  String get uiView => 'View';

  @override
  String get uiEightPackagesExpire => '8 surplus packages expire at 20:00 WIB';

  @override
  String get uiEditOffer => 'Edit offer';

  @override
  String get uiSaveFiftyPercent => 'Save 50%';

  @override
  String get uiPickupTimeDemo => 'Pick up 18:00–20:00 WIB';

  @override
  String get uiBackToCustomerHome => 'Back to customer home';

  @override
  String get uiDemoStore => 'Sample store';

  @override
  String get uiDemoOfferOptions => 'Sample offer options';

  @override
  String get merchantSurplusNav => 'Offers';

  @override
  String get merchantSurplusResultsNav => 'Results';

  @override
  String get merchantSurplusActiveTab => 'Active (2)';

  @override
  String get merchantSurplusDraftTab => 'Drafts (1)';

  @override
  String get merchantSurplusClosedTab => 'Closed';

  @override
  String get merchantSurplusDraftEmpty => 'No saved drafts yet.';

  @override
  String get merchantSurplusClosedEmpty => 'No closed offers yet';

  @override
  String get merchantSurplusUnavailableNav =>
      'This merchant page is unavailable.';

  @override
  String get merchantSurplusCroissant => 'Cream-filled croissant';

  @override
  String get merchantSurplusChocolateBread => 'Chocolate-filled bread';

  @override
  String merchantSurplusStock(int available, int reserved) {
    return '$available available · $reserved reserved';
  }

  @override
  String get uiMerchantOrdersTitle => 'Store orders';

  @override
  String get uiMerchantScanQr => 'Scan QR code';

  @override
  String get uiMerchantOrdersDemo => 'Store preview · all orders are samples';

  @override
  String get uiMerchantOrdersSort => 'Sort: Earliest pickup deadline';

  @override
  String get uiMerchantReadyAction => 'Mark ready for pickup';

  @override
  String get uiMerchantSampleBuyer => 'Sample order · sample buyer';

  @override
  String get uiMerchantChatTooltip => 'Chat about sample order';

  @override
  String get merchantOrdersPreparingTab => 'Preparing';

  @override
  String get merchantOrdersReadyTab => 'Ready';

  @override
  String get merchantOrdersCompletedTab => 'Completed';

  @override
  String merchantOrdersTabCount(String label, int count) {
    return '$label, $count orders';
  }

  @override
  String get merchantOrdersReadyEmpty => 'No orders are ready for pickup yet.';

  @override
  String get merchantOrdersCompletedEmpty => 'No completed orders yet.';

  @override
  String merchantOrdersQueueAlert(int count) {
    return '$count orders to prepare';
  }

  @override
  String merchantOrdersEarliest(String time) {
    return 'Earliest deadline: $time WIB';
  }

  @override
  String merchantOrdersDeadline(String time) {
    return 'Pickup deadline: Before $time WIB';
  }

  @override
  String get merchantOrdersCroissant => 'Cream-filled croissant';

  @override
  String get merchantOrdersChocolateBread => 'Chocolate-filled bread';

  @override
  String merchantOrdersBuyer(String reference, String buyer) {
    return '$reference • $buyer';
  }

  @override
  String merchantOrdersProduct(int quantity, String product) {
    return '$product × $quantity';
  }

  @override
  String merchantOrdersPayment(String amount) {
    return '$amount · Pay at store';
  }

  @override
  String get merchantOrdersColdNote => 'Note: keep chilled for handoff';

  @override
  String get merchantOfferTitle => 'Add food';

  @override
  String get merchantOfferPreview => 'Merchant preview · sample data';

  @override
  String get merchantOfferMerchant => 'Toko Roti Sore in Medan';

  @override
  String get merchantOfferStep => 'Step 1 of 4 · Offer details';

  @override
  String get merchantOfferChangePhoto => 'Change photo';

  @override
  String get merchantOfferPhotoHelp => 'Food photo';

  @override
  String get merchantOfferCroissant => 'Cream-filled croissant';

  @override
  String get merchantOfferChocolateBread => 'Chocolate-filled bun';

  @override
  String get merchantOfferSampleContents => '1 cream-filled croissant';

  @override
  String get merchantOfferFoodName => 'Food name';

  @override
  String get merchantOfferCategory => 'Category';

  @override
  String get merchantOfferBakery => 'Bread & pastries';

  @override
  String get merchantOfferRice => 'Rice dishes';

  @override
  String get merchantOfferSnacks => 'Snacks';

  @override
  String get merchantOfferOriginalPrice => 'Original price';

  @override
  String get merchantOfferSurplusPrice => 'Surplus price';

  @override
  String merchantOfferSavings(int percent) {
    return 'Save $percent%';
  }

  @override
  String get merchantOfferPackages => 'Available packs';

  @override
  String get merchantOfferPackagesHelp => 'Count only unreserved packages.';

  @override
  String get merchantOfferAddPack => 'Add one pack';

  @override
  String get merchantOfferRemovePack => 'Remove one pack';

  @override
  String get merchantOfferContents => 'Contents per pack';

  @override
  String get merchantOfferContentsHint => 'Example: 1 croissant, 2 buns, etc.';

  @override
  String get merchantOfferSaveDraft => 'Save draft';

  @override
  String get merchantOfferSaveUnavailable =>
      'Saving is not available from this entry.';

  @override
  String merchantOfferSaved(String time) {
    return 'Draft saved · $time';
  }

  @override
  String get merchantOfferLocalOnly =>
      'Drafts are kept only in the preview session.';

  @override
  String get merchantOfferNext => 'Continue to timing & storage';

  @override
  String get merchantOfferNextUnavailable => 'Reopen the draft from Surplus.';

  @override
  String get merchantOfferRequired => 'Required.';

  @override
  String get merchantOfferPriceError => 'Enter a positive whole-rupiah price.';

  @override
  String get merchantOfferDiscountError =>
      'Surplus price must be below the original price.';

  @override
  String get uiOrderReportStatusEntry => 'View sample report status';

  @override
  String get uiOrderReportStatusTitle => 'Report status';

  @override
  String get uiOrderReportStatusIdentifiers =>
      '#LP-DEMO-0241 · Order #PK-DEMO-1042';

  @override
  String get uiOrderReportStatusDisclaimer =>
      'Offline preview · not a real report';

  @override
  String get uiOrderReportStatusPhoto => 'Sample attachment';

  @override
  String get uiOrderReportStatusReviewed => 'Under review';

  @override
  String get uiOrderReportStatusReviewedHint =>
      'Example of a report received and being processed.';

  @override
  String get uiOrderReportStatusRequest => 'Sample request';

  @override
  String get uiOrderReportStatusRefund => 'Refund request · Rp30,000';

  @override
  String get uiOrderReportStatusPending => 'Decision pending';

  @override
  String get uiOrderReportStatusSampleAttachment => '1 sample attachment';

  @override
  String get uiOrderReportStatusMoreInfo => 'Have more information?';

  @override
  String get uiOrderReportStatusNoUpload =>
      'Details and photos cannot be sent in the offline preview.';

  @override
  String get uiOrderReportStatusAddInfo => 'Add information';

  @override
  String get uiOrderReportStatusNoSupport =>
      'Live support is not connected in the offline preview.';

  @override
  String get uiOrderReportStatusContact => 'Contact support';

  @override
  String get uiOrderReportStatusPhotoDisclaimer =>
      'Illustration only. No photo was uploaded.';

  @override
  String get uiOrderReportStatusReceived => 'Report received';

  @override
  String get uiOrderReportStatusReceivedTime => '14 Dec · 19:32 WIB';

  @override
  String get uiOrderReportStatusEvidenceReview => 'Evidence under review';

  @override
  String get uiOrderReportStatusReviewTime => '14 Dec · 19:40 WIB';

  @override
  String get uiOrderReportStatusReviewNote =>
      'In this example, the details are reviewed with the store.';

  @override
  String get uiOrderReportStatusDecision => 'Report decision';

  @override
  String get uiOrderReportStatusDecisionNote =>
      'There is no decision in this example yet.';

  @override
  String get uiOrderReportStatusViewPhoto => 'View';

  @override
  String get reportStatusPreviewOptions => 'Report status preview options';

  @override
  String get reportStatusNeedsInfo => 'More information needed';

  @override
  String get reportStatusClosed => 'Report closed';

  @override
  String get reportStatusClosedSample => 'Report closed · example';

  @override
  String get reportStatusPhotoNeeded => 'Packaging photo requested';

  @override
  String get reportStatusPhotoRequest =>
      'In this example, the store asks for a photo of the product label or packaging.';

  @override
  String get reportStatusReplyHint =>
      'No photo? You can also preview replying without a photo.';

  @override
  String get reportStatusSampleRequest => 'Example request';

  @override
  String get reportStatusReplyWithoutPhoto => 'Reply without a photo';

  @override
  String get reportStatusSampleReceivedAt => 'Example time · 19:32 WIB';

  @override
  String get reportStatusInfoRequested => 'Information requested';

  @override
  String get reportStatusSampleRequestedAt => 'Example time · 20:05 WIB';

  @override
  String get reportStatusRefundOutcome => 'Refund received';

  @override
  String get reportStatusSampleConfirmation =>
      'Customer confirmation · example';

  @override
  String get reportStatusAmount => 'Amount';

  @override
  String get reportStatusSampleAmount => 'Rp30,000 · example';

  @override
  String get reportStatusMethod => 'Method';

  @override
  String get reportStatusSampleMethod =>
      'Returned directly by the store · example';

  @override
  String get reportStatusConfirmed => 'Confirmed';

  @override
  String get reportStatusSampleDoneAt => 'Example time · 20:20 WIB';

  @override
  String get reportStatusStoreApproved => 'Approved by the store';

  @override
  String get reportStatusSampleApprovalAt => 'Example time · 18:00 WIB';

  @override
  String get reportStatusReceiptConfirmed => 'Receipt confirmed';

  @override
  String get reportStatusNoRefund =>
      'This is only an example. No money was refunded.';

  @override
  String get reportStatusBackToOrder => 'Back to order';

  @override
  String get reportStatusStillAnIssue => 'Still having an issue?';

  @override
  String get uiFoodInformationTitle => 'Food information';

  @override
  String get uiFoodInformationOpen => 'View food information';

  @override
  String get uiFoodInformationSubtitle =>
      'Ingredients, storage and handling details';

  @override
  String get uiFoodInformationPrepared => 'Prepared';

  @override
  String get uiFoodInformationExamplePickup => 'Sample pickup time';

  @override
  String get uiFoodInformationOffline =>
      'Offline preview · no store data connection';

  @override
  String get uiFoodInformationAsk => 'Ask the store (preview)';

  @override
  String get uiFoodInformationUseBy => 'Store-provided consumption limit';

  @override
  String get uiFoodInformationNoLimit =>
      'No store-provided consumption limit in this preview.';

  @override
  String get uiFoodInformationStorage => 'Storage and handling';

  @override
  String get uiFoodInformationAtStore => 'At the store';

  @override
  String get uiFoodInformationAfterPickup => 'After pickup';

  @override
  String get uiFoodInformationIngredients => 'Ingredients and allergens';

  @override
  String get uiFoodInformationMainIngredients => 'Main ingredients';

  @override
  String get uiFoodInformationAllergenUnknown =>
      'Allergens and cross-contact are unknown';

  @override
  String get uiFoodInformationNoAssumption =>
      'Missing information does not mean allergen-free.';

  @override
  String get orderReportLink => 'Report a problem (preview)';

  @override
  String get orderReportTitle => 'Report a problem';

  @override
  String get orderReportSampleOrder => 'Sample order';

  @override
  String orderReportSampleReference(String reference) {
    return 'Sample order · $reference';
  }

  @override
  String orderReportQuantityTitle(int quantity, String title) {
    return 'Quantity $quantity · $title';
  }

  @override
  String get orderReportAttachmentLimit =>
      'One sample illustration at most. No file is uploaded.';

  @override
  String get orderReportOffline =>
      'Offline preview. Entries are not sent or saved.';

  @override
  String get orderReportIssue => 'Problem type';

  @override
  String get orderReportQuality => 'Food quality';

  @override
  String get orderReportPickup => 'Pickup problem';

  @override
  String get orderReportChooseIssue => 'Choose a problem type.';

  @override
  String get orderReportDetails => 'Describe the problem';

  @override
  String orderReportMinimum(int count) {
    return 'Describe the problem in at least $count characters.';
  }

  @override
  String get orderReportPhoto => 'Supporting photo (optional)';

  @override
  String get orderReportSamplePhoto => 'Sample illustration';

  @override
  String get orderReportAddPhoto => 'Add a sample photo';

  @override
  String get orderReportRemovePhoto => 'Remove the sample photo';

  @override
  String get orderReportResolution => 'Preferred resolution';

  @override
  String get orderReportReplacement => 'Meal replacement';

  @override
  String get orderReportRefund => 'Refund';

  @override
  String get orderReportChooseResolution => 'Choose a preferred resolution.';

  @override
  String get orderReportResolutionNote =>
      'No replacement or refund request is processed.';

  @override
  String get orderReportCheck => 'Check demo inputs';

  @override
  String get orderReportChecked =>
      'The demo form is complete. No report was sent.';

  @override
  String get orderReportDemoOptions => 'Report simulation options';

  @override
  String get orderReportDemoNormal => 'Standard form';

  @override
  String get orderReportDemoSendOption => 'Simulate report submission';

  @override
  String get orderReportDemoPhotoOption => 'Simulate a photo upload failure';

  @override
  String get orderReportDemoStart => 'Simulate sending';

  @override
  String get orderReportDemoSending => 'Simulating submission…';

  @override
  String get orderReportDemoProgressHint =>
      'One moment. This simulation does not create a report number.';

  @override
  String get orderReportDemoSendFailed => 'Report not sent · simulation';

  @override
  String get orderReportDemoFailureRetains =>
      'Your entries remain while this page is open.';

  @override
  String get orderReportDemoRetryHint =>
      'Retry the simulation without sending data.';

  @override
  String get orderReportDemoRetrySend => 'Simulate sending again';

  @override
  String get orderReportDemoKeepDraft => 'Save draft';

  @override
  String get orderReportDemoDraftKept =>
      'Your entries stay in this form until the page closes.';

  @override
  String get orderReportDemoPhotoFailed => 'Photo upload failed · simulation';

  @override
  String get orderReportDemoRetryPhoto => 'Try again';

  @override
  String get orderReportDemoNoPhotoHint =>
      'No files were accessed. You can continue the simulation without a photo.';

  @override
  String get orderReportDemoSendWithoutPhoto =>
      'Simulate sending without a photo';

  @override
  String get orderReportDemoPhotoReady =>
      'The illustration is ready for the simulation. No photo was uploaded.';

  @override
  String get orderReportDemoRemovePhoto => 'Remove';

  @override
  String get orderReportDemoOffline =>
      'Offline simulation. Entries stay only while this page is open.';

  @override
  String get foodPreviewMenu => 'Food information examples';

  @override
  String get foodPreviewMissing => 'This product · details unavailable';

  @override
  String get foodPreviewLoaded => 'Populated example';

  @override
  String get foodPreviewLoading => 'Loading example';

  @override
  String get foodPreviewOffline => 'Offline example';

  @override
  String get foodPreviewDemo => 'Demo · separate sample product';

  @override
  String get foodPreviewFetching => 'Loading food information…';

  @override
  String get foodPreviewCached => 'Offline · sample copy at 17:40 WIB';

  @override
  String get foodPreviewSaved => 'Saved information';

  @override
  String get foodPreviewRetry => 'Try reconnecting';

  @override
  String get foodPreviewStale => 'Updates cannot be checked.';

  @override
  String get foodPreviewUpdated => 'Sample store update · 14 Dec, 17:40 WIB';

  @override
  String get foodPreviewLimit => '14 Dec · 21:00 WIB';

  @override
  String get foodPreviewCondition =>
      'If kept chilled as directed by the sample store.';

  @override
  String get foodPreviewMade => '14 Dec · 14:00 WIB';

  @override
  String get foodPreviewWindow => '14 Dec · 18:00–20:00 WIB';

  @override
  String get foodPreviewChilled => 'Chilled (0–4°C)';

  @override
  String get foodPreviewCarry => 'Use a cooler bag and refrigerate promptly.';

  @override
  String get foodPreviewCream => 'Keep the milk cream filling chilled.';

  @override
  String get foodPreviewIngredients =>
      'Wheat flour, milk, eggs, butter, sugar, yeast, milk cream.';

  @override
  String get foodPreviewAllergens => 'Contains wheat, milk and eggs.';

  @override
  String get foodPreviewContact => 'Cross-contact information unavailable.';

  @override
  String get foodPreviewAsk => 'Separate example. This store is offline.';

  @override
  String get foodDemoBakery => 'Toko Roti Sore bakery';

  @override
  String get foodDemoCity => 'In Medan';

  @override
  String get foodDemoAllergyHeading => 'Contains allergens';

  @override
  String get foodDemoWheat => 'Wheat';

  @override
  String get foodDemoMilk => 'Milk';

  @override
  String get foodDemoEggs => 'Eggs';

  @override
  String get foodDemoIngredientsHeading => 'Ingredients';

  @override
  String get foodDemoAllergensHeading => 'Allergens';

  @override
  String get foodDemoLoadingHint =>
      'Details will appear when loading finishes.';

  @override
  String get foodDemoHandling => 'Special handling';

  @override
  String get merchantTimingTitle => 'Timing & storage';

  @override
  String get merchantTimingStep => 'Step 2 of 4 · Timing & storage';

  @override
  String get merchantTimingNotice =>
      'Store preview, not food-safety guidance. Save draft keeps the offer details and timing together for this session.';

  @override
  String get merchantTimingPrepared => 'Preparation date and time';

  @override
  String get merchantTimingPreparedDate => 'Preparation date';

  @override
  String get merchantTimingPreparedTime => 'Preparation time';

  @override
  String get merchantTimingLimit => 'Store\'s consumption deadline';

  @override
  String get merchantTimingLimitDate => 'Deadline date';

  @override
  String get merchantTimingLimitTime => 'Deadline time';

  @override
  String get merchantTimingCondition =>
      'Deadline is based on the stated storage conditions.';

  @override
  String get merchantTimingPickup => 'Same-day pickup · WIB';

  @override
  String get merchantTimingSameDay => 'Pickup on the preparation date.';

  @override
  String get merchantTimingPickupStart => 'Start';

  @override
  String get merchantTimingPickupEnd => 'End';

  @override
  String get merchantTimingStorage => 'Storage since preparation';

  @override
  String get merchantTimingStorageSelect => 'Select a condition';

  @override
  String get merchantTimingChilled => 'Chilled';

  @override
  String get merchantTimingFrozen => 'Frozen';

  @override
  String get merchantTimingRoom => 'Room temperature';

  @override
  String get merchantTimingUnknown => 'Not known yet';

  @override
  String get merchantTimingStoreNote => 'Store notes (optional)';

  @override
  String get merchantTimingAfterPickup =>
      'Add your own instructions (optional)';

  @override
  String get merchantTimingCustomerNote =>
      'Enter pickup instructions (optional)';

  @override
  String get merchantTimingSaved => 'Details and times saved.';

  @override
  String get merchantTimingNext => 'Continue to ingredients & allergens';

  @override
  String get merchantTimingNextUnavailable => 'Reopen the draft from Surplus.';

  @override
  String get merchantTimingIncomplete =>
      'Complete the date, time and storage fields.';

  @override
  String get merchantTimingLimitError =>
      'The deadline must be after preparation.';

  @override
  String get merchantTimingPickupError => 'Pickup must end after it starts.';

  @override
  String get merchantTimingBoundsError =>
      'Pickup must start at or after preparation and end before the store deadline.';

  @override
  String get merchantTimingEndAfterLimit =>
      'Pickup must end before the store deadline.';

  @override
  String merchantTimingUseSuggestedEnd(String time) {
    return 'Use $time WIB (suggested)';
  }

  @override
  String get merchantTimingExampleInstructions =>
      'Sample text only · not food-safety guidance';

  @override
  String get merchantTimingExampleRefrigerate => 'Refrigerate promptly';

  @override
  String get merchantTimingExampleConsume => 'Consume promptly';

  @override
  String get merchantFailureMenu => 'Store options';

  @override
  String get merchantFailureEntry => 'Loading error';

  @override
  String get merchantFailureBack => 'Back to list';

  @override
  String get merchantFailureTitle => 'Couldn’t load offers';

  @override
  String get merchantFailureDescription =>
      'Check your connection and try again.';

  @override
  String get merchantFailureRetry => 'Retry';

  @override
  String get merchantFailureOpenDraft => 'Open draft';

  @override
  String get merchantFailureNoDraft => 'No saved drafts.';

  @override
  String get merchantFailureSupport => 'Contact us';

  @override
  String get merchantFailureNoSupport =>
      'Merchant support is not connected in this simulation.';

  @override
  String get merchantFailureTabActive => 'Active';

  @override
  String get merchantFailureTabDraft => 'Drafts';

  @override
  String get merchantFailureTabClosed => 'Closed';

  @override
  String get merchantFailureRetrying => 'Retrying…';

  @override
  String get merchantFailureSavedDraft => 'Open draft (1)';

  @override
  String get merchantEmptyMenu => 'Store options';

  @override
  String get merchantEmptyEntry => 'Empty surplus';

  @override
  String get merchantEmptyBack => 'Back to list';

  @override
  String get merchantEmptyTitle => 'No active offers';

  @override
  String get merchantEmptyNotice => 'Add food to get started.';

  @override
  String get merchantEmptyChecklist => 'Prepare 3 things';

  @override
  String get merchantEmptyPhoto => 'Photo and description';

  @override
  String get merchantEmptyTiming => 'Pickup time and consumption limit';

  @override
  String get merchantEmptyPriceQuantity => 'Surplus price and quantity';

  @override
  String get merchantEmptyAdd => 'Add food';

  @override
  String get merchantEmptyResume => 'Resume draft (1)';

  @override
  String get merchantEmptyNoDraft => 'No saved drafts yet.';

  @override
  String get merchantEmptyReplacementNote =>
      'Saving a new draft replaces the previous draft.';

  @override
  String get merchantEmptyTabActive => 'Active';

  @override
  String get merchantEmptyTabDraft => 'Drafts';

  @override
  String get merchantEmptyTabClosed => 'Closed';

  @override
  String get merchantEmptyTabSaved => 'Drafts (1)';

  @override
  String get merchantEmptyEditorFresh =>
      'New draft. Saving replaces your previous session draft.';

  @override
  String get merchantEmptyEditorMissingArtwork => 'Choose a food photo';

  @override
  String get merchantCopyTitle => 'Copied Draft';

  @override
  String get merchantCopyUnpublished => 'Unpublished';

  @override
  String get merchantCopyNotice =>
      'The name and prices cannot be changed here.';

  @override
  String get merchantCopyBanner => 'Copied to draft';

  @override
  String get merchantCopyClosedSample => 'Pickup window ended';

  @override
  String get merchantCopyEntry => 'Offer again';

  @override
  String get merchantCopyProductName => 'Product name';

  @override
  String get merchantCopySampleName => 'Cream-filled croissant';

  @override
  String get merchantCopyNormalPrice => 'Regular price';

  @override
  String get merchantCopyDiscountPrice => 'Surplus price';

  @override
  String get merchantCopyDiscount => '50% off';

  @override
  String get merchantCopyBatch => 'Complete the new batch details';

  @override
  String get merchantCopyQuantity => 'New package count';

  @override
  String get merchantCopyPrepared => 'Prepared / cooked on';

  @override
  String get merchantCopyLimit => 'Store\'s consumption deadline';

  @override
  String get merchantCopyPickup => 'Pickup schedule · WIB';

  @override
  String get merchantCopyPreparedDate => 'Preparation date';

  @override
  String get merchantCopyPreparedTime => 'Preparation time';

  @override
  String get merchantCopyLimitDate => 'Deadline date';

  @override
  String get merchantCopyLimitTime => 'Deadline time';

  @override
  String get merchantCopyPickupStart => 'Pickup start time';

  @override
  String get merchantCopyPickupEnd => 'Pickup end time';

  @override
  String get merchantCopyStart => 'Start';

  @override
  String get merchantCopyEnd => 'End';

  @override
  String get merchantCopyChooseDate => 'Choose date';

  @override
  String get merchantCopyChooseTime => 'Choose time';

  @override
  String get merchantCopyFresh => 'Pickup is on the preparation date.';

  @override
  String get merchantCopySave => 'Save draft';

  @override
  String get merchantCopySaved => 'Copied draft saved.';

  @override
  String get merchantCopyIncomplete =>
      'Enter a positive package count and batch dates and times.';

  @override
  String get merchantCopyLimitOrder =>
      'The deadline must be after preparation.';

  @override
  String get merchantCopyPickupOrder => 'The end must be after the start.';

  @override
  String get merchantCopyPickupBounds =>
      'Pickup must begin at or after preparation and end before the consumption deadline.';

  @override
  String get merchantCopyUnavailable =>
      'No offer was published. This button is for preview only.';

  @override
  String get merchantCopyCheck => 'Check draft';

  @override
  String get uiMerchantVerificationAction => 'Check code';

  @override
  String get uiMerchantVerificationEnterTitle => 'Check pickup code';

  @override
  String get uiMerchantVerificationTitle => 'Pickup Verification';

  @override
  String get uiMerchantVerificationStatus => 'Pickup status';

  @override
  String get uiMerchantVerificationDisclaimer =>
      'Offline preview · sample orders and codes only';

  @override
  String get uiMerchantVerificationHandoffIntro =>
      'Sample checks before handing over food';

  @override
  String get uiMerchantVerificationMismatch =>
      'This code was not found in the store demo.';

  @override
  String get uiMerchantVerificationLength => 'Enter a six-digit sample code.';

  @override
  String get uiMerchantVerificationCameraTitle =>
      'Camera unavailable in the demo';

  @override
  String get uiMerchantVerificationCameraHelp =>
      'The camera is not accessed. Enter a sample code manually.';

  @override
  String get uiMerchantVerificationEnterInstruction =>
      'Enter a sample pickup code.';

  @override
  String get uiMerchantVerificationSampleCodes =>
      'Try 000000 for a match or 000001 for an uncertain status. Do not use customer codes.';

  @override
  String get uiMerchantVerificationQrPreview => 'Preview QR scan';

  @override
  String get uiMerchantVerificationSixDigits => '6 digits';

  @override
  String get uiMerchantVerificationCheck => 'Check code';

  @override
  String get uiMerchantVerificationRetry => 'Check again';

  @override
  String get uiMerchantVerificationMatch =>
      'Code matches · Order #DEMO-VER-1042';

  @override
  String get uiMerchantVerificationKeepCold => 'Cold handling example';

  @override
  String get uiMerchantVerificationStoreNote =>
      'Sample store note, not food safety guidance.';

  @override
  String get uiMerchantVerificationSimulateOnly =>
      'Simulation only. Orders are not changed.';

  @override
  String get uiMerchantVerificationConfirm => 'Simulate handoff';

  @override
  String get uiMerchantVerificationOtherCode => 'Check another code';

  @override
  String get uiMerchantVerificationFoodCheck =>
      'The sample items and quantity match.';

  @override
  String get uiMerchantVerificationPaymentCheck =>
      'The sample payment has been received.';

  @override
  String get uiMerchantVerificationVerificationCode => 'Verification code';

  @override
  String get uiMerchantVerificationWindowLabel => 'Pickup window';

  @override
  String get uiMerchantVerificationWindow => '18:00–19:00 WIB';

  @override
  String get uiMerchantVerificationAtStore => 'In-store payment';

  @override
  String get uiMerchantVerificationUnpaid => 'Rp30,000 · unpaid';

  @override
  String get uiMerchantVerificationBuyer => 'Nadia (sample)';

  @override
  String get uiMerchantVerificationItem => '2 packs · Cream-filled croissants';

  @override
  String get uiMerchantVerificationReady => 'Ready for pickup (sample)';

  @override
  String get uiMerchantVerificationSuccess => 'Pickup simulation completed';

  @override
  String get uiMerchantVerificationSuccessBody =>
      'Nadia received 2 packs in the simulation.';

  @override
  String get uiMerchantVerificationNoTransaction =>
      'This only illustrates a surplus food handoff. No transaction was recorded.';

  @override
  String get uiMerchantVerificationReturn => 'Back to queue';

  @override
  String get uiMerchantVerificationViewDetails => 'View details';

  @override
  String get uiMerchantVerificationProduct => 'Cream-filled croissants';

  @override
  String get uiMerchantVerificationPacks => '2 packs';

  @override
  String get uiMerchantVerificationConfirmationTime =>
      'Sample confirmation time';

  @override
  String get uiMerchantVerificationConfirmationDate => '14 Dec · 18:42 WIB';

  @override
  String get uiMerchantVerificationUsed => 'Sample order already picked up';

  @override
  String get uiMerchantVerificationUsedHelp =>
      'This sample code has already been used in this simulation.';

  @override
  String get uiMerchantVerificationViewOrderDetails => 'View order details';

  @override
  String get uiMerchantVerificationUncertain => 'Pickup status uncertain';

  @override
  String get uiMerchantVerificationUncertainHelp =>
      'Example of a lost connection. Check the status before retrying.';

  @override
  String get uiMerchantVerificationPending =>
      'Waiting for a sample status check';

  @override
  String get uiMerchantVerificationDuplicateGuard =>
      'Do not hand over the same order twice.';

  @override
  String get uiMerchantVerificationStatusUnavailable =>
      'Status checks are unavailable in the offline demo.';

  @override
  String get uiMerchantVerificationCheckStatus => 'Check status';

  @override
  String get uiMerchantVerificationSupportUnavailable =>
      'Store support is not connected in the offline demo.';

  @override
  String get uiMerchantVerificationStoreSupport => 'Store support';

  @override
  String get uiMerchantVerificationCorrection =>
      'Check all six digits of the sample code again.';

  @override
  String sellerAvailable(String count) {
    return '$count packs available until 20:00 WIB';
  }

  @override
  String get sellerManage => 'Manage';

  @override
  String get sellerReceived => 'Received';

  @override
  String get sellerStepThree => 'Step 3 of 4';

  @override
  String get sellerExpand => 'Show details';

  @override
  String get sellerCollapse => 'Show less';

  @override
  String get sellerBuyerPreview => 'Buyer preview';

  @override
  String get sellerOriginal => 'Original price';

  @override
  String get sellerHandling => 'Special handling';

  @override
  String get sellerOptional => 'Optional';

  @override
  String get sellerMainHint => 'Enter main ingredients';

  @override
  String get sellerReviewed => 'Information reviewed by the store.';

  @override
  String get sellerDate => 'Date';

  @override
  String get sellerHour => 'Time';

  @override
  String get sellerMade => 'Prepared or cooked';

  @override
  String get sellerLimit => 'Store’s consume-by time';

  @override
  String get sellerSameDay => 'Same-day pickup · WIB';

  @override
  String get sellerNote => 'Store note';

  @override
  String get sellerInstructions => 'Customer instructions';

  @override
  String get sellerCopy => 'Offer again';

  @override
  String get sellerCopyLock =>
      'Copied draft · Name and prices cannot be changed here.';

  @override
  String get sellerNewQuantity => 'New pack quantity';

  @override
  String get sellerCopyTime =>
      'The times and quantity apply only to this copy.';

  @override
  String get sellerCheckDraft => 'Check draft';

  @override
  String get merchantOrdersHandledTitle => 'All caught up';

  @override
  String merchantOrdersPickupTotal(int count) {
    return 'Sample packages picked up today: $count.';
  }

  @override
  String get merchantOrdersViewCompleted => 'View completed orders';

  @override
  String get pickupSimulateDenied => 'Camera help';

  @override
  String get pickupPermissionTitle => 'Camera access denied';

  @override
  String get pickupPermissionPrompt =>
      'Allow camera access to scan a pickup code.';

  @override
  String get pickupPermissionSettings => 'Open settings';

  @override
  String get pickupPermissionDemoTitle => 'Camera access';

  @override
  String get pickupPermissionDemoBody =>
      'Use a pickup code to continue without the camera.';

  @override
  String get pickupPermissionOrCode => 'Or enter a code';

  @override
  String get pickupPermissionHint => 'You can use a code without a camera.';

  @override
  String get uiMerchantVerificationManualFallback =>
      'Enter a code without a camera';

  @override
  String get uiMerchantVerificationAlreadyUsed =>
      'This sample code cannot be used again.';

  @override
  String get uiMerchantVerificationUnpaidStatus => 'Not paid (sample)';

  @override
  String get merchantDemoCashier => 'Recorded by cashier';

  @override
  String get merchantReviewTitle => 'Review offer';

  @override
  String get merchantReviewSubtitle =>
      'Double-check the offer details in this draft.';

  @override
  String get merchantReviewDraft => 'Draft · Not visible to customers';

  @override
  String merchantReviewPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packs in this draft',
      one: '1 pack in this draft',
    );
    return '$_temp0';
  }

  @override
  String get merchantReviewDetails => 'Offer details';

  @override
  String get merchantReviewPickup => 'Pickup';

  @override
  String get merchantReviewPreparation => 'Preparation time';

  @override
  String get merchantReviewConsumeBy => 'Store-provided consume-by time';

  @override
  String get merchantReviewStorage => 'Storage';

  @override
  String get merchantReviewAllergens => 'Ingredients & allergens';

  @override
  String get merchantReviewMissing => 'Not entered';

  @override
  String get merchantReviewPreviewNote =>
      'Edit your draft in the editor before publishing.';

  @override
  String get merchantReviewBack => 'Back to draft';

  @override
  String get merchantReviewUnavailable => 'Open from the offer editor.';

  @override
  String get merchantReviewOpen => 'Review draft';

  @override
  String get closedSold => 'Sold out';

  @override
  String get closedZero => '0 left';

  @override
  String closedQueue(int count) {
    return '$count store orders in preparation';
  }

  @override
  String closedOrderLink(int count) {
    return 'View orders ($count)';
  }

  @override
  String get closedRepeatBread => 'Offer bread again';

  @override
  String get closedEnd => 'Ended at 20:00 WIB · 3 packs unsold';

  @override
  String get closedLimit => 'Store consumption deadline · 21:00 WIB';

  @override
  String get closedTip =>
      'The end of the pickup window closes the offer. Check the food’s condition again before making a new offer.';

  @override
  String get publishedEntry => 'View offer';

  @override
  String get publishedTitle => 'Offer published';

  @override
  String get publishedNote => 'This offer appears on the buyer home page.';

  @override
  String get publishedReset => 'Reset stock';

  @override
  String get publishedStock => 'Adjust remaining stock';

  @override
  String get publishedLess => 'Decrease stock';

  @override
  String get publishedMore => 'Increase stock';

  @override
  String get publishedShare => 'Share';

  @override
  String get publishedShareNote => 'Share with customers';

  @override
  String get publishedBuyer => 'Preview buyer view';

  @override
  String publishedAvailable(int count) {
    return '$count packages available';
  }

  @override
  String get merchantReviewPublish => 'Publish offer';

  @override
  String get merchantReviewChecked =>
      'I checked the price, stock and food information.';

  @override
  String get merchantManageTitle => 'Manage offer';

  @override
  String get merchantManageMerchant => 'Toko Roti Sore · Medan (sample)';

  @override
  String get merchantManageDemo => 'Store simulation · sample data and stock';

  @override
  String get merchantManageActive => 'Active';

  @override
  String get merchantManagePaused => 'Paused';

  @override
  String get merchantManageActiveTitle => 'Active offer';

  @override
  String get merchantManagePausedTitle => 'Offer paused';

  @override
  String get merchantManageActiveDescription =>
      'This offer appears on the buyer home page.';

  @override
  String get merchantManagePausedDescription => 'New orders are paused.';

  @override
  String get merchantManageDismiss => 'Dismiss notice';

  @override
  String get merchantManageAvailable => 'Available';

  @override
  String get merchantManageReserved => 'Reserved';

  @override
  String get merchantManageSampleStats =>
      'Sample counts · stock cannot be changed here';

  @override
  String get merchantManageDetails => 'Offer details';

  @override
  String get merchantManagePickup => 'Pickup 18:00–20:00 WIB';

  @override
  String get merchantManageConsume => 'Store deadline · 14 Dec · 21:00 WIB';

  @override
  String get merchantManageStorage => 'Chilled (0–4°C)';

  @override
  String get merchantManagePause => 'Pause offer';

  @override
  String get merchantManageResume => 'Resume offer';

  @override
  String get merchantManagePauseQuestion => 'Pause offer?';

  @override
  String get merchantManagePauseExplanation =>
      'New orders will be blocked until this offer resumes.';

  @override
  String get merchantManageCancel => 'Cancel (keep active)';

  @override
  String get merchantManageBack => 'Back to surplus';

  @override
  String get merchantManageUnavailable => 'Offer not found.';

  @override
  String merchantManagePauseOrders(int count) {
    return '$count packages are reserved. Existing orders remain valid.';
  }

  @override
  String merchantManagePauseSchedule(String deadline) {
    return 'Pickup still ends at $deadline WIB.';
  }

  @override
  String get merchantManageCollected => 'Collected';

  @override
  String get merchantManageEdit => 'Edit offer';

  @override
  String get merchantManageEditHint => 'This sample offer cannot be edited.';

  @override
  String get merchantManageOrdersHint =>
      'Sample orders are not linked to this offer.';

  @override
  String get merchantManageHandling => 'Carry in an insulated bag.';

  @override
  String merchantManageOrders(int count) {
    return 'View orders ($count)';
  }

  @override
  String get merchantManageMixed => '1 active · 1 paused';

  @override
  String get merchantManagePausedStock => '5 active packages · 3 paused';

  @override
  String get merchantSetupTitle => 'Set up shop';

  @override
  String get merchantSetupSave => 'Save';

  @override
  String get merchantSetupIntro =>
      'Store setup preview. This does not change a shop account.';

  @override
  String get merchantSetupStoreName => 'Roti Sore Bakery';

  @override
  String get merchantSetupRegion => 'Medan, North Sumatra';

  @override
  String merchantSetupProgress(int completed) {
    return '$completed of 3 sections complete';
  }

  @override
  String get merchantSetupProfile => 'Shop profile';

  @override
  String get merchantSetupProfileHelp => 'Store name and contact';

  @override
  String get merchantSetupPickupLocation => 'Pickup location';

  @override
  String get merchantSetupPickupLocationHelp => 'Medan, North Sumatra';

  @override
  String get merchantSetupHours => 'Pickup hours';

  @override
  String get merchantSetupStart => 'Start';

  @override
  String get merchantSetupEnd => 'End';

  @override
  String get merchantSetupZone => 'Store time zone · WIB (UTC+7)';

  @override
  String get merchantSetupDirections => 'Instructions for customers';

  @override
  String get merchantSetupExampleDirections =>
      'Collect at the cashier. Give your order code.';

  @override
  String get merchantSetupLocalOnly =>
      'These hours are kept only while the shop preview is open.';

  @override
  String get merchantSetupRangeError =>
      'End time must be after start time on the same day.';

  @override
  String get merchantSetupSaved => 'Store setup saved.';

  @override
  String get merchantSetupSaveContinue => 'Save and continue';

  @override
  String get merchantSetupLater => 'Continue later';

  @override
  String get merchantSetupSaveUnavailable => 'Open setup from the store page.';

  @override
  String get merchantSetupEditHelp =>
      'Profile and location are examples. You can edit pickup hours and customer instructions.';

  @override
  String get merchantResultsTitle => 'Store results';

  @override
  String get merchantResultsStore => 'Toko Roti Sore in Medan';

  @override
  String get merchantResultsStoreButton => 'Store';

  @override
  String get merchantResultsStoreUnavailable =>
      'Store profile is unavailable in this preview.';

  @override
  String get merchantResultsDay => 'Day';

  @override
  String get merchantResultsWeek => 'Week';

  @override
  String get merchantResultsMonth => 'Month';

  @override
  String get merchantResultsCustom => 'Custom';

  @override
  String get merchantResultsPeriodExample => 'Select date range';

  @override
  String get merchantResultsRevenue => 'Total revenue';

  @override
  String get merchantResultsPackages => 'Packages sold';

  @override
  String get merchantResultsSaved => 'Saved';

  @override
  String get merchantResultsUnavailable => 'No data yet';

  @override
  String get merchantResultsEmptyTitle => 'No pickups in this period yet';

  @override
  String get merchantResultsEmptyDescription =>
      'Results will appear when pickup data is available.';

  @override
  String get merchantResultsViewOrders => 'View active orders';

  @override
  String get merchantResultsChangePeriod => 'Change period';

  @override
  String get merchantResultsDemoNotice =>
      'Store preview: no measured transaction or impact data is available.';

  @override
  String get merchantResultsWeekDemo =>
      'Simulation data. These are not real store results.';

  @override
  String get merchantResultsWeekAchievements => 'Period results';

  @override
  String get merchantResultsWeekPicked => 'surplus packages picked up';

  @override
  String merchantResultsWeekOffered(String collected, String offered) {
    return '$collected of $offered packages picked up';
  }

  @override
  String merchantResultsWeekNotPicked(String count) {
    return '$count packages not picked up';
  }

  @override
  String get merchantResultsWeekReviewOffers => 'Review offers';

  @override
  String get merchantResultsWeekDaily => 'Packages picked up per day';

  @override
  String merchantResultsWeekDayValue(String day, String count) {
    return '$day: $count pickups';
  }

  @override
  String get merchantResultsWeekValue => 'Pickup value';

  @override
  String get merchantResultsWeekRate => 'Pickup rate';

  @override
  String get merchantResultsWeekCarbon => 'Carbon impact';

  @override
  String get merchantResultsWeekNotCalculated => 'Not calculated';

  @override
  String get merchantResultsWeekCarbonExplanation =>
      'No verified weight data or calculation method.';

  @override
  String merchantResultsWeekRange(String start, String end) {
    return '$start through $end';
  }

  @override
  String get merchantIngredientsTitle => 'Ingredients & Allergens';

  @override
  String get merchantIngredientsStep => 'Step 3 of 4 · Ingredients & allergens';

  @override
  String get merchantIngredientsNotice =>
      'Merchant preview · Unverified sample entries';

  @override
  String get merchantIngredientsMain => 'Main ingredients';

  @override
  String get merchantIngredientsMainHint => 'Enter the main ingredients';

  @override
  String get merchantIngredientsSpecial => 'Special ingredients & handling';

  @override
  String get merchantIngredientsSpecialHint => 'Note (optional)';

  @override
  String get merchantIngredientsAllergens => 'Contains allergens';

  @override
  String get merchantIngredientsAllergenHint =>
      'Select all allergens (required).';

  @override
  String get merchantIngredientsWheat => 'Wheat';

  @override
  String get merchantIngredientsMilk => 'Milk';

  @override
  String get merchantIngredientsEgg => 'Egg';

  @override
  String get merchantIngredientsPeanut => 'Peanuts';

  @override
  String get merchantIngredientsSoy => 'Soy';

  @override
  String get merchantIngredientsSeafood => 'Seafood';

  @override
  String get merchantIngredientsNone => 'No allergens listed';

  @override
  String get merchantIngredientsCross => 'Cross-contact';

  @override
  String get merchantIngredientsCrossSelect => 'Select status';

  @override
  String get merchantIngredientsCrossUnknown => 'Unknown';

  @override
  String get merchantIngredientsCrossPossible => 'Possible';

  @override
  String get merchantIngredientsAllergenCaution =>
      'A blank selection does not mean allergen-free.';

  @override
  String get merchantIngredientsConfirmed =>
      'I have reviewed this information.';

  @override
  String get merchantIngredientsNext => 'Review offer';

  @override
  String get merchantIngredientsSaved => 'Ingredient draft saved.';

  @override
  String get merchantIngredientsRequired => 'Enter the main ingredients first.';

  @override
  String get merchantIngredientsAllergenRequired =>
      'Select allergens or indicate that none are listed.';

  @override
  String get merchantIngredientsReviewRequired =>
      'Confirm you have reviewed this information.';

  @override
  String get merchantIngredientsNextUnavailable =>
      'Offer review is unavailable from this page.';

  @override
  String get merchantIngredientsClear => 'Clear selection';

  @override
  String get merchantIngredientsCrossHint =>
      'Possible unintended allergen exposure';

  @override
  String get merchantUsedTitle => 'Code already used';

  @override
  String get merchantUsedBody => 'This order was already collected.';

  @override
  String get merchantUsedStatus => 'Collected';

  @override
  String get merchantUsedClear => 'Clear';

  @override
  String get merchantUsedScan => 'Scan QR';

  @override
  String get merchantCheckTitle => 'Check Code';

  @override
  String get merchantModeLabel => 'Store mode';

  @override
  String get merchantFinalStep => 'Step 4 of 4 · Check again';

  @override
  String get merchantFinalPreview => 'Customer card preview';

  @override
  String get merchantFinalDetails => 'Details & stock';

  @override
  String get merchantFinalTiming => 'Pickup & storage';

  @override
  String get merchantFinalSave => 'Back to draft';

  @override
  String get merchantFinalPublish => 'Publish offer';

  @override
  String get merchantFinalUnavailable =>
      'Store preview · Publishing is unavailable.';

  @override
  String get merchantFinalEdit => 'Change';

  @override
  String get merchantFinalPickup => 'Pickup';

  @override
  String get merchantFinalPrice => 'Surplus';

  @override
  String get merchantFinalNormal => 'Regular';

  @override
  String get merchantFinalStock => 'Stock';

  @override
  String merchantFinalPackages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packs',
      one: '1 pack',
    );
    return '$_temp0';
  }

  @override
  String merchantFinalRemaining(int count) {
    return '$count left';
  }

  @override
  String get uiWhoAreYouSigningInAs => 'Who are you signing in as?';

  @override
  String get uiWhichAccountWouldYouLike => 'Which account would you like?';

  @override
  String get uiChooseHowYouWantToUseTheApp =>
      'Choose how you want to use the app.';

  @override
  String get uiChooseTheTypeOfAccountToCreate =>
      'Choose the type of account to create.';

  @override
  String get uiRememberMyChoiceOnThisDevice =>
      'Remember my choice on this device';

  @override
  String get uiBuyer => 'Buyer';

  @override
  String get uiStorePartner => 'Store partner';

  @override
  String get uiFindAndOrderFood => 'Find and order food.';

  @override
  String get uiManageStockAndOrders => 'Manage stock and orders.';

  @override
  String get uiSwitchRolesFromYourProfile => 'Switch roles from your profile.';

  @override
  String get uiChooseARoleThenEnterYourDetails =>
      'Choose a role, then enter your details.';

  @override
  String get uiSwitchRoles => 'Switch roles';

  @override
  String get uiChooseAnAccount => 'Choose an account';

  @override
  String get uiChooseAnAccountToContinue => 'Choose an account to continue.';

  @override
  String get uiBackToSignInOptions => 'Back to sign-in options';

  @override
  String get uiStoreName => 'Store name';

  @override
  String get uiIncorrectCodeTryAgain => 'Incorrect code. Try again.';

  @override
  String get uiVerificationCode5102 => 'Verification code: 5102';

  @override
  String get uiEmailAlreadyInUse => 'Email already in use.';

  @override
  String get uiNoFavoriteStores => 'No favorite stores.';

  @override
  String get uiNoFavoriteFoods => 'No favorite foods.';

  @override
  String get uiFavoriteStore => 'Favorite store';

  @override
  String get uiThankYouForSavingFoodWithRaihanBakeryCake =>
      'Thank you for saving food with Raihan Bakery & Cake.';

  @override
  String get uiPrivacy => 'Privacy';

  @override
  String get uiDataInTheApp => 'Data in the app';

  @override
  String get uiHowYourDataIsUsed => 'How your data is used';

  @override
  String get uiAccountInformation => 'Account information';

  @override
  String get uiManageYourNamePhotoAndPhoneNumberInEdit =>
      'Manage your name, photo and phone number in Edit profile.';

  @override
  String get uiOnThisDevice => 'On this device';

  @override
  String get uiThisDeviceCanRememberYourLanguageAndRole =>
      'This device can remember your language and role.';

  @override
  String get uiAccountSecurity => 'Account security';

  @override
  String get uiKeepYourPasswordAndVerificationCodesPrivate =>
      'Keep your password and verification codes private.';

  @override
  String get uiTermsOfUse => 'Terms of use';

  @override
  String get uiAboutTheService => 'About the service';

  @override
  String get uiSummaryForUsers => 'Summary for users';

  @override
  String get uiChooseBuyerOrStorePartnerToSuitYourNeeds =>
      'Choose Buyer or Store partner to suit your needs.';

  @override
  String get uiOrdersAndPayments => 'Orders and payments';

  @override
  String get uiCheckTheQuantityTotalPaymentMethodAndPickupDeadline =>
      'Check the quantity, total, payment method and pickup deadline before ordering.';

  @override
  String get uiCheckTheIngredientsAllergensAndStorageInstructionsFromThe =>
      'Check the ingredients, allergens and storage instructions from the store before ordering.';

  @override
  String get uiNoNotificationsYet => 'No notifications yet.';

  @override
  String get uiOrderBeingPrepared => 'Order being prepared';

  @override
  String get uiStoreContact => 'Store contact';

  @override
  String get uiNoOrdersToPrepare => 'No orders to prepare.';

  @override
  String get uiOrderChat => 'Order chat';

  @override
  String get uiEnterThe6DigitPickupCode => 'Enter the 6-digit pickup code.';

  @override
  String get uiPickupCodeNotFound => 'Pickup code not found.';

  @override
  String get uiThisOrderIsStillBeingPrepared =>
      'This order is still being prepared.';

  @override
  String get uiVerifyPickup => 'Verify pickup';

  @override
  String get uiVerifyBeforeHandingOverFood => 'Verify before handing over food';

  @override
  String get uiScanCode => 'Scan code';

  @override
  String get uiOrEnterTheBuyerSCode => 'or enter the buyer\'s code';

  @override
  String get uiNoCodeReadyToScan => 'No code ready to scan';

  @override
  String get uiEnterTheBuyerSCodeManually =>
      'Enter the buyer\'s code manually.';

  @override
  String get uiCheckAllSixDigits => 'Check all six digits.';

  @override
  String get uiCodeMatchedOrder => 'Code matched · Order';

  @override
  String get uiReadyForPickup => 'Ready for pickup';

  @override
  String get uiQrisPayment => 'QRIS payment';

  @override
  String get uiUnpaid => 'Unpaid';

  @override
  String get uiTheFoodAndQuantityMatch => 'The food and quantity match.';

  @override
  String get uiPaymentReceived => 'Payment received.';

  @override
  String get uiConfirmHandoff => 'Confirm handoff';

  @override
  String get uiPickupSuccessful => 'Pickup successful';

  @override
  String get uiReceivedBy => 'received by';

  @override
  String get uiConfirmationTime => 'Confirmation time';

  @override
  String get uiOrderCompleteThePickupCodeHasBeenUsed =>
      'Order complete. The pickup code has been used.';

  @override
  String get uiThisCodeCannotBeReused => 'This code cannot be reused.';

  @override
  String get uiCheckTheStatusBeforeTryingAgain =>
      'Check the status before trying again.';

  @override
  String get uiAwaitingStatusCheck => 'Awaiting status check';

  @override
  String get uiDraftDetailsAreComplete => 'Draft details are complete.';

  @override
  String get uiThePricesStockAndFoodInformationAreCorrect =>
      'The prices, stock and food information are correct.';

  @override
  String get uiCompleteCustomerInstructionsAndCrossContactInformation =>
      'Complete customer instructions and cross-contact information.';

  @override
  String get uiPleaseCheckTheOfferDetailsAgain =>
      'Please check the offer details again.';

  @override
  String get uiPleasePackSeparately => 'Please pack separately.';

  @override
  String get uiMakeSureYouCanArriveOnTime =>
      'Make sure you can arrive on time.';

  @override
  String get uiPickupTermsLabel => 'Pickup terms';

  @override
  String get uiArriveBeforeThePickupDeadlineAndShowTheCashier =>
      'Arrive before the pickup deadline and show the cashier your code.';

  @override
  String get uiIAgreeToThePickupTerms => 'I agree to the pickup terms';

  @override
  String get uiPaymentUnsuccessful => 'Payment unsuccessful';

  @override
  String get uiPaymentHasNotBeenProcessedOrConfirmedPleaseTry =>
      'Payment has not been processed or confirmed. Please try again.';

  @override
  String get uiChooseAPaymentMethodForThisOrder =>
      'Choose a payment method for this order.';

  @override
  String get uiUseQris => 'Use QRIS';

  @override
  String get uiQrPayment => 'QR payment';

  @override
  String get uiCheckingPayment => 'Checking payment';

  @override
  String get uiOrderDetailsComplete => 'Order details complete';

  @override
  String get uiCheckingPaymentStatus => 'Checking payment status';

  @override
  String get uiAwaitingStoreConfirmation => 'Awaiting store confirmation';

  @override
  String get uiPaymentReceipt => 'Payment receipt';

  @override
  String get uiPaymentSuccessful => 'Payment successful';

  @override
  String get uiTheStoreIsPreparingYourOrder =>
      'The store is preparing your order.';

  @override
  String get uiShowTheCashierYourPickupCode =>
      'Show the cashier your pickup code.';

  @override
  String get uiViewOrder => 'View order';

  @override
  String get uiTime => 'Time';

  @override
  String get uiPricePerPack => 'Price per pack';

  @override
  String get uiNoMatchingOrders => 'No matching orders.';

  @override
  String get uiActiveOrders => 'Active orders';

  @override
  String get uiSearchByProductOrStore => 'Search by product or store';

  @override
  String get uiCancelOrder => 'Cancel order';

  @override
  String get uiCancelThisOrder => 'Cancel this order?';

  @override
  String get uiShowThisCodeToTheCashier => 'Show this code to the cashier.';

  @override
  String get uiPickupDeadline => 'Pickup deadline';

  @override
  String get uiPickupTimeLabel => 'Pickup time';

  @override
  String get uiSubtotal => 'Order subtotal';

  @override
  String get uiPickUpBefore => 'Pick up before';

  @override
  String get uiReasonForCancellationChangeOfPlans =>
      'Reason for cancellation: Change of plans';

  @override
  String get uiPaid => 'Paid';

  @override
  String get uiViewReportStatus => 'View report status';

  @override
  String get uiShowCode => 'Show code';

  @override
  String get uiAtTheCounterBefore => 'at the counter before';

  @override
  String get uiCheckYourOrderStatusOrMessageTheStore =>
      'Check your order status or message the store.';

  @override
  String get uiCheckThePickupAddressAndContactTheStore =>
      'Check the pickup address and contact the store.';

  @override
  String get uiReportTheIssueAndIncludeYourOrderDetails =>
      'Report the issue and include your order details.';

  @override
  String get uiCheckYourTransactionHistoryBeforeTryingAgain =>
      'Check your transaction history before trying again.';

  @override
  String get ui26October2026 => '26 October 2026';

  @override
  String get ui14December2026 => '14 December 2026';

  @override
  String get ui14Dec20261915Wib => '14 Dec 2026 · 19:15 WIB';

  @override
  String get uiCollectedAt1948Wib => 'Collected at 19:48 WIB';

  @override
  String get uiReviewed => 'Reviewed';

  @override
  String get uiThanksForSavingFood => 'Thanks for saving food.';

  @override
  String get uiUsed => 'Used';

  @override
  String get uiReviewSubmitted => 'Review submitted';

  @override
  String get uiRemovePhoto => 'Remove photo';

  @override
  String get uiPhotoReadyToAttach => 'Photo ready to attach.';

  @override
  String get uiAllFieldsAreComplete => 'All fields are complete.';

  @override
  String get uiPhotoOptional => 'Photo · Optional';

  @override
  String get uiIReceivedOnlyOneOfTheTwoPacks =>
      'I received only one of the two packs.';

  @override
  String get uiNoReportForThisOrder => 'No report for this order.';

  @override
  String get uiConfirmReceipt => 'Confirm receipt';

  @override
  String get uiHasTheStoreResolvedYourIssue =>
      'Has the store resolved your issue?';

  @override
  String get uiConfirm => 'Confirm';

  @override
  String get uiAttachment => 'Attachment';

  @override
  String get uiReply => 'Reply';

  @override
  String get uiCancel => 'Cancel';

  @override
  String get uiSend => 'Send';

  @override
  String get uiReportOptions => 'Report options';

  @override
  String get uiRequest => 'Request';

  @override
  String get ui1Attachment => '1 attachment';

  @override
  String get uiPhotoUploadFailed => 'Photo upload failed';

  @override
  String get uiYouCanContinueWithoutAPhoto =>
      'You can continue without a photo.';

  @override
  String get uiReplacementReceived => 'Replacement received';

  @override
  String get uiCustomerConfirmation => 'Customer confirmation';

  @override
  String get uiReturnedDirectlyByTheStore => 'Returned directly by the store';

  @override
  String get uiUpToOnePhoto => 'Up to one photo.';

  @override
  String get uiPackagePhoto => 'Package photo';

  @override
  String get uiNoPhotoReplyWithTheNumberOfPacksReceived =>
      'No photo? Reply with the number of packs received.';

  @override
  String get uiTheStoreRequestedAPhotoOfTheLabelOr =>
      'The store requested a photo of the label or packaging.';

  @override
  String get uiResendLabel => 'Resend';

  @override
  String get uiSendWithoutPhoto => 'Send without photo';

  @override
  String get uiSubmitReport => 'Submit report';

  @override
  String get uiPleaseWait => 'Please wait.';

  @override
  String get uiCheckYourDetailsAndTryAgain =>
      'Check your details and try again.';

  @override
  String get uiCheckTheDetailsOfYourReport =>
      'Check the details of your report.';

  @override
  String get uiSending => 'Sending…';

  @override
  String get uiReportNotSent => 'Report not sent';

  @override
  String get uiPendingSubmission => 'Pending submission';

  @override
  String get uiAttachmentIssue => 'Attachment issue';

  @override
  String get uiDetailsAreBeingCheckedWithTheStore =>
      'Details are being checked with the store.';

  @override
  String get uiAwaitingTheStoreSDecision => 'Awaiting the store’s decision.';

  @override
  String get uiPacks => 'packs';

  @override
  String get uiOutOf => 'out of';

  @override
  String get uiStars => 'stars';

  @override
  String get ui14Dec1955Wib => '14 Dec · 19:55 WIB';

  @override
  String get ui14Dec1957Wib => '14 Dec · 19:57 WIB';

  @override
  String get ui14Dec2005Wib => '14 Dec · 20:05 WIB';

  @override
  String get ui14Dec2018Wib => '14 Dec · 20:18 WIB';

  @override
  String get ui14Dec2020Wib => '14 Dec · 20:20 WIB';

  @override
  String get uiAllergens => 'Allergens';

  @override
  String get uiPickUp => 'Pick up';

  @override
  String get uiPickUpToday => 'Pick up today';

  @override
  String get uiPickUpBy => 'Pick up by';

  @override
  String get uiAreaNotFound => 'Area not found.';

  @override
  String get uiResetFiltersLabel => 'Reset filters';

  @override
  String get uiShareInChat => 'Share in chat';

  @override
  String get uiShareProduct => 'Share product';

  @override
  String get uiIngredientsAllergensStorage =>
      'Ingredients, allergens & storage';

  @override
  String get uiOpenProfile => 'Open profile';

  @override
  String get uiOpenNowLabel => 'Open now';

  @override
  String get uiFindAnArea => 'Find an area';

  @override
  String get uiOrderNote => 'Order note';

  @override
  String get uiStoreChatNotFound => 'Store chat not found.';

  @override
  String get uiTryADifferentFoodKeyword => 'Try a different food keyword.';

  @override
  String get uiCustomerSupport => 'Customer support';

  @override
  String get uiProductDetails => 'Product details';

  @override
  String get uiDrafts => 'Drafts';

  @override
  String get uiChooseEmoji => 'Choose emoji';

  @override
  String get uiMatchingResults => 'Matching results';

  @override
  String get uiInformationFromTheStore => 'Information from the store';

  @override
  String get uiMaximumDistance => 'Maximum distance';

  @override
  String get uiIfRefrigeratedAsDirectedByTheStore =>
      'If refrigerated as directed by the store.';

  @override
  String get uiNumberOfPacks => 'Number of packs';

  @override
  String get uiReconnectToPublishTheOffer => 'Reconnect to publish the offer.';

  @override
  String get uiSendMessage => 'Send message';

  @override
  String get uiDecreaseQuantity => 'Decrease quantity';

  @override
  String get uiAttachOrder => 'Attach order';

  @override
  String get uiAttachProduct => 'Attach product';

  @override
  String get uiViewOrderCode => 'View order code →';

  @override
  String get uiMyLocationLabel => 'My location';

  @override
  String get uiMin => 'min';

  @override
  String get uiNameEmailCom => 'name@email.com';

  @override
  String get uiConnected => 'Connected';

  @override
  String get uiOfferOptions => 'Offer options';

  @override
  String get uiPopularSearches => 'Popular searches';

  @override
  String get uiPickupNotFound => 'Pickup not found.';

  @override
  String get uiRefund => 'Refund';

  @override
  String get uiFoodReplacement => 'Food replacement';

  @override
  String get uiMyOrders => 'My orders';

  @override
  String get uiOrderNotFound => 'Order not found.';

  @override
  String get uiActiveProducts => 'active products';

  @override
  String get uiQrisPaymentLabel => 'QRIS payment';

  @override
  String get uiGarlicButterAndCheeseToast => 'Garlic butter and cheese toast';

  @override
  String get uiGreatBreadAndQuickPickup => 'Great bread and quick pickup.';

  @override
  String get uiSoldOut => 'Sold out';

  @override
  String get uiIncreaseQuantity => 'Increase quantity';

  @override
  String get uiAddProductToCart => 'Add product to cart';

  @override
  String get uiAskTheStore => 'Ask the store';

  @override
  String get uiAskTheShop => 'Ask the shop';

  @override
  String get uiNoMatchingConversations => 'No matching conversations.';

  @override
  String get uiNoMatchingStores => 'No matching stores.';

  @override
  String get uiTotalAmount => 'Total amount';

  @override
  String get uiShowYourOrderCodeAtTheCounter =>
      'Show your order code at the counter.';

  @override
  String get uiReviewNotFound => 'Review not found.';

  @override
  String get uiSortByLabel => 'Sort by';

  @override
  String get uiVincent5Stars => 'Vincent · 5 stars';

  @override
  String uiResultsForArg0(String arg0) {
    return 'Results for “$arg0”';
  }

  @override
  String uiShowArg0Offers(String arg0) {
    return 'Show $arg0 offers';
  }

  @override
  String uiArg0Offers(String arg0) {
    return '$arg0 offers';
  }

  @override
  String uiArg0PacksLeft(String arg0) {
    return '$arg0 packs left';
  }

  @override
  String uiArg0Stores(String arg0) {
    return '$arg0 stores';
  }

  @override
  String uiPickUpArg0(String arg0) {
    return 'Pick up $arg0';
  }

  @override
  String uiArg0Reviews(String arg0) {
    return '$arg0 reviews';
  }

  @override
  String uiArg0PacksArg1(String arg0, String arg1) {
    return '$arg0 packs · $arg1';
  }

  @override
  String get uiNearby => 'Nearby';

  @override
  String get uiAddToFavorites => 'Add to favorites';

  @override
  String get uiRemoveFromFavorites => 'Remove from favorites';

  @override
  String get uiOpen => 'Open';

  @override
  String get uiCopyFailedTryAgain => 'Copy failed. Try again.';

  @override
  String get uiProductInformationCopied => 'Product information copied.';

  @override
  String get uiStoreNameCopied => 'Store name copied.';

  @override
  String get uiProductAddedToCart => 'Product added to cart.';

  @override
  String get uiCartQuantityLimitReached => 'Cart quantity limit reached.';

  @override
  String get uiQuantityExceedsAvailableStock =>
      'Quantity exceeds available stock.';

  @override
  String get uiHiYourOrderIsReady => 'Hi! Your order is ready.';

  @override
  String get uiIVeArrived => 'I\'ve arrived.';

  @override
  String get uiPleaseShowYourOrderCodeAtTheCounter =>
      'Please show your order code at the counter.';

  @override
  String get uiHiAnyQuestionsAboutThisProduct =>
      'Hi! Any questions about this product?';

  @override
  String get uiThankYouWeLlCheckOnThat => 'Thank you. We’ll check on that.';

  @override
  String get uiIsThisCroissantPreparedInAnAreaThatAlso =>
      'Is this croissant prepared in an area that also handles nuts?';

  @override
  String get uiIsThisProductPreparedInAnAreaThatAlso =>
      'Is this product prepared in an area that also handles nuts?';

  @override
  String get uiCrossContactIsPossible => 'Cross-contact is possible.';

  @override
  String get uiWheatMilkEggs => 'Wheat, milk, eggs';

  @override
  String get uiInASealedPackage => 'In a sealed package';

  @override
  String get uiFollowTheInstructionsOnTheStoreSPackaging =>
      'Follow the instructions on the store’s packaging.';

  @override
  String get uiHiHowCanWeHelpWithYourOrder =>
      'Hi! How can we help with your order?';

  @override
  String get uiIMAtTheStoreButTheOrderIsn =>
      'I’m at the store, but the order isn’t ready.';

  @override
  String uiPickupLocationArg0(String arg0) {
    return 'Pickup location: $arg0';
  }

  @override
  String uiPickUpByArg0(String arg0) {
    return 'Pick up by $arg0';
  }

  @override
  String get uiProducts => 'products';

  @override
  String get ui2Products => '2 products';

  @override
  String get ui1Product => '1 product';

  @override
  String get uiPickUp19302030 => 'Pick up 19:30–20:30';

  @override
  String get uiLimitOf10PerSelectionChangeTheQuantityIn =>
      'Limit of 10 per selection. Change the quantity in your cart.';

  @override
  String get uiChicken => 'Chicken';

  @override
  String get uiBread => 'Bread';

  @override
  String get uiSotoSoup => 'Soto soup';

  @override
  String merchantOfferSavingsAmount(String amount) {
    return 'Save $amount per pack';
  }

  @override
  String get uiMawarCoconutBunsPackOf5 => 'Mawar Coconut Buns (Pack of 5)';

  @override
  String get ui1PackMissing => '1 pack missing';

  @override
  String get uiWheatMilk => 'Wheat, milk';

  @override
  String get uiWheatEgg => 'Wheat, egg';

  @override
  String get uiSoy => 'Soy';

  @override
  String get uiWheatFlourMilkEggsButterSugarYeastCream =>
      'Wheat flour, milk, eggs, butter, sugar, yeast, cream.';

  @override
  String get uiWheatFlourMilkEggsButterSugarChocolate =>
      'Wheat flour, milk, eggs, butter, sugar, chocolate.';

  @override
  String get uiWheatFlourCoconutMilkEggsSugar =>
      'Wheat flour, coconut, milk, eggs, sugar.';

  @override
  String get uiWheatFlourGarlicCheeseButter =>
      'Wheat flour, garlic, cheese, butter.';

  @override
  String get uiWheatFlourEggsChickenFlossMilk =>
      'Wheat flour, eggs, chicken floss, milk.';

  @override
  String get uiRiceOffalSotoBrothSoySauce =>
      'Rice, offal, soto broth, soy sauce.';

  @override
  String get uiChickenWheatFlourEggs => 'Chicken, wheat flour, eggs.';

  @override
  String get uiRiceChickenBeefCoconutMilkSoySauce =>
      'Rice, chicken, beef, coconut milk, soy sauce.';

  @override
  String get uiUseACoolerBagAndRefrigeratePromptly =>
      'Use a cooler bag and refrigerate promptly.';

  @override
  String get uiKeepTheCreamFillingChilled => 'Keep the cream filling chilled.';

  @override
  String get uiChilled04C => 'Chilled (0–4°C)';

  @override
  String get uiChocolateBread => 'Chocolate bread';

  @override
  String ui14DecArg0Wib(String arg0) {
    return '14 Dec · $arg0 WIB';
  }

  @override
  String get buyerOrderLabel => 'Order';

  @override
  String get merchantSetupFill => 'Fill in';

  @override
  String get merchantSetupLocationPrompt => 'Choose a pickup location';

  @override
  String get merchantSetupProfilePrompt =>
      'Enter store name and contact details';

  @override
  String get uiBankTransfer => 'Bank transfer';

  @override
  String get uiSelectThisPayment => 'Use this method';

  @override
  String get uiConfirmCancel => 'Cancel order';

  @override
  String get uiNoActiveOrders => 'No active orders yet';

  @override
  String get uiActiveOrdersHint => 'Orders in progress will appear here.';

  @override
  String get uiNoCompletedOrders => 'No completed orders yet.';

  @override
  String get uiNoChats => 'No conversations yet';

  @override
  String get uiChatsHint => 'Open a product and select Ask the store.';

  @override
  String get uiReadAllChats => 'You’re all caught up.';

  @override
  String get uiFindFood => 'Find food';

  @override
  String get uiHandoffHint =>
      'Your order is complete once the store checks your code and hands it over.';

  @override
  String get welcomeHeadline => 'Save More with\nSurplus Food';

  @override
  String get welcomeDescription =>
      'Choose good food from nearby stores.\nPick it up at the scheduled time.';

  @override
  String get welcomeRegisterNow => 'Register Now';

  @override
  String get welcomeExploreStores => 'Skip to explore stores';

  @override
  String uiDistanceUpTo(String arg0) {
    return 'Distance ≤ $arg0';
  }
}
