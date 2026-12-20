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
  String get uiWantToBrowseByStore => 'Want to browse by store?';

  @override
  String get uiExploreNearbyMerchants => 'Explore nearby merchants';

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
  String get uiContactCustomerSupport => 'Contact Customer Support';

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
    return 'Remove $arg0 from demo favorites';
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
  String get introTitle => 'Save more\nwith surplus\nfood';

  @override
  String get introBody =>
      'Choose unsold food from nearby shops. Collect your order at the time shown.';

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
  String get authFinish => 'Finish demo';

  @override
  String get authForgot => 'Forgot password?';

  @override
  String get authSocial => 'Or continue with';

  @override
  String get authEmailHint => 'name@example.com';

  @override
  String get settingsDevice => 'Account and device';

  @override
  String get settingsRecovery => 'Reset password';

  @override
  String get settingsExamples => 'Sample notifications';

  @override
  String get settingsReset =>
      'These preferences reset when you reopen this page.';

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
  String get merchantLoadingEntry => 'Simulate loading offers';

  @override
  String get merchantOfflineEntry => 'Simulate offline mode';

  @override
  String get merchantOfflineStatus => 'Offline';

  @override
  String get merchantOfflineUpdated => 'Sample data from 18:20 WIB';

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
      'Drafts stay in this session and will not be uploaded.';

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
  String get merchantSurplusDraftEmpty =>
      '1 sample draft · editing unavailable';

  @override
  String get merchantSurplusClosedEmpty => 'No closed offers in this preview';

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
    return '$label, $count sample orders';
  }

  @override
  String get merchantOrdersReadyEmpty =>
      'No orders are ready for pickup in this preview.';

  @override
  String get merchantOrdersCompletedEmpty =>
      'No completed orders in this preview.';

  @override
  String merchantOrdersQueueAlert(int count) {
    return '$count orders to prepare · example';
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
    return '$reference · Sample buyer $buyer';
  }

  @override
  String merchantOrdersProduct(int quantity, String product) {
    return '$product × $quantity';
  }

  @override
  String merchantOrdersPayment(String amount) {
    return '$amount · Pay at store (example)';
  }

  @override
  String get merchantOrdersColdNote => 'Example note: hand over chilled';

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
  String get merchantOfferPhotoHelp =>
      'Select a sample photo for this preview.';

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
  String get merchantOfferPackagesHelp => 'Unreserved packs only (example).';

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
    return 'Draft saved for this session · $time';
  }

  @override
  String get merchantOfferLocalOnly =>
      'Drafts are kept only in the preview session.';

  @override
  String get merchantOfferNext => 'Continue to timing & storage';

  @override
  String get merchantOfferNextUnavailable =>
      'Timing and storage are not available yet. No offer was published.';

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
  String get orderReportDemoKeepDraft => 'Keep draft in this session';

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
  String get merchantTimingLimit => 'Store use-by limit (example)';

  @override
  String get merchantTimingLimitDate => 'Example limit date';

  @override
  String get merchantTimingLimitTime => 'Example limit time';

  @override
  String get merchantTimingCondition =>
      'The example limit refers to the selected storage condition.';

  @override
  String get merchantTimingPickup => 'Example pickup window · WIB';

  @override
  String get merchantTimingSameDay =>
      'Example pickup is on the preparation date.';

  @override
  String get merchantTimingPickupStart => 'Start';

  @override
  String get merchantTimingPickupEnd => 'End';

  @override
  String get merchantTimingStorage => 'Storage since preparation';

  @override
  String get merchantTimingStorageSelect => 'Choose an example condition';

  @override
  String get merchantTimingChilled => 'Chilled (example)';

  @override
  String get merchantTimingFrozen => 'Frozen (example)';

  @override
  String get merchantTimingRoom => 'Room temperature (example)';

  @override
  String get merchantTimingUnknown => 'Not known yet';

  @override
  String get merchantTimingStoreNote => 'Store notes (optional)';

  @override
  String get merchantTimingAfterPickup =>
      'Add your own instructions (optional)';

  @override
  String get merchantTimingCustomerNote =>
      'Example notes for customers (optional)';

  @override
  String get merchantTimingSaved =>
      'Offer details and timing saved for this preview session.';

  @override
  String get merchantTimingNext => 'Continue to ingredients & allergens';

  @override
  String get merchantTimingNextUnavailable =>
      'Ingredients and allergens are not available yet. The offer was not published.';

  @override
  String get merchantTimingIncomplete =>
      'Complete the example dates, times, and storage choice.';

  @override
  String get merchantTimingLimitError =>
      'The example limit must be after preparation.';

  @override
  String get merchantTimingPickupError => 'Pickup must end after it starts.';

  @override
  String get merchantTimingBoundsError =>
      'Example pickup cannot start before preparation and must end before the store’s example limit.';

  @override
  String get merchantTimingEndAfterLimit =>
      'Pickup must end before the store’s example limit.';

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
  String get merchantFailureMenu => 'Merchant preview options';

  @override
  String get merchantFailureEntry => 'Simulate loading failure';

  @override
  String get merchantFailureBack => 'Back to sample offers';

  @override
  String get merchantFailureTitle => 'Couldn’t load offers';

  @override
  String get merchantFailureDescription =>
      'This is a simulated loading failure. Retry returns to the sample list without contacting a server.';

  @override
  String get merchantFailureRetry => 'Retry';

  @override
  String get merchantFailureOpenDraft => 'Open saved drafts';

  @override
  String get merchantFailureNoDraft =>
      'No drafts are saved in this preview session.';

  @override
  String get merchantFailureSupport => 'Contact us (demo)';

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
  String get merchantFailureRetrying =>
      'Retrying the sample list. No server is contacted.';

  @override
  String get merchantFailureSavedDraft => 'Open saved draft (1)';

  @override
  String get merchantEmptyMenu => 'Merchant preview options';

  @override
  String get merchantEmptyEntry => 'Simulate empty surplus';

  @override
  String get merchantEmptyBack => 'Back to sample offers';

  @override
  String get merchantEmptyTitle => 'No active offers';

  @override
  String get merchantEmptyNotice =>
      'An empty Active tab example. The regular offer list is unchanged.';

  @override
  String get merchantEmptyChecklist =>
      'Three things to prepare for the example';

  @override
  String get merchantEmptyPhoto => 'Sample photo and description';

  @override
  String get merchantEmptyTiming => 'Pickup time and consumption limit';

  @override
  String get merchantEmptyPriceQuantity => 'Sample surplus price and quantity';

  @override
  String get merchantEmptyAdd => 'Add food';

  @override
  String get merchantEmptyResume => 'Resume saved draft (1 draft)';

  @override
  String get merchantEmptyNoDraft =>
      'No drafts are saved in this preview session.';

  @override
  String get merchantEmptyReplacementNote =>
      'Saving a new draft replaces the sample draft in this session.';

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
  String get merchantEmptyEditorMissingArtwork =>
      'No sample illustration selected';

  @override
  String get merchantCopyTitle => 'Copied Draft';

  @override
  String get merchantCopyUnpublished => 'Unpublished';

  @override
  String get merchantCopyNotice =>
      'Merchant preview. This is a sample copy, not real stock or an actual offer.';

  @override
  String get merchantCopyBanner => 'Copied to the sample draft';

  @override
  String get merchantCopyClosedSample => 'Pickup window ended';

  @override
  String get merchantCopyEntry => 'Offer again';

  @override
  String get merchantCopyProductName => 'Product name';

  @override
  String get merchantCopySampleName => 'Cream-filled croissant';

  @override
  String get merchantCopyNormalPrice => 'Sample regular price';

  @override
  String get merchantCopyDiscountPrice => 'Sample surplus price';

  @override
  String get merchantCopyDiscount => '50% off';

  @override
  String get merchantCopyBatch => 'Complete the new batch details';

  @override
  String get merchantCopyQuantity => 'Sample pack quantity';

  @override
  String get merchantCopyPrepared => 'Prepared / cooked on';

  @override
  String get merchantCopyLimit => 'Store\'s consumption limit (sample)';

  @override
  String get merchantCopyPickup => 'Sample pickup window · WIB';

  @override
  String get merchantCopyPreparedDate => 'Preparation date';

  @override
  String get merchantCopyPreparedTime => 'Preparation time';

  @override
  String get merchantCopyLimitDate => 'Sample limit date';

  @override
  String get merchantCopyLimitTime => 'Sample limit time';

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
  String get merchantCopyFresh =>
      'Only the sample name and prices are copied. Pickup is on the preparation date.';

  @override
  String get merchantCopySave => 'Save Draft First';

  @override
  String get merchantCopySaved =>
      'Sample draft saved for this preview session.';

  @override
  String get merchantCopyIncomplete =>
      'Enter a positive pack quantity and the sample batch dates and times.';

  @override
  String get merchantCopyLimitOrder =>
      'The sample limit must be after preparation.';

  @override
  String get merchantCopyPickupOrder =>
      'The sample pickup end must be after its start.';

  @override
  String get merchantCopyPickupBounds =>
      'Pickup must start at or after preparation and end before the sample limit.';

  @override
  String get merchantCopyUnavailable =>
      'No offer was published. This button is for preview only.';

  @override
  String get merchantCopyCheck => 'Check sample draft';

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
  String get sellerReceived => 'Received (example)';

  @override
  String get sellerStepThree => 'Step 3 of 4 · Sample draft';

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
  String get sellerReviewed =>
      'The store reviewed these entries in this example.';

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
  String get pickupSimulateDenied => 'Simulate denied permission';

  @override
  String get pickupPermissionTitle => 'Camera access denied';

  @override
  String get pickupPermissionPrompt =>
      'Allow camera access to scan a pickup code.';

  @override
  String get pickupPermissionSettings => 'Open settings';

  @override
  String get pickupPermissionDemoTitle => 'Camera settings preview';

  @override
  String get pickupPermissionDemoBody =>
      'This demo does not open your device settings or request camera access. Enter a sample code to continue.';

  @override
  String get pickupPermissionOrCode => 'Or enter a code';

  @override
  String get pickupPermissionHint =>
      'You can still enter a sample code without the camera.';

  @override
  String get uiMerchantVerificationManualFallback =>
      'Enter a code without a camera';

  @override
  String get uiMerchantVerificationAlreadyUsed =>
      'This sample code cannot be used again.';

  @override
  String get uiMerchantVerificationUnpaidStatus => 'Not paid (sample)';

  @override
  String get merchantDemoCashier => 'Recorded by the sample cashier';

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
  String get merchantReviewMissing => 'Unavailable';

  @override
  String get merchantReviewPreviewNote =>
      'Preview only. Edit the draft in the editor. Publishing is unavailable.';

  @override
  String get merchantReviewBack => 'Back to draft';

  @override
  String get merchantReviewUnavailable =>
      'Open this preview from the offer editor.';

  @override
  String get merchantReviewOpen => 'Review sample draft';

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
  String get closedLimit =>
      'Sample consumption deadline from the store · 21:00 WIB';

  @override
  String get closedTip =>
      'The end of the pickup window closes the offer. Check the food’s condition again before making a new offer.';

  @override
  String get publishedEntry => 'Preview a published offer';

  @override
  String get publishedTitle => 'Offer published';

  @override
  String get publishedNote => 'Simulation only · hidden from buyers';

  @override
  String get publishedReset => 'Reset preview';

  @override
  String get publishedStock => 'Adjust remaining stock';

  @override
  String get publishedLess => 'Decrease sample stock';

  @override
  String get publishedMore => 'Increase sample stock';

  @override
  String get publishedShare => 'Share with customers';

  @override
  String get publishedShareNote => 'Message preview · nothing was sent';

  @override
  String get publishedBuyer => 'Preview buyer view';

  @override
  String publishedAvailable(int count) {
    return 'Available packs in preview · $count';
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
  String get merchantManageActive => 'Active (sample)';

  @override
  String get merchantManagePaused => 'Paused (sample)';

  @override
  String get merchantManageActiveTitle => 'Sample offer active';

  @override
  String get merchantManagePausedTitle => 'Sample offer paused';

  @override
  String get merchantManageActiveDescription => 'Visible only in this preview.';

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
  String get merchantManageDetails => 'Sample offer details';

  @override
  String get merchantManagePickup => 'Sample pickup window · 18:00–20:00 WIB';

  @override
  String get merchantManageConsume =>
      'No consumption deadline is set in this simulation.';

  @override
  String get merchantManageStorage => 'Storage unavailable.';

  @override
  String get merchantManagePause => 'Pause sample offer';

  @override
  String get merchantManageResume => 'Resume sample offer';

  @override
  String get merchantManagePauseQuestion => 'Pause the sample offer?';

  @override
  String get merchantManagePauseExplanation =>
      'This preview pauses only the sample offer. No real orders or stock change.';

  @override
  String get merchantManageCancel => 'Cancel (keep active)';

  @override
  String get merchantManageBack => 'Back to surplus';

  @override
  String get merchantManageUnavailable => 'Offer example unavailable.';

  @override
  String merchantManagePauseOrders(int count) {
    return '$count packages reserved. Existing sample orders remain unchanged.';
  }

  @override
  String get merchantManagePauseSchedule => 'Pickup still ends at 20:00 WIB.';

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
  String get merchantManageHandling => 'Handling instructions unavailable.';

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
  String get merchantSetupRegion => 'Medan, North Sumatra · example';

  @override
  String merchantSetupProgress(int completed) {
    return '$completed of 3 steps complete';
  }

  @override
  String get merchantSetupProfile => 'Shop profile';

  @override
  String get merchantSetupProfileHelp => 'Name and contact are examples only';

  @override
  String get merchantSetupPickupLocation => 'Pickup location';

  @override
  String get merchantSetupPickupLocationHelp => 'Medan · sample location';

  @override
  String get merchantSetupHours => 'Pickup hours';

  @override
  String get merchantSetupStart => 'Start';

  @override
  String get merchantSetupEnd => 'End';

  @override
  String get merchantSetupZone => 'Sample time zone: WIB (UTC+7).';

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
  String get merchantSetupSaved => 'Setup saved for this preview session.';

  @override
  String get merchantSetupSaveContinue => 'Save and continue';

  @override
  String get merchantSetupLater => 'Continue later';

  @override
  String get merchantSetupSaveUnavailable =>
      'Open this setup from the store preview to save an example.';

  @override
  String get merchantSetupEditHelp =>
      'Profile and location are examples. You can edit pickup hours and customer instructions.';

  @override
  String get merchantResultsTitle => 'Store results';

  @override
  String get merchantResultsStore => 'Toko Roti Sore in Medan';

  @override
  String get merchantResultsStoreButton => 'Sample store';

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
  String get merchantResultsPeriodExample => 'Sample period · choose range';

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
  String get merchantResultsWeekAchievements => 'Example results this period';

  @override
  String get merchantResultsWeekPicked => 'surplus packages picked up';

  @override
  String merchantResultsWeekOffered(String collected, String offered) {
    return '$collected of $offered example packages offered';
  }

  @override
  String merchantResultsWeekNotPicked(String count) {
    return '$count example packages not marked picked up';
  }

  @override
  String get merchantResultsWeekReviewOffers => 'Review offers';

  @override
  String get merchantResultsWeekDaily => 'Example pickups by day';

  @override
  String merchantResultsWeekDayValue(String day, String count) {
    return '$day: $count example pickups';
  }

  @override
  String get merchantResultsWeekValue => 'Example pickup value';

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
  String get merchantIngredientsMainHint => 'Enter sample main ingredients';

  @override
  String get merchantIngredientsSpecial => 'Special ingredients & handling';

  @override
  String get merchantIngredientsSpecialHint => 'Sample notes (optional)';

  @override
  String get merchantIngredientsAllergens => 'Contains allergens';

  @override
  String get merchantIngredientsAllergenHint =>
      'Select all allergens in this example (required).';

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
  String get merchantIngredientsNone => 'List none in the example';

  @override
  String get merchantIngredientsCross => 'Cross-contact';

  @override
  String get merchantIngredientsCrossSelect => 'Example status';

  @override
  String get merchantIngredientsCrossUnknown => 'Unknown';

  @override
  String get merchantIngredientsCrossPossible => 'Possible (example)';

  @override
  String get merchantIngredientsAllergenCaution =>
      'A blank selection does not mean allergen-free.';

  @override
  String get merchantIngredientsConfirmed =>
      'I have reviewed these sample entries.';

  @override
  String get merchantIngredientsNext => 'Review offer';

  @override
  String get merchantIngredientsSaved =>
      'Ingredient draft saved for this preview session.';

  @override
  String get merchantIngredientsRequired =>
      'Enter the sample main ingredients first.';

  @override
  String get merchantIngredientsAllergenRequired =>
      'Select sample allergens or explicitly choose to list none.';

  @override
  String get merchantIngredientsReviewRequired =>
      'Confirm that you have reviewed the sample entries.';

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
  String get merchantUsedBody =>
      'Nadia collected this sample order at 18:42 WIB.';

  @override
  String get merchantUsedStatus => 'Collected · 18:42 WIB';

  @override
  String get merchantUsedClear => 'Clear';

  @override
  String get merchantUsedScan => 'Scan QR';

  @override
  String get merchantCheckTitle => 'Check Code';

  @override
  String get merchantModeLabel => 'Store mode';

  @override
  String get merchantFinalStep => 'Step 4 of 4 · Review offer';

  @override
  String get merchantFinalPreview => 'Customer card preview';

  @override
  String get merchantFinalDetails => 'Details & stock';

  @override
  String get merchantFinalTiming => 'Pickup & storage';

  @override
  String get merchantFinalSave => 'Save draft';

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
}
