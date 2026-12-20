// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get navHome => '首页';

  @override
  String get navOrders => '订单';

  @override
  String get navChat => '聊天';

  @override
  String get navMap => '地图';

  @override
  String get navNotifications => '通知';

  @override
  String get settingsTitle => '设置';

  @override
  String get backToProfile => '返回个人资料';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsDemo => '通知设置仅用于演示，不会保存。';

  @override
  String get accountTitle => '账户';

  @override
  String get changePassword => '修改密码';

  @override
  String get languageLabel => '语言';

  @override
  String get aboutPanganKita => '关于 PanganKita';

  @override
  String get terms => '条款与条件';

  @override
  String get privacy => '隐私政策';

  @override
  String get helpCenter => '帮助中心';

  @override
  String get settingsFooter => 'PanganKita • 演示设置';

  @override
  String get ordersUpdate => '订单更新';

  @override
  String get ordersUpdateDescription => '接收订单状态通知。';

  @override
  String get merchantMessages => '商家消息';

  @override
  String get merchantMessagesDescription => '接收所选商家的消息通知。';

  @override
  String get promotions => '促销与优惠';

  @override
  String get promotionsDescription => '获取促销、折扣及特别优惠信息。';

  @override
  String get languageIndonesian => '印度尼西亚语';

  @override
  String get languageEnglish => '英语';

  @override
  String get languageChinese => '简体中文';

  @override
  String get uiExampleOrderUnavailable => '示例订单不可用。';

  @override
  String get uiExampleMerchantChatUnavailable => '示例商家聊天不可用。';

  @override
  String get uiExamplePickupUnavailable => '示例取货信息不可用。';

  @override
  String get uiExampleReviewUnavailable => '示例评价不可用。';

  @override
  String get uiMandalaByPassMedanSampleLocation => 'Mandala by Pass，棉兰 · 示例位置';

  @override
  String uiValueSampleFoodItemsFound(String arg0) {
    return '找到 $arg0 个示例食品';
  }

  @override
  String get uiFilter => '筛选';

  @override
  String get uiDistanceUnavailable => '距离信息暂不可用';

  @override
  String uiPickUpAtValueDemo(String arg0) {
    return '$arg0 取货（演示）';
  }

  @override
  String get uiCanTFindYourFood => '还没找到想要的美食？';

  @override
  String get uiTryAnotherKeywordFromTheAvailableSampleFoods => '试试其他关键词搜索示例食品。';

  @override
  String get uiEditSearch => '修改搜索';

  @override
  String get uiResetFilters => '重置筛选';

  @override
  String get uiYouMayAlsoLike => '猜你喜欢';

  @override
  String get uiSearchFilters => '搜索筛选';

  @override
  String get uiReset => '重置';

  @override
  String get uiCategory => '类别';

  @override
  String get uiPriceRangeRp => '价格区间（印尼盾）';

  @override
  String get uiDistance => '距离';

  @override
  String get uiDistanceFilteringIsUnavailableInTheDemoData => '示例数据暂不支持距离筛选。';

  @override
  String get uiSortBy => '排序方式';

  @override
  String get uiOpenStoresOnly => '仅显示营业中的商家';

  @override
  String get uiStoreOpeningStatusIsUnavailableInTheDemoData => '示例数据暂无营业状态。';

  @override
  String get uiShowResults => '查看结果';

  @override
  String get uiExampleSorting => '示例排序';

  @override
  String get uiLowestPrice => '价格从低到高';

  @override
  String get uiFLASHSALE => '限时抢购';

  @override
  String get uiYourFavoriteCroissantsUpTo60Off => '你喜爱的可颂，\n最高立减 60%';

  @override
  String get uiOrderNow => '立即下单！';

  @override
  String get uiOfflineDemoAllOffersLocationsRatingsAndStockAreSampleData =>
      '离线演示 · 所有优惠、位置、评分和库存均为示例数据。';

  @override
  String get uiSortedByNearestPickupDistance => '按最近取货距离排序';

  @override
  String get uiViewAll => '查看全部';

  @override
  String get uiNoFoodsMatchYourSearch => '没有符合搜索条件的食品。';

  @override
  String get uiWantToBrowseByStore => '想按商家浏览吗？';

  @override
  String get uiExploreNearbyMerchants => '探索附近的商家';

  @override
  String get uiChooseLocation => '选择位置';

  @override
  String get uiUseCurrentLocation => '使用当前位置';

  @override
  String get uiLocationAccessIsUnavailable => '位置权限暂不可用';

  @override
  String get uiSelectedLocation => '所选位置';

  @override
  String get uiRecentSearches => '最近搜索';

  @override
  String get uiSampleAreaNotFound => '未找到示例区域。';

  @override
  String get uiThisAreaIsForDisplayOnlyDistanceBasedResultsAreNotAvailable =>
      '此区域仅供展示；目前无法根据距离筛选结果。';

  @override
  String get uiUseThisLocation => '使用此位置';

  @override
  String get uiIllustrativeMapNotALiveLocation => '示意地图，非实时位置';

  @override
  String uiDemoPickupValueValue(String arg0, String arg1) {
    return '示例取货：$arg0 · $arg1';
  }

  @override
  String get discoveryOrder => '立即下单';

  @override
  String discoverySlide(String current, String count) {
    return '第$current项优惠，共$count项。查看下一项';
  }

  @override
  String get discoveryDetail => '食品详情';

  @override
  String get discoveryUseBy => '食用期限';

  @override
  String get discoveryBuns => '1盒 · 5个 · 示例商品';

  @override
  String discoverySavings(String amount) {
    return '每件节省$amount';
  }

  @override
  String discoveryBoxSavings(String amount) {
    return '每盒节省$amount';
  }

  @override
  String discoveryPickup(String time) {
    return '请在$time前自取';
  }

  @override
  String get discoveryUnknown => '配料和过敏原信息未知';

  @override
  String get discoveryQuantity => '数量';

  @override
  String get discoveryExtras => '可选配料';

  @override
  String get discoveryTotal => '总计';

  @override
  String get discoveryCart => '加入购物车';

  @override
  String get discoveryLocal => '仅供演示。修改数量不会预留库存或创建订单。';

  @override
  String get uiSampleProduct => '示例商品';

  @override
  String get uiChooseAddOns => '选择加料';

  @override
  String get uiMakeItEvenTastierDemo => '让美味加倍！（演示）';

  @override
  String get uiCustomerReviews => '顾客评价';

  @override
  String get uiDemoCustomer => '演示顾客';

  @override
  String get uiSampleReview => '示例评价';

  @override
  String
  get uiThisIsASampleCustomerReviewThereAreNoRealReviewsForThisDemoProduct =>
      '这是顾客评价示例。该演示商品暂无真实评价。';

  @override
  String get uiAddToCartDemo => '加入购物车（演示）';

  @override
  String
  get uiOfflineDemoFavoritesLastOnlyWhileThisPageIsOpenProductsLocationsAd =>
      '离线演示 · 收藏仅在此页面打开期间有效。商品、位置、加料和评价均为示例。选择 1–10 件商品不会改变库存或创建订单。';

  @override
  String get uiTermsConditions => '条款与条件';

  @override
  String get uiInformationAboutUsingThePanganKitaDemo => 'PanganKita 演示版使用说明';

  @override
  String get uiPrivacyPolicy => '隐私政策';

  @override
  String get uiPrivacyPolicyUnavailable => '隐私政策暂不可用';

  @override
  String get uiTheOfficialDocumentIsNotYetAvailableInThisDemo =>
      '此演示应用尚未提供正式文件。';

  @override
  String get uiBackToSettings => '返回设置';

  @override
  String get uiEditProfile => '编辑个人资料';

  @override
  String get uiChangePhoto => '更换照片';

  @override
  String get uiSecurity => '安全';

  @override
  String get uiChangePassword => '修改密码';

  @override
  String get uiSaveChanges => '保存更改';

  @override
  String get uiFullName => '全名';

  @override
  String get uiEmail => '电子邮箱';

  @override
  String get uiPhoneNumber => '电话号码';

  @override
  String get uiAPhoneNumberHelpsMerchantsContactYou => '电话号码便于商家与你联系。';

  @override
  String get uiMyProfile => '我的资料';

  @override
  String get uiThankYouForHelpingSaveFood => '感谢你一起减少食物浪费。';

  @override
  String get uiMyFavorites => '我的收藏';

  @override
  String get uiSaveWhatYouLoveAndFindItAnytime => '收藏喜欢的商品，随时轻松找到。';

  @override
  String get uiDemoFavoritesPricesAndAvailabilityAreNotConnected =>
      '示例收藏。价格和库存尚未接入实时数据。';

  @override
  String get uiSampleFavoriteStore => '示例收藏商家';

  @override
  String get uiDemoViewNoCompletedOrdersYet => '演示页面 · 暂无已完成订单。';

  @override
  String get uiNoMatchingSampleOrders => '没有符合条件的示例订单。';

  @override
  String get uiSamplePaymentTotal => '示例付款总额';

  @override
  String get uiDemo => '演示';

  @override
  String get uiPickupTimeUnavailable => '取货时间：暂不可用';

  @override
  String get uiViewDetails => '查看详情';

  @override
  String get uiWriteReview => '撰写评价';

  @override
  String get uiOrders => '订单';

  @override
  String get uiYourFavoriteFoodReadyToEnjoy => '你喜爱的美食，即将享用。';

  @override
  String get uiSampleActiveOrders => '示例进行中订单';

  @override
  String get uiDemoViewThereAreNoRealOrders => '演示页面 · 暂无真实订单。';

  @override
  String get uiPickupCode => '取货码';

  @override
  String get uiUnavailable => '暂不可用';

  @override
  String get uiMessageStore => '联系商家';

  @override
  String get uiOrderDetails => '订单详情';

  @override
  String get uiOrderHelp => '订单帮助';

  @override
  String get uiHowCanWeHelp => '有什么可以帮你？';

  @override
  String get uiContactCustomerSupport => '联系客服';

  @override
  String get uiOrderIDUnavailable => '订单编号暂不可用';

  @override
  String get uiPickup => '取货';

  @override
  String get uiOrderPickedUp => '订单已取货！';

  @override
  String get uiSampleCompletedPickupViewNoRealPickupHasBeenConfirmed =>
      '示例取货完成页面。\n尚未确认任何真实取货。';

  @override
  String get uiThankYouForChoosingSurplusFood => '感谢你选择剩余食品。';

  @override
  String get uiBackToHome => '返回首页';

  @override
  String get uiDemoViewNoCanceledOrdersYet => '演示页面 · 暂无已取消订单。';

  @override
  String get uiCanceledOrdersWillAppearHere => '已取消的订单会显示在这里。';

  @override
  String get uiNoPaymentYet => '暂无付款';

  @override
  String get uiCancellationReasonUnavailable => '取消原因：暂不可用';

  @override
  String get uiBrowseOtherFood => '浏览其他美食';

  @override
  String get uiNoOrderOrCodeHasBeenCreated => '尚未创建订单或取货码。';

  @override
  String get uiPickupInformation => '取货信息';

  @override
  String get uiPaymentDetails => '付款详情';

  @override
  String get uiSampleOrderDetails => '示例订单详情';

  @override
  String get uiOrderStatusUnavailable => '订单状态暂不可用。';

  @override
  String get uiHowWasYourFood => '餐食怎么样？';

  @override
  String get uiTellUsAboutYourExperience => '分享你的体验';

  @override
  String get uiDisplayMyName => '显示我的名字';

  @override
  String get uiThisOptionIsADemoAndIsNotSaved => '此选项仅供演示，不会保存。';

  @override
  String get uiSubmitReview => '提交评价';

  @override
  String get uiAddPhotoOptional => '添加照片（可选）';

  @override
  String get uiAddPhoto => '添加照片';

  @override
  String get uiPanganKitaHelp => 'PanganKita 帮助中心';

  @override
  String get uiCustomerSupportDemo => '客户支持 · 演示';

  @override
  String get uiReadyForPickupDemo => '可取货 · 演示';

  @override
  String get uiSampleConversation => '示例对话';

  @override
  String get uiChat => '聊天';

  @override
  String get uiStayConnectedWithYourFavoriteStores => '与你喜爱的商家保持联系。';

  @override
  String get uiDemoViewNoRealConversationsYet => '演示页面 · 暂无真实对话。';

  @override
  String get uiNoMatchingExamples => '没有符合条件的示例。';

  @override
  String get uiUnread => '未读';

  @override
  String get uiAll => '全部';

  @override
  String get uiNoSampleMessagesForThisStore => '此商家暂无示例消息。';

  @override
  String get uiSampleConversationMessagesAreNotSentOrSaved => '示例对话。消息不会发送或保存。';

  @override
  String get uiStoresNearYou => '附近商家';

  @override
  String get uiIllustrativeMapSampleStoreLocations => '示意地图 · 商家位置均为示例';

  @override
  String get uiViewList => '查看列表';

  @override
  String get uiDirections => '路线指引';

  @override
  String get uiViewStore => '查看商家';

  @override
  String get uiDemoViewNoLiveLocationOrStoreDataIsUsed =>
      '演示页面 · 尚未使用真实位置或商家数据。';

  @override
  String get uiNoMatchingSampleStores => '没有符合条件的示例商家。';

  @override
  String get uiFeaturedStores => '精选商家';

  @override
  String get ui4SampleStoresToPreview => '4 家示例商家供预览';

  @override
  String get uiViewMap => '查看地图';

  @override
  String get uiMyLocationDemo => '我的位置（演示）';

  @override
  String get uiIllustrativeRoute => '示意路线';

  @override
  String uiValueDistanceAndTimeUnavailable(String arg0) {
    return '$arg0 · 距离和时间暂不可用';
  }

  @override
  String uiDemoPickupDeadlineValue(String arg0) {
    return '示例取货截止时间：$arg0';
  }

  @override
  String get uiOpenInMaps => '在地图应用中打开';

  @override
  String get uiSampleStoreNameCopied => '已复制示例商家名称。';

  @override
  String get uiStoreDetails => '商家详情';

  @override
  String get uiViewMap2 => '查看地图 ›';

  @override
  String get uiPackOf5 => '每包 5 件';

  @override
  String get uiGarlicButterAndCheeseToastDemo => '蒜香黄油芝士吐司 · 演示';

  @override
  String get uiStoreReviews => '商家评价';

  @override
  String get uiSampleRatingsNotVerified => '示例评分，未经验证。';

  @override
  String get uiNoStoreReviewsInTheOfflineDemo => '离线演示暂无商家评价。';

  @override
  String get uiAboutStore => '关于商家';

  @override
  String uiCategoryValue(String arg0) {
    return '类别：$arg0';
  }

  @override
  String uiDemoPickupLocationValue(String arg0) {
    return '示例取货地点：$arg0';
  }

  @override
  String get uiThisStoreInformationComesFromOfflineDemoData => '此商家信息来自离线演示数据。';

  @override
  String uiValueItemsValue(String arg0, String arg1) {
    return '$arg0 件 · $arg1';
  }

  @override
  String get uiViewCart => '查看购物车';

  @override
  String get uiPayment => '付款';

  @override
  String get uiPaymentUnavailable => '付款暂不可用';

  @override
  String get uiThisIsADemoScreenNoQRCodeBillTransactionOrOrderIsCreated =>
      '此页面仅供演示，不会创建二维码、账单、交易或订单。';

  @override
  String get uiClose => '关闭';

  @override
  String get uiCartIsEmptyNoPaymentStatusAvailable => '购物车为空，暂无付款状态。';

  @override
  String get uiThereIsNoBillToPay => '暂无待付款账单。';

  @override
  String get uiPaymentDeadline => '付款截止时间';

  @override
  String get uiTotalPayment => '付款总额';

  @override
  String get uiPaymentMethod => '付款方式';

  @override
  String get uiSaveQR => '保存二维码';

  @override
  String get uiPreviewStatus => '预览状态';

  @override
  String get uiOrderID => '订单编号';

  @override
  String get uiQRUnavailable => '二维码暂不可用';

  @override
  String get uiViewExampleSuccessfulPayment => '查看付款成功示例';

  @override
  String get uiBackToCheckout => '返回结账';

  @override
  String get uiViewExampleUnsuccessfulPayment => '查看付款失败示例';

  @override
  String get uiCheckout => '结账';

  @override
  String
  get uiOfflineDemoStoresSchedulesProfilesPricesAndQRISAreExamplesNoPaymen =>
      '离线演示。商家、时间表、个人资料、价格及 QRIS 均为示例，不会创建付款或订单。';

  @override
  String get uiYourCartIsEmptyAddProductsBeforeCheckout => '购物车为空，请先添加商品再结账。';

  @override
  String get uiPickUpYourOrderAtTheStore => '请到店取货';

  @override
  String get uiNoDeliveryFeeSaveMore => '无需配送费，更省钱！';

  @override
  String uiPickupUntilValue(String arg0) {
    return '取货截止至 $arg0';
  }

  @override
  String get uiLocationDetails => '位置详情';

  @override
  String get uiOrderRecipient => '取货人';

  @override
  String get uiChange => '更改';

  @override
  String get uiPaymentSummary => '付款摘要';

  @override
  String get uiPickupTermsDemo => '取货条款（演示）';

  @override
  String
  get uiThisPageIsASimulationStoresLocationsAndSchedulesAreExamplesNoPayme =>
      '此页面仅供模拟。商家、位置和时间表均为示例，不会创建付款、订单或预订。正式服务条款暂未提供。';

  @override
  String get uiIAgreeToThe => '我同意';

  @override
  String get uiPickupTerms => '取货条款。';

  @override
  String get uiPayNow => '立即付款';

  @override
  String get payDemo => '模拟';

  @override
  String get payNoBill => '无需付款';

  @override
  String get paySample => '选择示例结果以查看下一步。购物车不会发生变化。';

  @override
  String get paySampleMethod => 'QRIS · 仅为示例';

  @override
  String get payOutcomes => '付款结果示例';

  @override
  String get paySuccess => '成功';

  @override
  String get payFailed => '未成功';

  @override
  String get payReceipt => '显示虚构收据';

  @override
  String get payHideReceipt => '隐藏虚构收据';

  @override
  String get payReceiptDemo => '模拟 · 虚构数据\n未发生交易或创建订单。';

  @override
  String get payReceiptStatus => '成功 · 模拟';

  @override
  String get payReceiptTime => '2026年12月14日 · 19:15 印尼西部时间';

  @override
  String reportLocal(String id) {
    return '$id · 本地检查';
  }

  @override
  String get reportDetailsTitle => '问题详情';

  @override
  String get reportPhotoTitle => '示例照片 · 可选';

  @override
  String get reportHint => '至少 10 个字符';

  @override
  String get reportLocalHint => '内容仅在此页显示。不会发送报告。';

  @override
  String get reportValidate => '检查内容';

  @override
  String get uiCart => '购物车';

  @override
  String get uiClearAll => '清空';

  @override
  String
  get uiOfflineDemoPricesAddOnsLocationsAndSchedulesAreExamplesTheCartClea =>
      '离线演示。价格、加料、位置和时间表均为示例。关闭应用后购物车会清空，不会预留库存或创建付款。';

  @override
  String get uiYourCartIsEmpty => '购物车还是空的';

  @override
  String get uiSelectFoodFromHomeToSeeItHere => '从首页选择食品，即可在这里查看。';

  @override
  String get uiContinueShopping => '继续购物';

  @override
  String get uiSampleStoreLocation => '示例商家位置';

  @override
  String get uiAddMoreFood => '添加其他美食';

  @override
  String get uiPickupAtStore => '到店自取';

  @override
  String uiPickupDeadlineValue(String arg0) {
    return '取货截止时间：$arg0';
  }

  @override
  String get uiNotesForStore => '给商家的备注';

  @override
  String get uiOrderSummary => '订单摘要';

  @override
  String
  get uiMakeSureYouCanArriveOnTimeTheActualScheduleIsUnavailableInTheDemo =>
      '请确保按时到店。演示版暂不提供实际时间表。';

  @override
  String get uiContinueToCheckout => '继续结账';

  @override
  String get uiCartIsEmptyNoDemoPaymentAvailable => '购物车为空，暂无付款示例。';

  @override
  String get uiExampleUnsuccessfulPayment => '付款失败示例';

  @override
  String get uiNoPaymentHasBeenProcessedOrConfirmedThisIsJustASampleScreen =>
      '尚未处理或确认任何付款，此页面仅供展示。';

  @override
  String get uiStatus => '状态';

  @override
  String get uiWhatYouCanDo => '你可以这样做';

  @override
  String get uiTryPayingAgain => '重试付款';

  @override
  String get uiChangePaymentMethod => '更换付款方式';

  @override
  String get uiNeedHelp => '需要帮助吗？';

  @override
  String get uiOrderDetails2 => '订单明细';

  @override
  String get uiSampleOrderDetails2 => '示例订单明细';

  @override
  String get uiExampleSuccessfulPayment => '付款成功示例';

  @override
  String
  get uiPreviewOfThePostPaymentScreenNoTransactionOrOrderHasBeenCreated =>
      '付款后页面预览。\n尚未创建交易或订单。';

  @override
  String get uiSampleMerchant => '示例商家';

  @override
  String get uiThisScheduleIsNotAnOrderConfirmation => '此时间安排不代表订单确认。';

  @override
  String get uiViewSampleOrders => '查看示例订单';

  @override
  String get uiChoosePaymentMethod => '选择付款方式';

  @override
  String get uiOnlyQRISIsShownAsAnExampleNoPaymentOrQRCodeIsGenerated =>
      '目前仅展示 QRIS 示例，不会创建付款或二维码。';

  @override
  String get uiSamplePaymentMethod => '示例付款方式';

  @override
  String get uiUseQRISDemo => '使用 QRIS（演示）';

  @override
  String get uiPasswordUpdated => '密码已更新！';

  @override
  String get uiPleaseSignInAgainUsingYourNewPassword => '请使用新密码\n重新登录。';

  @override
  String get uiBackToLogin => '返回登录';

  @override
  String get uiLocalSimulationNoPasswordsOrAccountsAreSaved =>
      '本地模拟。不会保存密码或账号。';

  @override
  String get uiQualityFoodFriendlierPrices => '优质美食，\n价格更实惠。';

  @override
  String
  get uiDiscoverQualitySurplusFoodFromTrustedNearbyBusinessesBeforePickupT =>
      '在取货截止前，发现附近可靠商家的优质剩余食品。';

  @override
  String get uiSignUp => '注册';

  @override
  String get uiAlreadyHaveAnAccount => '已有账号？';

  @override
  String get uiLogIn => '登录';

  @override
  String get uiRememberedYourPassword => '想起密码了吗？';

  @override
  String get uiDemoModeNoEmailOrCodeIsSent => '演示模式：不会发送邮件或验证码。';

  @override
  String get uiSendOTPCode => '发送验证码';

  @override
  String get uiForgotPassword => '忘记密码？';

  @override
  String get uiDonTWorryWeLlHelpRecoverYourAccount => '别担心，我们会帮你找回账号。';

  @override
  String get uiVerify => '验证';

  @override
  String get uiDemoModeUseCode5102NoEmailOrSMSIsSent =>
      '演示模式：使用验证码 5102。\n不会发送邮件或短信。';

  @override
  String get uiDidnTReceiveTheCode => '没有收到验证码？';

  @override
  String get uiResend => '重新发送';

  @override
  String get uiVerifyOTPCode => '验证一次性验证码';

  @override
  String get uiSignUpAndEnjoyDeliciousFoodAtLowerPrices => '注册即可享受\n价格更实惠的美食。';

  @override
  String get uiDemoViewNoRealNotificationsYet => '演示页面 · 暂无真实通知。';

  @override
  String get uiNotifications => '通知';

  @override
  String get uiMarkAsRead => '标记为已读';

  @override
  String get uiYourLatestUpdates => '你的最新动态。';

  @override
  String get uiThisFeatureIsUnavailableInTheOfflineDemo => '此功能在离线演示中暂不可用。';

  @override
  String get uiOpenDemoProfile => '打开演示资料';

  @override
  String get uiChooseLocation2 => '选择位置';

  @override
  String get uiBack => '返回';

  @override
  String get uiSearchForFood => '搜索美食…';

  @override
  String get uiClearSearch => '清除搜索';

  @override
  String get uiSearchFilters2 => '搜索筛选';

  @override
  String get uiMinimum => '最低';

  @override
  String get uiMaximum => '最高';

  @override
  String get uiSampleBadgeMerchantNotVerified => '示例徽章；商家尚未验证';

  @override
  String get uiQRISPromotion => 'QRIS 优惠';

  @override
  String get uiFlashSale => '限时抢购';

  @override
  String uiDemoPickupValueValue2(String arg0, String arg1) {
    return '示例取货 $arg0，$arg1';
  }

  @override
  String get uiNearYourLocation => '你附近';

  @override
  String get uiFindDeliciousFoodNearYou => '发现附近的美食…';

  @override
  String get uiFilterFood => '筛选美食';

  @override
  String get uiSearchSampleAreas => '搜索示例区域';

  @override
  String get uiCopyProductInformation => '复制商品信息';

  @override
  String uiSampleProductPhotoFromValue(String arg0) {
    return '来自 $arg0 的示例商品照片';
  }

  @override
  String get uiDecreaseDemoQuantity => '减少示例数量';

  @override
  String uiDemoQuantityValue(String arg0) {
    return '示例数量 $arg0';
  }

  @override
  String get uiIncreaseDemoQuantity => '增加示例数量';

  @override
  String get uiAccount => '账号';

  @override
  String get uiProductsAndOrders => '商品与订单';

  @override
  String get uiPaymentAndPickup => '付款与取货';

  @override
  String get uiBackToMyProfile => '返回我的资料';

  @override
  String get uiChangingPhotosIsUnavailable => '暂不支持更换照片';

  @override
  String get uiSampleEmail => '示例电子邮箱';

  @override
  String get uiAddPhoneNumber => '添加电话号码';

  @override
  String get uiOpenSettings => '打开设置';

  @override
  String get uiFood => '美食';

  @override
  String get uiStores => '商家';

  @override
  String get uiNoSampleFavoriteStores => '暂无收藏的示例商家。';

  @override
  String get uiNoSampleFavoriteFoods => '暂无收藏的示例美食。';

  @override
  String uiRemoveValueFromDemoFavorites(String arg0) {
    return '从示例收藏中移除 $arg0';
  }

  @override
  String get uiSearchOrders => '搜索订单';

  @override
  String get uiSearchSampleProductOrStoreName => '搜索示例商品或商家名称';

  @override
  String get uiCloseOrderHelp => '关闭订单帮助';

  @override
  String get uiHowDoIPickUpMyOrder => '如何取货？';

  @override
  String get uiOrderNotReady => '订单尚未准备好';

  @override
  String get uiStoreClosedOrHardToFind => '商家已关闭或难以找到';

  @override
  String get uiIncorrectOrder => '订单内容有误';

  @override
  String get uiPaymentIssue => '付款问题';

  @override
  String get uiPickupTime => '取货时间';

  @override
  String get uiDemoTotal => '示例总额';

  @override
  String get uiOpenOrderHelp => '打开订单帮助';

  @override
  String get uiStoreLocation => '商家位置';

  @override
  String get uiDemoPickupDeadline => '示例取货截止时间';

  @override
  String get uiDemoSubtotal => '示例小计';

  @override
  String get uiHowWasTheFoodAndPickupExperience => '餐食口味和取货体验如何？';

  @override
  String uiGiveValueStars(String arg0) {
    return '评 $arg0 星';
  }

  @override
  String get uiTastyFood => '味道不错';

  @override
  String get uiGoodPortion => '分量合适';

  @override
  String get uiNeatPackaging => '包装整洁';

  @override
  String get uiFriendlyStore => '商家友好';

  @override
  String get uiHelpOptionsUnavailable => '帮助选项暂不可用';

  @override
  String get uiHelloHowCanWeHelpWithYourSampleOrder => '你好！需要我们协助处理示例订单吗？';

  @override
  String get uiIMAtTheStoreButMyOrderIsnTReady => '我已经到店，但订单尚未准备好。';

  @override
  String get uiOfCourseCouldYouDescribeWhatSHappeningAtTheStore =>
      '好的，请描述一下店内的情况。';

  @override
  String get uiAttachmentsUnavailable => '附件暂不可用';

  @override
  String get uiWriteAMessage => '输入消息…';

  @override
  String get uiEmojiUnavailable => '表情符号暂不可用';

  @override
  String get uiSendSampleMessage => '发送示例消息';

  @override
  String get uiYourOrderIsReadyForPickup => '你的订单可以取货了！';

  @override
  String get uiWeRePreparingYourOrderNow => '我们正在准备你的订单。';

  @override
  String get uiThankYouForShoppingWithUs => '感谢惠顾！';

  @override
  String get uiOkayThankYou => '好的，谢谢！';

  @override
  String get uiSearchStoresOrMessages => '搜索商家或消息…';

  @override
  String get uiWriteASampleMessage => '输入示例消息…';

  @override
  String get uiAddSampleMessage => '添加示例消息';

  @override
  String get uiBackToStoreList => '返回商家列表';

  @override
  String get uiMapFiltersUnavailable => '地图筛选暂不可用';

  @override
  String get uiDeviceLocationUnavailable => '设备位置暂不可用';

  @override
  String get uiSearchStoreNameOrCategory => '搜索商家名称或类别…';

  @override
  String get uiStoreFiltersUnavailable => '商家筛选暂不可用';

  @override
  String uiValueSampleReviews(String arg0) {
    return '$arg0 条示例评价';
  }

  @override
  String get uiDistanceUnavailable2 => '距离暂不可用';

  @override
  String get uiSampleProducts => '示例商品';

  @override
  String get uiWalking => '步行';

  @override
  String get uiMotorcycle => '摩托车';

  @override
  String get uiCar => '汽车';

  @override
  String get uiBackToStoreMap => '返回商家地图';

  @override
  String get uiCopyStoreName => '复制商家名称';

  @override
  String get uiAddSampleProductToCart => '将示例商品加入购物车';

  @override
  String get uiAboutThePaymentPreview => '关于付款预览';

  @override
  String get uiQRISLogoSamplePaymentMethod => 'QRIS 标志，示例付款方式';

  @override
  String uiSubtotalValueItems(String arg0) {
    return '小计（$arg0 件）';
  }

  @override
  String get uiServiceFee => '服务费';

  @override
  String get uiIAgreeToTheDemoPickupTerms => '我同意演示取货条款';

  @override
  String get uiExampleSeparatePackagingLessSweetEtc => '例如：分开包装、少糖等。';

  @override
  String get uiServiceFeeDemo => '服务费（演示）';

  @override
  String get uiCheckInternetConnection => '检查网络连接';

  @override
  String get uiMakeSureYourConnectionIsStableBeforeRetrying => '重试前请确保网络连接稳定。';

  @override
  String get uiCheckTransactionHistory => '查看交易记录';

  @override
  String get uiCheckYourPaymentAppBeforeTryingAgain => '再次尝试前请查看付款应用。';

  @override
  String uiDecreaseValue(String arg0) {
    return '减少 $arg0';
  }

  @override
  String uiQuantityOfValueValue(String arg0, String arg1) {
    return '$arg0 数量：$arg1';
  }

  @override
  String uiIncreaseValue(String arg0) {
    return '增加 $arg0';
  }

  @override
  String uiRemoveValue(String arg0) {
    return '移除 $arg0';
  }

  @override
  String get uiPaymentStatus => '付款状态';

  @override
  String get uiPaymentTime => '付款时间';

  @override
  String get uiOrderID2 => '订单编号';

  @override
  String get uiQRISLogo => 'QRIS 标志';

  @override
  String get uiContinueToWelcome => '继续进入欢迎页面';

  @override
  String get uiPanganKitaLogo => 'PanganKita 标志';

  @override
  String uiDigitValue(String arg0) {
    return '第 $arg0 位';
  }

  @override
  String uiContinueWithValue(String arg0) {
    return '使用 $arg0 继续';
  }

  @override
  String get uiOrderReadyForPickup => '订单可以取货了！';

  @override
  String get uiSotoKesawanIsPreparingYourFavoriteFood =>
      'Soto Kesawan 正在准备你喜爱的餐食。';

  @override
  String get uiYourFavoritesAreOnSale => '你的收藏正在打折！';

  @override
  String get uiSaveUpTo60OnSelectedBreadAndSnacksToday => '今日精选面包和小吃最高立减 60%。';

  @override
  String get uiOrderCompleted => '订单已完成';

  @override
  String get uiSomethingTastyNearYou => '附近有美味';

  @override
  String get uiFindYourFavoriteFoodAtBetterPrices => '以更优惠的价格找到心仪美食。';

  @override
  String get uiRiceDishes => '米饭类';

  @override
  String get uiBreadPastries => '面包与糕点';

  @override
  String get uiCakesDesserts => '蛋糕与甜点';

  @override
  String uiSaveValue(String arg0) {
    return '节省 $arg0%';
  }

  @override
  String get uiSampleStock => '示例库存';

  @override
  String uiValueBoxesLeft(String arg0) {
    return '剩余 $arg0 盒';
  }

  @override
  String uiValuePortionsLeft(String arg0) {
    return '剩余 $arg0 份';
  }

  @override
  String uiValueBoxesLeft2(String arg0) {
    return '剩余 $arg0 盒';
  }

  @override
  String uiValuePiecesLeft(String arg0) {
    return '剩余 $arg0 份';
  }

  @override
  String uiValueMinutesLeft(String arg0) {
    return '剩余 $arg0 分钟';
  }

  @override
  String get uiActive => '进行中';

  @override
  String get uiCompleted => '已完成';

  @override
  String get uiCanceled => '已取消';

  @override
  String get uiOpenNow => '正在营业';

  @override
  String get uiBiggestDiscount => '最大折扣';

  @override
  String get uiNearest => '最近';

  @override
  String get uiRating => '评分';

  @override
  String get uiAllStores => '所有商家';

  @override
  String get uiDiscount => '折扣';

  @override
  String get uiPromotions => '优惠';

  @override
  String get uiToday => '今天';

  @override
  String get uiYesterday => '昨天';

  @override
  String get uiGoodMorning => '早上好，';

  @override
  String get uiSave => '省下';

  @override
  String get uiVincentExampleComDemo => 'vincent@example.com · 演示';

  @override
  String get uiPackOf52 => '（5 件装）';

  @override
  String get introTitle => '选购余量食品\n更省钱';

  @override
  String get introBody => '选择附近商店尚未售出的食品，按所示时间到店自取。';

  @override
  String get authWelcome => '欢迎回来';

  @override
  String get authCreate => '创建新账户';

  @override
  String get authReset => '设置新密码';

  @override
  String get authWelcomeHint => '演示模式。请使用示例信息登录。';

  @override
  String get authCreateHint => '注册仅为模拟。请使用示例信息。';

  @override
  String get authResetHint => '请使用示例密码。更改不会保存。';

  @override
  String get authPassword => '密码';

  @override
  String get authNew => '新密码';

  @override
  String get authConfirm => '确认密码';

  @override
  String get authMismatch => '两次输入的密码不一致。';

  @override
  String get authRule => '至少 8 个字符，包含字母和数字。';

  @override
  String get authFinish => '完成模拟';

  @override
  String get authForgot => '忘记密码？';

  @override
  String get authSocial => '或使用以下方式继续';

  @override
  String get authEmailHint => '示例邮箱@example.com';

  @override
  String get settingsDevice => '账户与设备';

  @override
  String get settingsRecovery => '重置密码';

  @override
  String get settingsExamples => '示例通知';

  @override
  String get settingsReset => '重新打开此页面时，设置将重置。';

  @override
  String get termsDemo => '正式条款尚未发布。此页说明演示版的功能限制。';

  @override
  String get termsAccount => '注册和密码找回仅为模拟，不会创建账户。';

  @override
  String get termsFood => '食品、价格、库存和订单仅为示例。加入购物车不会预订商品。';

  @override
  String get termsPayment => '不会处理账单、付款或取货。';

  @override
  String get uiWelcomeBack => '欢迎回来！';

  @override
  String get uiCreateAccount => '创建账号';

  @override
  String get uiCreateNewPassword => '设置新密码';

  @override
  String get uiFindYourFavoriteFoodsAtBetterPrices => '以更优惠的价格\n发现心仪美食。';

  @override
  String get uiChooseAPasswordThatSEasyToRememberButHardToGuess =>
      '请选择容易记住\n但不易被猜到的密码。';

  @override
  String get uiPassword => '密码';

  @override
  String get uiCreatePassword => '设置密码';

  @override
  String get uiNewPassword => '新密码';

  @override
  String get uiSignIn => '登录';

  @override
  String get uiSavePassword => '保存密码';

  @override
  String get uiDonTHaveAnAccount => '还没有账号？';

  @override
  String get uiPasswordsDoNotMatch => '两次输入的密码不一致。';

  @override
  String get uiDemoModeNoAuthenticationOrServerAccount =>
      '演示模式。没有真实身份验证或服务器账号。';

  @override
  String get uiConfirmNewPassword => '确认新密码';

  @override
  String get uiConfirmPassword => '确认密码';

  @override
  String get uiThisFieldIsRequired => '此项为必填项。';

  @override
  String get uiEnterAValidEmailAddress => '请输入有效的电子邮箱地址。';

  @override
  String get uiUseAtLeast8CharactersIncludingLettersAndNumbers =>
      '至少输入 8 个字符，包含字母和数字。';

  @override
  String get uiIncorrectDemoCodeUse5102 => '示例验证码错误，请输入 5102。';

  @override
  String get uiTheDemoCodeRemains5102NoSMSOrEmailIsSent =>
      '示例验证码仍为 5102，不会发送短信或邮件。';

  @override
  String get uiShowPassword => '显示密码';

  @override
  String get uiHidePassword => '隐藏密码';

  @override
  String get uiEnterYourFullName => '请输入全名。';

  @override
  String get uiEnterAValidEmailAddress2 => '请输入有效的电子邮箱地址。';

  @override
  String get uiDemoChangesCannotBeSavedToAnAccount => '演示更改无法保存到真实账号。';

  @override
  String get uiSampleProductAddedToLocalCart => '示例商品已加入本地购物车。';

  @override
  String get uiDemoCartQuantityLimitReached => '已达到示例购物车数量上限。';

  @override
  String get uiDemoProductInformationCopied => '已复制演示商品信息。';

  @override
  String get uiDemoLimit10ItemsPerConfigurationChangeTheQuantityInYourCart =>
      '演示限制：每种配置最多 10 件。请在购物车中调整数量。';

  @override
  String get uiSearchFoodOrStores => '搜索美食或商家';

  @override
  String get uiRemoveTemporaryFavorite => '取消临时收藏';

  @override
  String get uiTemporarilyFavorite => '临时收藏';

  @override
  String get uiNoInventoryIsReservedOrPaymentCreated => '不会预留库存或创建付款。';

  @override
  String get uiOrderUpdates => '订单更新';

  @override
  String get uiThankYouForHelpingReduceFoodWasteWithSotoKesawan =>
      '感谢你与 Soto Kesawan 一起减少食物浪费。';

  @override
  String get uiMawarBakeryCakeHasPreparedYourOrderPleaseCollectItBefore2030 =>
      'Mawar Bakery & Cake 已备好你的订单，请在 20:30 前取货。';

  @override
  String get uiWelcomeToPanganKita => '欢迎来到 PanganKita';

  @override
  String uiDemoPickupDeadlineValueValue(String arg0, String arg1) {
    return '示例取货截止时间：$arg0 · $arg1';
  }

  @override
  String get uiDemoData => '演示数据';

  @override
  String get uiSettings => '设置';

  @override
  String get uiAboutPanganKita => '关于 PanganKita';

  @override
  String get uiMessagesFromStores => '商家消息';

  @override
  String get uiPromotionsOffers => '促销与优惠';

  @override
  String get uiOrderHistory => '订单记录';

  @override
  String get uiMyLocation => '我的位置';

  @override
  String get uiHelpCenter => '帮助中心';

  @override
  String get uiLogOut => '退出登录';

  @override
  String get uiTryAnotherSearchTerm => '试试其他搜索词。';

  @override
  String get merchantLoadingEntry => '模拟加载优惠';

  @override
  String get merchantOfflineEntry => '模拟离线模式';

  @override
  String get merchantOfflineStatus => '当前离线';

  @override
  String get merchantOfflineUpdated => '示例数据更新于 18:20 WIB';

  @override
  String merchantOfflineStock(int count) {
    return '截至 18:20 WIB 还有 $count 份';
  }

  @override
  String get merchantOfflineDeadline => '请于 20:00 WIB 前取餐';

  @override
  String get merchantOfflineLock => '离线模式 · 库存已锁定';

  @override
  String merchantOfflineCount(int count) {
    return '上次记录的库存为 $count 份';
  }

  @override
  String get merchantOfflineDraftTitle => '离线创建草稿';

  @override
  String get merchantOfflineDraftHint => '草稿仅保存在本次会话中，不会上传。';

  @override
  String get merchantOfflineDraft => '创建离线草稿';

  @override
  String get merchantOfflineRetry => '正在重试…';

  @override
  String get uiMerchantPreviewLink => '查看商家预览';

  @override
  String get uiManageSurplus => '管理剩余食品';

  @override
  String get uiAddFood => '添加食品';

  @override
  String get uiDemoStoreMedan => '晚间面包店 · 棉兰';

  @override
  String get uiMerchantDemoStock => '商家预览 · 示例数据与库存';

  @override
  String get uiDemoDate => '2026年12月14日，星期一';

  @override
  String get uiEightPackagesToday => '今日共有8份可用';

  @override
  String get uiThreeOrdersToPrepare => '3笔待准备订单 · 示例';

  @override
  String get uiNearestDeadline => '最近截止时间 19:00 WIB';

  @override
  String get uiView => '查看';

  @override
  String get uiEightPackagesExpire => '8份剩余食品于20:00 WIB到期';

  @override
  String get uiEditOffer => '编辑商品';

  @override
  String get uiSaveFiftyPercent => '节省50%';

  @override
  String get uiPickupTimeDemo => '18:00–20:00 WIB取货';

  @override
  String get uiBackToCustomerHome => '返回顾客首页';

  @override
  String get uiDemoStore => '示例商家';

  @override
  String get uiDemoOfferOptions => '示例商品选项';

  @override
  String get merchantSurplusNav => '优惠';

  @override
  String get merchantSurplusResultsNav => '成果';

  @override
  String get merchantSurplusActiveTab => '进行中（2）';

  @override
  String get merchantSurplusDraftTab => '草稿（1）';

  @override
  String get merchantSurplusClosedTab => '已关闭';

  @override
  String get merchantSurplusDraftEmpty => '1 份示例草稿 · 暂不可编辑';

  @override
  String get merchantSurplusClosedEmpty => '此预览中没有已关闭的优惠';

  @override
  String get merchantSurplusUnavailableNav => '此商家页面暂不可用。';

  @override
  String get merchantSurplusCroissant => '奶油夹心可颂';

  @override
  String get merchantSurplusChocolateBread => '巧克力夹心面包';

  @override
  String merchantSurplusStock(int available, int reserved) {
    return '$available 份可领取 · $reserved 份已预订';
  }

  @override
  String get uiMerchantOrdersTitle => '店铺订单';

  @override
  String get uiMerchantScanQr => '扫描二维码';

  @override
  String get uiMerchantOrdersDemo => '店铺预览 · 所有订单均为示例';

  @override
  String get uiMerchantOrdersSort => '排序：最近取货截止时间';

  @override
  String get uiMerchantReadyAction => '标记为可取货';

  @override
  String get uiMerchantSampleBuyer => '示例订单 · 示例买家';

  @override
  String get uiMerchantChatTooltip => '示例订单聊天';

  @override
  String get merchantOrdersPreparingTab => '准备中';

  @override
  String get merchantOrdersReadyTab => '待取餐';

  @override
  String get merchantOrdersCompletedTab => '已完成';

  @override
  String merchantOrdersTabCount(String label, int count) {
    return '$label，$count 笔示例订单';
  }

  @override
  String get merchantOrdersReadyEmpty => '此预览中没有待取餐的订单。';

  @override
  String get merchantOrdersCompletedEmpty => '此预览中没有已完成的订单。';

  @override
  String merchantOrdersQueueAlert(int count) {
    return '有 $count 笔订单需要准备（示例）';
  }

  @override
  String merchantOrdersEarliest(String time) {
    return '最早截止时间：$time WIB';
  }

  @override
  String merchantOrdersDeadline(String time) {
    return '取餐截止时间：$time WIB 前';
  }

  @override
  String get merchantOrdersCroissant => '奶油夹心可颂';

  @override
  String get merchantOrdersChocolateBread => '巧克力夹心面包';

  @override
  String merchantOrdersBuyer(String reference, String buyer) {
    return '$reference · 示例顾客 $buyer';
  }

  @override
  String merchantOrdersProduct(int quantity, String product) {
    return '$product × $quantity';
  }

  @override
  String merchantOrdersPayment(String amount) {
    return '$amount · 到店支付（示例）';
  }

  @override
  String get merchantOrdersColdNote => '示例备注：交付时保持冷藏';

  @override
  String get merchantOfferTitle => '添加食品';

  @override
  String get merchantOfferPreview => '商家预览 · 示例数据';

  @override
  String get merchantOfferMerchant => 'Toko Roti Sore · 棉兰';

  @override
  String get merchantOfferStep => '第 1 步，共 4 步 · 优惠详情';

  @override
  String get merchantOfferChangePhoto => '更换照片';

  @override
  String get merchantOfferPhotoHelp => '为预览选择示例照片。';

  @override
  String get merchantOfferCroissant => '奶油夹心可颂';

  @override
  String get merchantOfferChocolateBread => '巧克力夹心面包';

  @override
  String get merchantOfferSampleContents => '1 个可颂';

  @override
  String get merchantOfferFoodName => '食品名称';

  @override
  String get merchantOfferCategory => '类别';

  @override
  String get merchantOfferBakery => '面包和糕点';

  @override
  String get merchantOfferRice => '米饭类';

  @override
  String get merchantOfferSnacks => '小吃';

  @override
  String get merchantOfferOriginalPrice => '原价';

  @override
  String get merchantOfferSurplusPrice => '余量食品价';

  @override
  String merchantOfferSavings(int percent) {
    return '节省 $percent%';
  }

  @override
  String get merchantOfferPackages => '可售份数';

  @override
  String get merchantOfferPackagesHelp => '仅填写未预订的份数（示例）。';

  @override
  String get merchantOfferAddPack => '增加一份';

  @override
  String get merchantOfferRemovePack => '减少一份';

  @override
  String get merchantOfferContents => '每份内容';

  @override
  String get merchantOfferContentsHint => '例如：1 个可颂、2 个面包等。';

  @override
  String get merchantOfferSaveDraft => '保存草稿';

  @override
  String get merchantOfferSaveUnavailable => '无法从此入口保存草稿。';

  @override
  String merchantOfferSaved(String time) {
    return '草稿已在本次会话中保存 · $time';
  }

  @override
  String get merchantOfferLocalOnly => '草稿仅在本次预览会话中保留。';

  @override
  String get merchantOfferNext => '继续设置时间和储存条件';

  @override
  String get merchantOfferNextUnavailable => '暂未提供时间和储存设置。优惠未发布。';

  @override
  String get merchantOfferRequired => '必填。';

  @override
  String get merchantOfferPriceError => '请输入大于零的整数印尼盾金额。';

  @override
  String get merchantOfferDiscountError => '余量食品价必须低于原价。';

  @override
  String get uiOrderReportStatusEntry => '查看示例报告状态';

  @override
  String get uiOrderReportStatusTitle => '报告状态';

  @override
  String get uiOrderReportStatusIdentifiers =>
      '#LP-DEMO-0241 · 订单 #PK-DEMO-1042';

  @override
  String get uiOrderReportStatusDisclaimer => '离线预览 · 并非真实报告';

  @override
  String get uiOrderReportStatusPhoto => '示例附件';

  @override
  String get uiOrderReportStatusReviewed => '审核中';

  @override
  String get uiOrderReportStatusReviewedHint => '此示例展示报告已收到并正在处理的状态。';

  @override
  String get uiOrderReportStatusRequest => '示例请求';

  @override
  String get uiOrderReportStatusRefund => '退款申请 · 30,000 印尼盾';

  @override
  String get uiOrderReportStatusPending => '尚未作出决定';

  @override
  String get uiOrderReportStatusSampleAttachment => '1 个示例附件';

  @override
  String get uiOrderReportStatusMoreInfo => '还有补充信息吗？';

  @override
  String get uiOrderReportStatusNoUpload => '离线预览无法发送信息或照片。';

  @override
  String get uiOrderReportStatusAddInfo => '补充信息';

  @override
  String get uiOrderReportStatusNoSupport => '离线预览未连接实时客服。';

  @override
  String get uiOrderReportStatusContact => '联系支持';

  @override
  String get uiOrderReportStatusPhotoDisclaimer => '仅为示意图，未上传任何照片。';

  @override
  String get uiOrderReportStatusReceived => '已收到报告';

  @override
  String get uiOrderReportStatusReceivedTime => '12 月 14 日 · 19:32（印尼西部时间）';

  @override
  String get uiOrderReportStatusEvidenceReview => '正在核查证据';

  @override
  String get uiOrderReportStatusReviewTime => '12 月 14 日 · 19:40（印尼西部时间）';

  @override
  String get uiOrderReportStatusReviewNote => '在此示例中，与店铺一起核查详情。';

  @override
  String get uiOrderReportStatusDecision => '报告处理结果';

  @override
  String get uiOrderReportStatusDecisionNote => '此示例尚未作出决定。';

  @override
  String get uiOrderReportStatusViewPhoto => '查看';

  @override
  String get reportStatusPreviewOptions => '报告状态预览选项';

  @override
  String get reportStatusNeedsInfo => '需要补充信息';

  @override
  String get reportStatusClosed => '报告已结束';

  @override
  String get reportStatusClosedSample => '报告已结束 · 示例';

  @override
  String get reportStatusPhotoNeeded => '需要包装照片';

  @override
  String get reportStatusPhotoRequest => '在此示例中，店铺请求提供商品标签或包装照片。';

  @override
  String get reportStatusReplyHint => '没有照片？也可以预览不附照片的回复。';

  @override
  String get reportStatusSampleRequest => '示例请求';

  @override
  String get reportStatusReplyWithoutPhoto => '回复但不附照片';

  @override
  String get reportStatusSampleReceivedAt => '示例时间 · 19:32（印尼西部时间）';

  @override
  String get reportStatusInfoRequested => '已请求补充信息';

  @override
  String get reportStatusSampleRequestedAt => '示例时间 · 20:05（印尼西部时间）';

  @override
  String get reportStatusRefundOutcome => '已收到退款';

  @override
  String get reportStatusSampleConfirmation => '顾客确认 · 示例';

  @override
  String get reportStatusAmount => '金额';

  @override
  String get reportStatusSampleAmount => '30,000 印尼盾 · 示例';

  @override
  String get reportStatusMethod => '方式';

  @override
  String get reportStatusSampleMethod => '由店铺直接退还 · 示例';

  @override
  String get reportStatusConfirmed => '已确认';

  @override
  String get reportStatusSampleDoneAt => '示例时间 · 20:20（印尼西部时间）';

  @override
  String get reportStatusStoreApproved => '店铺已同意';

  @override
  String get reportStatusSampleApprovalAt => '示例时间 · 18:00（印尼西部时间）';

  @override
  String get reportStatusReceiptConfirmed => '已确认收款';

  @override
  String get reportStatusNoRefund => '这只是示例，没有发生任何退款。';

  @override
  String get reportStatusBackToOrder => '返回订单';

  @override
  String get reportStatusStillAnIssue => '还有问题？';

  @override
  String get uiFoodInformationTitle => '食品信息';

  @override
  String get uiFoodInformationOpen => '查看食品信息';

  @override
  String get uiFoodInformationSubtitle => '配料、储存与处理详情';

  @override
  String get uiFoodInformationPrepared => '制作时间';

  @override
  String get uiFoodInformationExamplePickup => '示例取餐时间';

  @override
  String get uiFoodInformationOffline => '离线预览 · 未连接店铺数据';

  @override
  String get uiFoodInformationAsk => '询问店铺（预览）';

  @override
  String get uiFoodInformationUseBy => '店铺提供的食用期限';

  @override
  String get uiFoodInformationNoLimit => '此预览未提供店铺标注的食用期限。';

  @override
  String get uiFoodInformationStorage => '储存与处理';

  @override
  String get uiFoodInformationAtStore => '在店内';

  @override
  String get uiFoodInformationAfterPickup => '取餐后';

  @override
  String get uiFoodInformationIngredients => '配料与过敏原';

  @override
  String get uiFoodInformationMainIngredients => '主要配料';

  @override
  String get uiFoodInformationAllergenUnknown => '过敏原和交叉接触情况未知';

  @override
  String get uiFoodInformationNoAssumption => '缺少信息并不意味着不含过敏原。';

  @override
  String get orderReportLink => '报告问题（预览）';

  @override
  String get orderReportTitle => '报告问题';

  @override
  String get orderReportSampleOrder => '示例订单';

  @override
  String orderReportSampleReference(String reference) {
    return '示例订单 · $reference';
  }

  @override
  String orderReportQuantityTitle(int quantity, String title) {
    return '$quantity 份 · $title';
  }

  @override
  String get orderReportAttachmentLimit => '最多添加一张示例图片，不会上传文件。';

  @override
  String get orderReportOffline => '离线预览。填写的内容不会发送或保存。';

  @override
  String get orderReportIssue => '问题类型';

  @override
  String get orderReportQuality => '食品质量';

  @override
  String get orderReportPickup => '取餐问题';

  @override
  String get orderReportChooseIssue => '请选择问题类型。';

  @override
  String get orderReportDetails => '描述问题';

  @override
  String orderReportMinimum(int count) {
    return '请至少填写 $count 个字符来描述问题。';
  }

  @override
  String get orderReportPhoto => '辅助照片（可选）';

  @override
  String get orderReportSamplePhoto => '示例图片';

  @override
  String get orderReportAddPhoto => '添加示例照片';

  @override
  String get orderReportRemovePhoto => '移除示例照片';

  @override
  String get orderReportResolution => '期望的解决方式';

  @override
  String get orderReportReplacement => '更换餐品';

  @override
  String get orderReportRefund => '退款';

  @override
  String get orderReportChooseResolution => '请选择期望的解决方式。';

  @override
  String get orderReportResolutionNote => '不会处理任何更换或退款请求。';

  @override
  String get orderReportCheck => '检查示例表单';

  @override
  String get orderReportChecked => '示例表单已填写完整。未发送任何报告。';

  @override
  String get orderReportDemoOptions => '报告模拟选项';

  @override
  String get orderReportDemoNormal => '常规表单';

  @override
  String get orderReportDemoSendOption => '模拟提交报告';

  @override
  String get orderReportDemoPhotoOption => '模拟照片上传失败';

  @override
  String get orderReportDemoStart => '模拟发送';

  @override
  String get orderReportDemoSending => '正在模拟提交…';

  @override
  String get orderReportDemoProgressHint => '请稍候。此模拟不会生成报告编号。';

  @override
  String get orderReportDemoSendFailed => '报告未发送 · 模拟';

  @override
  String get orderReportDemoFailureRetains => '此页面保持打开时会保留已填内容。';

  @override
  String get orderReportDemoRetryHint => '可再次模拟，不会发送数据。';

  @override
  String get orderReportDemoRetrySend => '模拟重新发送';

  @override
  String get orderReportDemoKeepDraft => '在本次会话中保留草稿';

  @override
  String get orderReportDemoDraftKept => '已填内容仅保留在此表单中，关闭页面后清除。';

  @override
  String get orderReportDemoPhotoFailed => '照片上传失败 · 模拟';

  @override
  String get orderReportDemoRetryPhoto => '重试';

  @override
  String get orderReportDemoNoPhotoHint => '未访问任何文件。无需照片即可继续模拟。';

  @override
  String get orderReportDemoSendWithoutPhoto => '模拟不附照片发送';

  @override
  String get orderReportDemoPhotoReady => '示例图片已就绪。未上传任何照片。';

  @override
  String get orderReportDemoRemovePhoto => '移除';

  @override
  String get orderReportDemoOffline => '离线模拟。已填内容只在此页面打开时保留。';

  @override
  String get foodPreviewMenu => '食品信息示例';

  @override
  String get foodPreviewMissing => '当前商品 · 暂无信息';

  @override
  String get foodPreviewLoaded => '完整示例';

  @override
  String get foodPreviewLoading => '加载示例';

  @override
  String get foodPreviewOffline => '离线示例';

  @override
  String get foodPreviewDemo => '模拟 · 非当前商品信息';

  @override
  String get foodPreviewFetching => '正在加载食品信息…';

  @override
  String get foodPreviewCached => '已离线 · 示例副本 17:40 WIB';

  @override
  String get foodPreviewSaved => '已保存信息';

  @override
  String get foodPreviewRetry => '尝试重新连接';

  @override
  String get foodPreviewStale => '暂时无法检查更新。';

  @override
  String get foodPreviewUpdated => '商家示例 · 更新于12月14日 17:40 WIB';

  @override
  String get foodPreviewLimit => '12月14日 · 21:00 WIB';

  @override
  String get foodPreviewCondition => '以遵照示例商家的要求冷藏为前提。';

  @override
  String get foodPreviewMade => '12月14日 · 14:00 WIB';

  @override
  String get foodPreviewWindow => '12月14日 · 18:00–20:00 WIB';

  @override
  String get foodPreviewChilled => '冷藏（0–4°C）';

  @override
  String get foodPreviewCarry => '用保冷袋携带，尽快放入冰箱冷藏。';

  @override
  String get foodPreviewCream => '乳脂馅需保持冷藏。';

  @override
  String get foodPreviewIngredients => '小麦粉、牛奶、鸡蛋、黄油、糖、酵母、奶油。';

  @override
  String get foodPreviewAllergens => '过敏原含小麦、牛奶和鸡蛋。';

  @override
  String get foodPreviewContact => '暂无交叉接触信息。';

  @override
  String get foodPreviewAsk => '此为独立示例，商家未连接。';

  @override
  String get foodDemoBakery => '晚间面包店';

  @override
  String get foodDemoCity => '棉兰';

  @override
  String get foodDemoAllergyHeading => '含有过敏原';

  @override
  String get foodDemoWheat => '小麦';

  @override
  String get foodDemoMilk => '牛奶';

  @override
  String get foodDemoEggs => '鸡蛋';

  @override
  String get foodDemoIngredientsHeading => '配料';

  @override
  String get foodDemoAllergensHeading => '过敏原';

  @override
  String get foodDemoLoadingHint => '加载完成后将显示详细信息。';

  @override
  String get foodDemoHandling => '特殊处理';

  @override
  String get merchantTimingTitle => '时间与储存';

  @override
  String get merchantTimingStep => '第 2 步（共 4 步）· 时间与储存';

  @override
  String get merchantTimingNotice => '商家预览，不构成食品安全指引。保存草稿会在本次预览中同时保留优惠详情和时间。';

  @override
  String get merchantTimingPrepared => '制作或烹饪时间';

  @override
  String get merchantTimingPreparedDate => '制作日期';

  @override
  String get merchantTimingPreparedTime => '制作时间';

  @override
  String get merchantTimingLimit => '商家的食用时限（示例）';

  @override
  String get merchantTimingLimitDate => '示例截止日期';

  @override
  String get merchantTimingLimitTime => '示例截止时间';

  @override
  String get merchantTimingCondition => '示例时限对应所选的储存条件。';

  @override
  String get merchantTimingPickup => '取餐时段示例 · WIB';

  @override
  String get merchantTimingSameDay => '示例取餐日期与制作日期相同。';

  @override
  String get merchantTimingPickupStart => '开始';

  @override
  String get merchantTimingPickupEnd => '结束';

  @override
  String get merchantTimingStorage => '制作后的储存方式';

  @override
  String get merchantTimingStorageSelect => '选择示例储存条件';

  @override
  String get merchantTimingChilled => '冷藏（示例）';

  @override
  String get merchantTimingFrozen => '冷冻（示例）';

  @override
  String get merchantTimingRoom => '室温（示例）';

  @override
  String get merchantTimingUnknown => '尚不清楚';

  @override
  String get merchantTimingStoreNote => '商家备注（可选）';

  @override
  String get merchantTimingAfterPickup => '添加自定义提示（可选）';

  @override
  String get merchantTimingCustomerNote => '给顾客的示例备注（可选）';

  @override
  String get merchantTimingSaved => '优惠详情和时间已保存到本次预览的草稿。';

  @override
  String get merchantTimingNext => '继续填写食材与过敏原';

  @override
  String get merchantTimingNextUnavailable => '食材与过敏原步骤尚未开放，未发布任何优惠。';

  @override
  String get merchantTimingIncomplete => '请填写示例日期、时间和储存选项。';

  @override
  String get merchantTimingLimitError => '示例截止时间必须晚于制作时间。';

  @override
  String get merchantTimingPickupError => '取餐结束时间必须晚于开始时间。';

  @override
  String get merchantTimingBoundsError => '示例自取不得早于制作时间，并且必须在商家填写的示例截止时间之前结束。';

  @override
  String get merchantTimingEndAfterLimit => '自取必须在商家填写的示例截止时间之前结束。';

  @override
  String merchantTimingUseSuggestedEnd(String time) {
    return '使用 $time WIB（建议）';
  }

  @override
  String get merchantTimingExampleInstructions => '提示文案示例，不构成食品安全指引';

  @override
  String get merchantTimingExampleRefrigerate => '请尽快冷藏';

  @override
  String get merchantTimingExampleConsume => '请尽快食用';

  @override
  String get merchantFailureMenu => '商家预览选项';

  @override
  String get merchantFailureEntry => '模拟加载失败';

  @override
  String get merchantFailureBack => '返回示例优惠列表';

  @override
  String get merchantFailureTitle => '优惠加载失败';

  @override
  String get merchantFailureDescription => '这是加载失败的模拟画面。点击重试可返回示例列表，不会连接服务器。';

  @override
  String get merchantFailureRetry => '重试';

  @override
  String get merchantFailureOpenDraft => '打开已保存的草稿';

  @override
  String get merchantFailureNoDraft => '本次预览会话中没有已保存的草稿。';

  @override
  String get merchantFailureSupport => '联系我们（演示）';

  @override
  String get merchantFailureNoSupport => '此模拟画面未连接商家客服。';

  @override
  String get merchantFailureTabActive => '进行中';

  @override
  String get merchantFailureTabDraft => '草稿';

  @override
  String get merchantFailureTabClosed => '已关闭';

  @override
  String get merchantFailureRetrying => '正在重试示例列表，不会连接服务器。';

  @override
  String get merchantFailureSavedDraft => '打开已保存的草稿（1）';

  @override
  String get merchantEmptyMenu => '商家预览选项';

  @override
  String get merchantEmptyEntry => '模拟余量空状态';

  @override
  String get merchantEmptyBack => '返回示例优惠列表';

  @override
  String get merchantEmptyTitle => '暂无进行中的优惠';

  @override
  String get merchantEmptyNotice => '这是进行中标签页为空的示例。常规优惠列表没有变化。';

  @override
  String get merchantEmptyChecklist => '为示例准备三项信息';

  @override
  String get merchantEmptyPhoto => '示例照片和描述';

  @override
  String get merchantEmptyTiming => '取餐时间和食用期限';

  @override
  String get merchantEmptyPriceQuantity => '示例余量价格和数量';

  @override
  String get merchantEmptyAdd => '添加食物';

  @override
  String get merchantEmptyResume => '继续已保存的草稿（1 份）';

  @override
  String get merchantEmptyNoDraft => '本次预览会话中还没有保存的草稿。';

  @override
  String get merchantEmptyReplacementNote => '保存新草稿后，将替换本次会话中的示例草稿。';

  @override
  String get merchantEmptyTabActive => '进行中';

  @override
  String get merchantEmptyTabDraft => '草稿';

  @override
  String get merchantEmptyTabClosed => '已关闭';

  @override
  String get merchantEmptyTabSaved => '草稿（1）';

  @override
  String get merchantEmptyEditorFresh => '新草稿。保存后将替换本次会话先前保存的草稿。';

  @override
  String get merchantEmptyEditorMissingArtwork => '尚未选择示例图片';

  @override
  String get merchantCopyTitle => '复制草稿';

  @override
  String get merchantCopyUnpublished => '尚未发布';

  @override
  String get merchantCopyNotice => '商家预览。这是示例副本，不代表真实库存或优惠。';

  @override
  String get merchantCopyBanner => '已复制到示例草稿';

  @override
  String get merchantCopyClosedSample => '取餐时段已结束';

  @override
  String get merchantCopyEntry => '再次提供';

  @override
  String get merchantCopyProductName => '商品名称';

  @override
  String get merchantCopySampleName => '奶油可颂';

  @override
  String get merchantCopyNormalPrice => '示例原价';

  @override
  String get merchantCopyDiscountPrice => '示例余量价';

  @override
  String get merchantCopyDiscount => '五折';

  @override
  String get merchantCopyBatch => '填写新批次信息';

  @override
  String get merchantCopyQuantity => '示例份数';

  @override
  String get merchantCopyPrepared => '制作或烹饪时间';

  @override
  String get merchantCopyLimit => '商家标注的食用时限（示例）';

  @override
  String get merchantCopyPickup => '示例取餐时段 · 印尼西部时间';

  @override
  String get merchantCopyPreparedDate => '制作日期';

  @override
  String get merchantCopyPreparedTime => '制作时间';

  @override
  String get merchantCopyLimitDate => '示例时限日期';

  @override
  String get merchantCopyLimitTime => '示例时限时间';

  @override
  String get merchantCopyPickupStart => '取餐开始时间';

  @override
  String get merchantCopyPickupEnd => '取餐结束时间';

  @override
  String get merchantCopyStart => '开始';

  @override
  String get merchantCopyEnd => '结束';

  @override
  String get merchantCopyChooseDate => '选择日期';

  @override
  String get merchantCopyChooseTime => '选择时间';

  @override
  String get merchantCopyFresh => '仅复制示例名称和价格。示例取餐安排在制作当日。';

  @override
  String get merchantCopySave => '先保存草稿';

  @override
  String get merchantCopySaved => '示例草稿已保存在当前预览会话中。';

  @override
  String get merchantCopyIncomplete => '请填写大于零的份数以及示例批次的日期和时间。';

  @override
  String get merchantCopyLimitOrder => '示例时限必须晚于制作时间。';

  @override
  String get merchantCopyPickupOrder => '示例取餐结束时间必须晚于开始时间。';

  @override
  String get merchantCopyPickupBounds => '取餐起始时间不得早于制作时间，且须在示例时限前结束。';

  @override
  String get merchantCopyUnavailable => '未发布任何优惠。此按钮仅用于预览。';

  @override
  String get merchantCopyCheck => '检查示例草稿';

  @override
  String get uiMerchantVerificationAction => '查看取餐码';

  @override
  String get uiMerchantVerificationEnterTitle => '检查取餐码';

  @override
  String get uiMerchantVerificationTitle => '取餐核验';

  @override
  String get uiMerchantVerificationStatus => '取餐状态';

  @override
  String get uiMerchantVerificationDisclaimer => '离线预览 · 仅限示例订单和示例码';

  @override
  String get uiMerchantVerificationHandoffIntro => '交付餐品前的核验示例';

  @override
  String get uiMerchantVerificationMismatch => '此代码不在店铺示例中。';

  @override
  String get uiMerchantVerificationLength => '请输入六位示例码。';

  @override
  String get uiMerchantVerificationCameraTitle => '演示中无法使用摄像头';

  @override
  String get uiMerchantVerificationCameraHelp => '演示不会访问摄像头。请手动输入示例码。';

  @override
  String get uiMerchantVerificationEnterInstruction => '请输入示例取餐码。';

  @override
  String get uiMerchantVerificationSampleCodes =>
      '输入 000000 查看匹配结果，或输入 000001 查看状态未确认示例。请勿使用顾客的取餐码。';

  @override
  String get uiMerchantVerificationQrPreview => '预览扫码';

  @override
  String get uiMerchantVerificationSixDigits => '6 位数字';

  @override
  String get uiMerchantVerificationCheck => '检查代码';

  @override
  String get uiMerchantVerificationRetry => '重新检查';

  @override
  String get uiMerchantVerificationMatch => '代码匹配 · 订单 #DEMO-VER-1042';

  @override
  String get uiMerchantVerificationKeepCold => '冷藏处理示例';

  @override
  String get uiMerchantVerificationStoreNote => '这是店铺备注示例，不是食品安全指南。';

  @override
  String get uiMerchantVerificationSimulateOnly => '仅供模拟，不会修改订单。';

  @override
  String get uiMerchantVerificationConfirm => '模拟交付';

  @override
  String get uiMerchantVerificationOtherCode => '检查其他代码';

  @override
  String get uiMerchantVerificationFoodCheck => '示例餐品及数量相符。';

  @override
  String get uiMerchantVerificationPaymentCheck => '已收到示例付款。';

  @override
  String get uiMerchantVerificationVerificationCode => '核验码';

  @override
  String get uiMerchantVerificationWindowLabel => '取餐时段';

  @override
  String get uiMerchantVerificationWindow => '18:00 至 19:00（印尼西部时间）';

  @override
  String get uiMerchantVerificationAtStore => '到店付款';

  @override
  String get uiMerchantVerificationUnpaid => '30,000 印尼盾 · 未付款';

  @override
  String get uiMerchantVerificationBuyer => 'Nadia（示例）';

  @override
  String get uiMerchantVerificationItem => '2 份 · 奶油可颂';

  @override
  String get uiMerchantVerificationReady => '可取餐（示例）';

  @override
  String get uiMerchantVerificationSuccess => '取餐模拟成功';

  @override
  String get uiMerchantVerificationSuccessBody => '在模拟中，Nadia 已收到 2 份餐品。';

  @override
  String get uiMerchantVerificationNoTransaction => '这仅为剩余食品交付流程示例，未记录任何交易。';

  @override
  String get uiMerchantVerificationReturn => '返回队列';

  @override
  String get uiMerchantVerificationViewDetails => '查看详情';

  @override
  String get uiMerchantVerificationProduct => '奶油可颂';

  @override
  String get uiMerchantVerificationPacks => '2 份';

  @override
  String get uiMerchantVerificationConfirmationTime => '示例确认时间';

  @override
  String get uiMerchantVerificationConfirmationDate =>
      '12 月 14 日 · 18:42（印尼西部时间）';

  @override
  String get uiMerchantVerificationUsed => '示例订单已取餐';

  @override
  String get uiMerchantVerificationUsedHelp => '此示例码在本次模拟中已使用。';

  @override
  String get uiMerchantVerificationViewOrderDetails => '查看订单详情';

  @override
  String get uiMerchantVerificationUncertain => '取餐状态未确认';

  @override
  String get uiMerchantVerificationUncertainHelp => '这是连接中断的示例。请先检查状态再重试。';

  @override
  String get uiMerchantVerificationPending => '等待示例状态检查';

  @override
  String get uiMerchantVerificationDuplicateGuard => '请勿重复交付同一订单。';

  @override
  String get uiMerchantVerificationStatusUnavailable => '离线演示无法检查状态。';

  @override
  String get uiMerchantVerificationCheckStatus => '检查状态';

  @override
  String get uiMerchantVerificationSupportUnavailable => '离线演示未连接店铺支持。';

  @override
  String get uiMerchantVerificationStoreSupport => '店铺支持';

  @override
  String get uiMerchantVerificationCorrection => '请再次检查示例码的六位数字。';

  @override
  String sellerAvailable(String count) {
    return '$count 份可供预订，截止至印尼西部时间 20:00';
  }

  @override
  String get sellerManage => '管理';

  @override
  String get sellerReceived => '已收款（示例）';

  @override
  String get sellerStepThree => '第 3 步，共 4 步 · 示例草稿';

  @override
  String get sellerExpand => '查看详情';

  @override
  String get sellerCollapse => '收起详情';

  @override
  String get sellerBuyerPreview => '买家预览';

  @override
  String get sellerOriginal => '原价';

  @override
  String get sellerHandling => '特殊处理';

  @override
  String get sellerOptional => '选填';

  @override
  String get sellerMainHint => '填写主要配料';

  @override
  String get sellerReviewed => '此示例中商店已检查填写的内容。';

  @override
  String get sellerDate => '日期';

  @override
  String get sellerHour => '时间';

  @override
  String get sellerMade => '制作或烹饪时间';

  @override
  String get sellerLimit => '商店提供的食用期限';

  @override
  String get sellerSameDay => '当日取货 · 印尼西部时间';

  @override
  String get sellerNote => '商店备注';

  @override
  String get sellerInstructions => '顾客须知';

  @override
  String get sellerCopy => '再次上架';

  @override
  String get sellerCopyLock => '复制的草稿 · 无法在此处更改名称和价格。';

  @override
  String get sellerNewQuantity => '新数量';

  @override
  String get sellerCopyTime => '时间与数量仅适用于此副本。';

  @override
  String get sellerCheckDraft => '检查草稿';

  @override
  String get merchantOrdersHandledTitle => '已全部处理';

  @override
  String merchantOrdersPickupTotal(int count) {
    return '今天已领取 $count 份示例餐品。';
  }

  @override
  String get merchantOrdersViewCompleted => '查看已完成的订单';

  @override
  String get pickupSimulateDenied => '模拟拒绝相机权限';

  @override
  String get pickupPermissionTitle => '未授权使用相机';

  @override
  String get pickupPermissionPrompt => '允许访问相机以扫描取餐码。';

  @override
  String get pickupPermissionSettings => '打开设置';

  @override
  String get pickupPermissionDemoTitle => '相机设置预览';

  @override
  String get pickupPermissionDemoBody => '此演示不会打开设备设置或申请相机权限。请输入示例取餐码以继续。';

  @override
  String get pickupPermissionOrCode => '或输入取餐码';

  @override
  String get pickupPermissionHint => '没有相机也可以输入示例取餐码。';

  @override
  String get uiMerchantVerificationManualFallback => '不使用相机输入取餐码';

  @override
  String get uiMerchantVerificationAlreadyUsed => '此示例码无法再次使用。';

  @override
  String get uiMerchantVerificationUnpaidStatus => '未付款（示例）';

  @override
  String get merchantDemoCashier => '由示例收银员记录';

  @override
  String get merchantReviewTitle => '查看优惠';

  @override
  String get merchantReviewSubtitle => '请再次检查优惠草稿的详细信息。';

  @override
  String get merchantReviewDraft => '草稿 · 买家不可见';

  @override
  String merchantReviewPackages(int count) {
    return '草稿中有 $count 份';
  }

  @override
  String get merchantReviewDetails => '优惠详情';

  @override
  String get merchantReviewPickup => '取餐';

  @override
  String get merchantReviewPreparation => '制作时间';

  @override
  String get merchantReviewConsumeBy => '商家标注的食用期限';

  @override
  String get merchantReviewStorage => '储存';

  @override
  String get merchantReviewAllergens => '配料和过敏原';

  @override
  String get merchantReviewMissing => '暂无';

  @override
  String get merchantReviewPreviewNote => '仅供预览。请在编辑器中修改草稿。暂不支持发布。';

  @override
  String get merchantReviewBack => '返回草稿';

  @override
  String get merchantReviewUnavailable => '请从优惠编辑器打开此预览。';

  @override
  String get merchantReviewOpen => '查看示例草稿';

  @override
  String get closedSold => '已售罄';

  @override
  String get closedZero => '剩余 0 份';

  @override
  String closedQueue(int count) {
    return '店铺有 $count 笔订单正在备餐';
  }

  @override
  String closedOrderLink(int count) {
    return '查看订单 ($count)';
  }

  @override
  String get closedRepeatBread => '再次上架面包';

  @override
  String get closedEnd => '于 20:00 WIB 结束 · 3 份未售出';

  @override
  String get closedLimit => '店铺提供的食用期限（示例）· 21:00 WIB';

  @override
  String get closedTip => '取餐时段结束后，优惠随之结束。再次上架前，请重新检查食品状况。';

  @override
  String get publishedEntry => '预览已发布的优惠';

  @override
  String get publishedTitle => '优惠已发布';

  @override
  String get publishedNote => '仅供演示 · 顾客不可见';

  @override
  String get publishedReset => '重置演示';

  @override
  String get publishedStock => '调整剩余库存';

  @override
  String get publishedLess => '减少示例库存';

  @override
  String get publishedMore => '增加示例库存';

  @override
  String get publishedShare => '分享给顾客';

  @override
  String get publishedShareNote => '消息预览 · 未发送任何内容';

  @override
  String get publishedBuyer => '预览顾客页面';

  @override
  String publishedAvailable(int count) {
    return '演示剩余 $count 份';
  }

  @override
  String get merchantReviewPublish => '发布优惠';

  @override
  String get merchantReviewChecked => '我已核对价格、库存和食品信息。';

  @override
  String get merchantManageTitle => '管理优惠';

  @override
  String get merchantManageMerchant => 'Toko Roti Sore · 棉兰';

  @override
  String get merchantManageDemo => '商店模拟 · 示例数据和库存';

  @override
  String get merchantManageActive => '已启用（示例）';

  @override
  String get merchantManagePaused => '已暂停（示例）';

  @override
  String get merchantManageActiveTitle => '示例优惠已启用';

  @override
  String get merchantManagePausedTitle => '示例优惠已暂停';

  @override
  String get merchantManageActiveDescription => '仅在此预览中显示。';

  @override
  String get merchantManagePausedDescription => '暂时停止接收新订单。';

  @override
  String get merchantManageDismiss => '关闭提示';

  @override
  String get merchantManageAvailable => '可用';

  @override
  String get merchantManageReserved => '已预订';

  @override
  String get merchantManageSampleStats => '示例数量 · 无法在此修改库存';

  @override
  String get merchantManageDetails => '示例优惠详情';

  @override
  String get merchantManagePickup => '示例取货时段 · 印尼西部时间 18:00–20:00';

  @override
  String get merchantManageConsume => '此模拟未设置食用期限。';

  @override
  String get merchantManageStorage => '暂无储存信息。';

  @override
  String get merchantManagePause => '暂停示例优惠';

  @override
  String get merchantManageResume => '重新启用示例优惠';

  @override
  String get merchantManagePauseQuestion => '要暂停示例优惠吗？';

  @override
  String get merchantManagePauseExplanation => '此预览只会暂停示例优惠，不会更改真实订单或库存。';

  @override
  String get merchantManageCancel => '取消（保持启用）';

  @override
  String get merchantManageBack => '返回剩余食品';

  @override
  String get merchantManageUnavailable => '优惠示例不可用。';

  @override
  String merchantManagePauseOrders(int count) {
    return '已预订 $count 份。现有示例订单保持不变。';
  }

  @override
  String get merchantManagePauseSchedule => '取餐仍于 20:00 WIB 结束。';

  @override
  String get merchantManageCollected => '已取餐';

  @override
  String get merchantManageEdit => '编辑优惠';

  @override
  String get merchantManageEditHint => '无法编辑此示例优惠。';

  @override
  String get merchantManageOrdersHint => '示例订单尚未关联此优惠。';

  @override
  String get merchantManageHandling => '暂无处理说明。';

  @override
  String merchantManageOrders(int count) {
    return '查看订单（$count）';
  }

  @override
  String get merchantManageMixed => '上架 1 · 暂停 1';

  @override
  String get merchantManagePausedStock => '5 份上架 · 3 份暂停';

  @override
  String get merchantSetupTitle => '设置店铺';

  @override
  String get merchantSetupSave => '保存';

  @override
  String get merchantSetupIntro => '店铺设置预览，不会更改店铺账号。';

  @override
  String get merchantSetupStoreName => '晚间面包店';

  @override
  String get merchantSetupRegion => '棉兰，北苏门答腊 · 示例';

  @override
  String merchantSetupProgress(int completed) {
    return '已完成 3 个步骤中的 $completed 个';
  }

  @override
  String get merchantSetupProfile => '店铺资料';

  @override
  String get merchantSetupProfileHelp => '名称和联系方式仅为示例';

  @override
  String get merchantSetupPickupLocation => '取餐地点';

  @override
  String get merchantSetupPickupLocationHelp => '棉兰 · 示例地点';

  @override
  String get merchantSetupHours => '取餐时段';

  @override
  String get merchantSetupStart => '开始';

  @override
  String get merchantSetupEnd => '结束';

  @override
  String get merchantSetupZone => '示例时区：印尼西部时间（UTC+7）。';

  @override
  String get merchantSetupDirections => '给顾客的说明';

  @override
  String get merchantSetupExampleDirections => '请到收银台取餐并出示订单码。';

  @override
  String get merchantSetupLocalOnly => '取餐时段仅在店铺预览打开期间保留。';

  @override
  String get merchantSetupRangeError => '结束时间必须晚于同一天的开始时间。';

  @override
  String get merchantSetupSaved => '设置已保存在本次预览会话中。';

  @override
  String get merchantSetupSaveContinue => '保存并继续';

  @override
  String get merchantSetupLater => '稍后继续';

  @override
  String get merchantSetupSaveUnavailable => '请从店铺预览打开此设置，以保存示例。';

  @override
  String get merchantSetupEditHelp => '资料和地点仅为示例。您可以修改取餐时间和顾客取餐说明。';

  @override
  String get merchantResultsTitle => '店铺成果';

  @override
  String get merchantResultsStore => '晚间面包店 · 棉兰';

  @override
  String get merchantResultsStoreButton => '示例商店';

  @override
  String get merchantResultsStoreUnavailable => '此预览中尚无店铺资料。';

  @override
  String get merchantResultsDay => '日';

  @override
  String get merchantResultsWeek => '周';

  @override
  String get merchantResultsMonth => '月';

  @override
  String get merchantResultsCustom => '自定义';

  @override
  String get merchantResultsPeriodExample => '示例时段 · 选择范围';

  @override
  String get merchantResultsRevenue => '总收入';

  @override
  String get merchantResultsPackages => '售出份数';

  @override
  String get merchantResultsSaved => '挽救数量';

  @override
  String get merchantResultsUnavailable => '暂无数据';

  @override
  String get merchantResultsEmptyTitle => '此时段尚无取货记录';

  @override
  String get merchantResultsEmptyDescription => '取货数据可用后，成果将显示在这里。';

  @override
  String get merchantResultsViewOrders => '查看进行中的订单';

  @override
  String get merchantResultsChangePeriod => '更改时段';

  @override
  String get merchantResultsDemoNotice => '店铺预览：暂无已核实的交易或影响数据。';

  @override
  String get merchantResultsWeekDemo => '以下是模拟数据，并非门店的真实经营结果。';

  @override
  String get merchantResultsWeekAchievements => '本期示例成果';

  @override
  String get merchantResultsWeekPicked => '份剩余食品已取走';

  @override
  String merchantResultsWeekOffered(String collected, String offered) {
    return '示例供应 $offered 份，已取走 $collected 份';
  }

  @override
  String merchantResultsWeekNotPicked(String count) {
    return '有 $count 份示例套餐尚未记录为已取走';
  }

  @override
  String get merchantResultsWeekReviewOffers => '查看优惠';

  @override
  String get merchantResultsWeekDaily => '每日取餐量（示例）';

  @override
  String merchantResultsWeekDayValue(String day, String count) {
    return '$day：$count 次示例取餐';
  }

  @override
  String get merchantResultsWeekValue => '示例取餐金额';

  @override
  String get merchantResultsWeekRate => '取餐率';

  @override
  String get merchantResultsWeekCarbon => '碳影响';

  @override
  String get merchantResultsWeekNotCalculated => '尚未计算';

  @override
  String get merchantResultsWeekCarbonExplanation => '没有经验证的重量数据或计算方法。';

  @override
  String merchantResultsWeekRange(String start, String end) {
    return '$start至$end';
  }

  @override
  String get merchantIngredientsTitle => '配料与过敏原';

  @override
  String get merchantIngredientsStep => '第 3 步（共 4 步）· 配料与过敏原';

  @override
  String get merchantIngredientsNotice => '商家预览 · 示例信息未经核实';

  @override
  String get merchantIngredientsMain => '主要配料';

  @override
  String get merchantIngredientsMainHint => '填写示例主要配料';

  @override
  String get merchantIngredientsSpecial => '特殊配料与处理';

  @override
  String get merchantIngredientsSpecialHint => '示例备注（选填）';

  @override
  String get merchantIngredientsAllergens => '含有过敏原';

  @override
  String get merchantIngredientsAllergenHint => '请勾选示例中的所有过敏原（必填）。';

  @override
  String get merchantIngredientsWheat => '小麦';

  @override
  String get merchantIngredientsMilk => '牛奶';

  @override
  String get merchantIngredientsEgg => '蛋';

  @override
  String get merchantIngredientsPeanut => '花生';

  @override
  String get merchantIngredientsSoy => '大豆';

  @override
  String get merchantIngredientsSeafood => '海鲜';

  @override
  String get merchantIngredientsNone => '示例中不列出任何过敏原';

  @override
  String get merchantIngredientsCross => '交叉接触';

  @override
  String get merchantIngredientsCrossSelect => '示例状态';

  @override
  String get merchantIngredientsCrossUnknown => '尚不清楚';

  @override
  String get merchantIngredientsCrossPossible => '可能发生（示例）';

  @override
  String get merchantIngredientsAllergenCaution => '未填写不代表不含过敏原。';

  @override
  String get merchantIngredientsConfirmed => '我已检查这些示例填写内容。';

  @override
  String get merchantIngredientsNext => '查看优惠预览';

  @override
  String get merchantIngredientsSaved => '配料草稿已保存到本次预览会话。';

  @override
  String get merchantIngredientsRequired => '请先填写示例主要配料。';

  @override
  String get merchantIngredientsAllergenRequired => '请选择示例过敏原，或明确选择不列出任何过敏原。';

  @override
  String get merchantIngredientsReviewRequired => '请勾选确认已检查示例填写内容。';

  @override
  String get merchantIngredientsNextUnavailable => '无法从此页面查看优惠预览。';

  @override
  String get merchantIngredientsClear => '清除选择';

  @override
  String get merchantIngredientsCrossHint => '可能意外接触过敏原';

  @override
  String get merchantUsedTitle => '取餐码已使用';

  @override
  String get merchantUsedBody => 'Nadia 已于西印尼时间 18:42 领取此示例订单。';

  @override
  String get merchantUsedStatus => '已领取 · 西印尼时间 18:42';

  @override
  String get merchantUsedClear => '清除';

  @override
  String get merchantUsedScan => '扫描二维码';

  @override
  String get merchantCheckTitle => '检查取餐码';

  @override
  String get merchantModeLabel => '商家模式';

  @override
  String get merchantFinalStep => '第 4 步（共 4 步）· 查看优惠';

  @override
  String get merchantFinalPreview => '顾客卡片预览';

  @override
  String get merchantFinalDetails => '详情与库存';

  @override
  String get merchantFinalTiming => '取餐时间与储存';

  @override
  String get merchantFinalSave => '保存草稿';

  @override
  String get merchantFinalPublish => '发布优惠';

  @override
  String get merchantFinalUnavailable => '商家预览 · 暂不支持发布。';

  @override
  String get merchantFinalEdit => '编辑';

  @override
  String get merchantFinalPickup => '自提';

  @override
  String get merchantFinalPrice => '优惠价';

  @override
  String get merchantFinalNormal => '原价';

  @override
  String get merchantFinalStock => '库存';

  @override
  String merchantFinalPackages(int count) {
    return '$count 份';
  }

  @override
  String merchantFinalRemaining(int count) {
    return '剩余 $count 份';
  }
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get navHome => '首页';

  @override
  String get navOrders => '订单';

  @override
  String get navChat => '聊天';

  @override
  String get navMap => '地图';

  @override
  String get navNotifications => '通知';

  @override
  String get settingsTitle => '设置';

  @override
  String get backToProfile => '返回个人资料';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsDemo => '通知设置仅用于演示，不会保存。';

  @override
  String get accountTitle => '账户';

  @override
  String get changePassword => '修改密码';

  @override
  String get languageLabel => '语言';

  @override
  String get aboutPanganKita => '关于 PanganKita';

  @override
  String get terms => '条款与条件';

  @override
  String get privacy => '隐私政策';

  @override
  String get helpCenter => '帮助中心';

  @override
  String get settingsFooter => 'PanganKita • 演示设置';

  @override
  String get ordersUpdate => '订单更新';

  @override
  String get ordersUpdateDescription => '接收订单状态通知。';

  @override
  String get merchantMessages => '商家消息';

  @override
  String get merchantMessagesDescription => '接收所选商家的消息通知。';

  @override
  String get promotions => '促销与优惠';

  @override
  String get promotionsDescription => '获取促销、折扣及特别优惠信息。';

  @override
  String get languageIndonesian => '印度尼西亚语';

  @override
  String get languageEnglish => '英语';

  @override
  String get languageChinese => '简体中文';

  @override
  String get uiExampleOrderUnavailable => '示例订单不可用。';

  @override
  String get uiExampleMerchantChatUnavailable => '示例商家聊天不可用。';

  @override
  String get uiExamplePickupUnavailable => '示例取货信息不可用。';

  @override
  String get uiExampleReviewUnavailable => '示例评价不可用。';

  @override
  String get uiMandalaByPassMedanSampleLocation => 'Mandala by Pass，棉兰 · 示例位置';

  @override
  String uiValueSampleFoodItemsFound(String arg0) {
    return '找到 $arg0 个示例食品';
  }

  @override
  String get uiFilter => '筛选';

  @override
  String get uiDistanceUnavailable => '距离信息暂不可用';

  @override
  String uiPickUpAtValueDemo(String arg0) {
    return '$arg0 取货（演示）';
  }

  @override
  String get uiCanTFindYourFood => '还没找到想要的美食？';

  @override
  String get uiTryAnotherKeywordFromTheAvailableSampleFoods => '试试其他关键词搜索示例食品。';

  @override
  String get uiEditSearch => '修改搜索';

  @override
  String get uiResetFilters => '重置筛选';

  @override
  String get uiYouMayAlsoLike => '猜你喜欢';

  @override
  String get uiSearchFilters => '搜索筛选';

  @override
  String get uiReset => '重置';

  @override
  String get uiCategory => '类别';

  @override
  String get uiPriceRangeRp => '价格区间（印尼盾）';

  @override
  String get uiDistance => '距离';

  @override
  String get uiDistanceFilteringIsUnavailableInTheDemoData => '示例数据暂不支持距离筛选。';

  @override
  String get uiSortBy => '排序方式';

  @override
  String get uiOpenStoresOnly => '仅显示营业中的商家';

  @override
  String get uiStoreOpeningStatusIsUnavailableInTheDemoData => '示例数据暂无营业状态。';

  @override
  String get uiShowResults => '查看结果';

  @override
  String get uiExampleSorting => '示例排序';

  @override
  String get uiLowestPrice => '价格从低到高';

  @override
  String get uiFLASHSALE => '限时抢购';

  @override
  String get uiYourFavoriteCroissantsUpTo60Off => '你喜爱的可颂，\n最高立减 60%';

  @override
  String get uiOrderNow => '立即下单！';

  @override
  String get uiOfflineDemoAllOffersLocationsRatingsAndStockAreSampleData =>
      '离线演示 · 所有优惠、位置、评分和库存均为示例数据。';

  @override
  String get uiSortedByNearestPickupDistance => '按最近取货距离排序';

  @override
  String get uiViewAll => '查看全部';

  @override
  String get uiNoFoodsMatchYourSearch => '没有符合搜索条件的食品。';

  @override
  String get uiWantToBrowseByStore => '想按商家浏览吗？';

  @override
  String get uiExploreNearbyMerchants => '探索附近的商家';

  @override
  String get uiChooseLocation => '选择位置';

  @override
  String get uiUseCurrentLocation => '使用当前位置';

  @override
  String get uiLocationAccessIsUnavailable => '位置权限暂不可用';

  @override
  String get uiSelectedLocation => '所选位置';

  @override
  String get uiRecentSearches => '最近搜索';

  @override
  String get uiSampleAreaNotFound => '未找到示例区域。';

  @override
  String get uiThisAreaIsForDisplayOnlyDistanceBasedResultsAreNotAvailable =>
      '此区域仅供展示；目前无法根据距离筛选结果。';

  @override
  String get uiUseThisLocation => '使用此位置';

  @override
  String get uiIllustrativeMapNotALiveLocation => '示意地图，非实时位置';

  @override
  String uiDemoPickupValueValue(String arg0, String arg1) {
    return '示例取货：$arg0 · $arg1';
  }

  @override
  String get discoveryOrder => '立即下单';

  @override
  String discoverySlide(String current, String count) {
    return '第$current项优惠，共$count项。查看下一项';
  }

  @override
  String get discoveryDetail => '食品详情';

  @override
  String get discoveryUseBy => '食用期限';

  @override
  String get discoveryBuns => '1盒 · 5个 · 示例商品';

  @override
  String discoverySavings(String amount) {
    return '每件节省$amount';
  }

  @override
  String discoveryBoxSavings(String amount) {
    return '每盒节省$amount';
  }

  @override
  String discoveryPickup(String time) {
    return '请在$time前自取';
  }

  @override
  String get discoveryUnknown => '配料和过敏原信息未知';

  @override
  String get discoveryQuantity => '数量';

  @override
  String get discoveryExtras => '可选配料';

  @override
  String get discoveryTotal => '总计';

  @override
  String get discoveryCart => '加入购物车';

  @override
  String get discoveryLocal => '仅供演示。修改数量不会预留库存或创建订单。';

  @override
  String get uiSampleProduct => '示例商品';

  @override
  String get uiChooseAddOns => '选择加料';

  @override
  String get uiMakeItEvenTastierDemo => '让美味加倍！（演示）';

  @override
  String get uiCustomerReviews => '顾客评价';

  @override
  String get uiDemoCustomer => '演示顾客';

  @override
  String get uiSampleReview => '示例评价';

  @override
  String
  get uiThisIsASampleCustomerReviewThereAreNoRealReviewsForThisDemoProduct =>
      '这是顾客评价示例。该演示商品暂无真实评价。';

  @override
  String get uiAddToCartDemo => '加入购物车（演示）';

  @override
  String
  get uiOfflineDemoFavoritesLastOnlyWhileThisPageIsOpenProductsLocationsAd =>
      '离线演示 · 收藏仅在此页面打开期间有效。商品、位置、加料和评价均为示例。选择 1–10 件商品不会改变库存或创建订单。';

  @override
  String get uiTermsConditions => '条款与条件';

  @override
  String get uiInformationAboutUsingThePanganKitaDemo => 'PanganKita 演示版使用说明';

  @override
  String get uiPrivacyPolicy => '隐私政策';

  @override
  String get uiPrivacyPolicyUnavailable => '隐私政策暂不可用';

  @override
  String get uiTheOfficialDocumentIsNotYetAvailableInThisDemo =>
      '此演示应用尚未提供正式文件。';

  @override
  String get uiBackToSettings => '返回设置';

  @override
  String get uiEditProfile => '编辑个人资料';

  @override
  String get uiChangePhoto => '更换照片';

  @override
  String get uiSecurity => '安全';

  @override
  String get uiChangePassword => '修改密码';

  @override
  String get uiSaveChanges => '保存更改';

  @override
  String get uiFullName => '全名';

  @override
  String get uiEmail => '电子邮箱';

  @override
  String get uiPhoneNumber => '电话号码';

  @override
  String get uiAPhoneNumberHelpsMerchantsContactYou => '电话号码便于商家与你联系。';

  @override
  String get uiMyProfile => '我的资料';

  @override
  String get uiThankYouForHelpingSaveFood => '感谢你一起减少食物浪费。';

  @override
  String get uiMyFavorites => '我的收藏';

  @override
  String get uiSaveWhatYouLoveAndFindItAnytime => '收藏喜欢的商品，随时轻松找到。';

  @override
  String get uiDemoFavoritesPricesAndAvailabilityAreNotConnected =>
      '示例收藏。价格和库存尚未接入实时数据。';

  @override
  String get uiSampleFavoriteStore => '示例收藏商家';

  @override
  String get uiDemoViewNoCompletedOrdersYet => '演示页面 · 暂无已完成订单。';

  @override
  String get uiNoMatchingSampleOrders => '没有符合条件的示例订单。';

  @override
  String get uiSamplePaymentTotal => '示例付款总额';

  @override
  String get uiDemo => '演示';

  @override
  String get uiPickupTimeUnavailable => '取货时间：暂不可用';

  @override
  String get uiViewDetails => '查看详情';

  @override
  String get uiWriteReview => '撰写评价';

  @override
  String get uiOrders => '订单';

  @override
  String get uiYourFavoriteFoodReadyToEnjoy => '你喜爱的美食，即将享用。';

  @override
  String get uiSampleActiveOrders => '示例进行中订单';

  @override
  String get uiDemoViewThereAreNoRealOrders => '演示页面 · 暂无真实订单。';

  @override
  String get uiPickupCode => '取货码';

  @override
  String get uiUnavailable => '暂不可用';

  @override
  String get uiMessageStore => '联系商家';

  @override
  String get uiOrderDetails => '订单详情';

  @override
  String get uiOrderHelp => '订单帮助';

  @override
  String get uiHowCanWeHelp => '有什么可以帮你？';

  @override
  String get uiContactCustomerSupport => '联系客服';

  @override
  String get uiOrderIDUnavailable => '订单编号暂不可用';

  @override
  String get uiPickup => '取货';

  @override
  String get uiOrderPickedUp => '订单已取货！';

  @override
  String get uiSampleCompletedPickupViewNoRealPickupHasBeenConfirmed =>
      '示例取货完成页面。\n尚未确认任何真实取货。';

  @override
  String get uiThankYouForChoosingSurplusFood => '感谢你选择剩余食品。';

  @override
  String get uiBackToHome => '返回首页';

  @override
  String get uiDemoViewNoCanceledOrdersYet => '演示页面 · 暂无已取消订单。';

  @override
  String get uiCanceledOrdersWillAppearHere => '已取消的订单会显示在这里。';

  @override
  String get uiNoPaymentYet => '暂无付款';

  @override
  String get uiCancellationReasonUnavailable => '取消原因：暂不可用';

  @override
  String get uiBrowseOtherFood => '浏览其他美食';

  @override
  String get uiNoOrderOrCodeHasBeenCreated => '尚未创建订单或取货码。';

  @override
  String get uiPickupInformation => '取货信息';

  @override
  String get uiPaymentDetails => '付款详情';

  @override
  String get uiSampleOrderDetails => '示例订单详情';

  @override
  String get uiOrderStatusUnavailable => '订单状态暂不可用。';

  @override
  String get uiHowWasYourFood => '餐食怎么样？';

  @override
  String get uiTellUsAboutYourExperience => '分享你的体验';

  @override
  String get uiDisplayMyName => '显示我的名字';

  @override
  String get uiThisOptionIsADemoAndIsNotSaved => '此选项仅供演示，不会保存。';

  @override
  String get uiSubmitReview => '提交评价';

  @override
  String get uiAddPhotoOptional => '添加照片（可选）';

  @override
  String get uiAddPhoto => '添加照片';

  @override
  String get uiPanganKitaHelp => 'PanganKita 帮助中心';

  @override
  String get uiCustomerSupportDemo => '客户支持 · 演示';

  @override
  String get uiReadyForPickupDemo => '可取货 · 演示';

  @override
  String get uiSampleConversation => '示例对话';

  @override
  String get uiChat => '聊天';

  @override
  String get uiStayConnectedWithYourFavoriteStores => '与你喜爱的商家保持联系。';

  @override
  String get uiDemoViewNoRealConversationsYet => '演示页面 · 暂无真实对话。';

  @override
  String get uiNoMatchingExamples => '没有符合条件的示例。';

  @override
  String get uiUnread => '未读';

  @override
  String get uiAll => '全部';

  @override
  String get uiNoSampleMessagesForThisStore => '此商家暂无示例消息。';

  @override
  String get uiSampleConversationMessagesAreNotSentOrSaved => '示例对话。消息不会发送或保存。';

  @override
  String get uiStoresNearYou => '附近商家';

  @override
  String get uiIllustrativeMapSampleStoreLocations => '示意地图 · 商家位置均为示例';

  @override
  String get uiViewList => '查看列表';

  @override
  String get uiDirections => '路线指引';

  @override
  String get uiViewStore => '查看商家';

  @override
  String get uiDemoViewNoLiveLocationOrStoreDataIsUsed =>
      '演示页面 · 尚未使用真实位置或商家数据。';

  @override
  String get uiNoMatchingSampleStores => '没有符合条件的示例商家。';

  @override
  String get uiFeaturedStores => '精选商家';

  @override
  String get ui4SampleStoresToPreview => '4 家示例商家供预览';

  @override
  String get uiViewMap => '查看地图';

  @override
  String get uiMyLocationDemo => '我的位置（演示）';

  @override
  String get uiIllustrativeRoute => '示意路线';

  @override
  String uiValueDistanceAndTimeUnavailable(String arg0) {
    return '$arg0 · 距离和时间暂不可用';
  }

  @override
  String uiDemoPickupDeadlineValue(String arg0) {
    return '示例取货截止时间：$arg0';
  }

  @override
  String get uiOpenInMaps => '在地图应用中打开';

  @override
  String get uiSampleStoreNameCopied => '已复制示例商家名称。';

  @override
  String get uiStoreDetails => '商家详情';

  @override
  String get uiViewMap2 => '查看地图 ›';

  @override
  String get uiPackOf5 => '每包 5 件';

  @override
  String get uiGarlicButterAndCheeseToastDemo => '蒜香黄油芝士吐司 · 演示';

  @override
  String get uiStoreReviews => '商家评价';

  @override
  String get uiSampleRatingsNotVerified => '示例评分，未经验证。';

  @override
  String get uiNoStoreReviewsInTheOfflineDemo => '离线演示暂无商家评价。';

  @override
  String get uiAboutStore => '关于商家';

  @override
  String uiCategoryValue(String arg0) {
    return '类别：$arg0';
  }

  @override
  String uiDemoPickupLocationValue(String arg0) {
    return '示例取货地点：$arg0';
  }

  @override
  String get uiThisStoreInformationComesFromOfflineDemoData => '此商家信息来自离线演示数据。';

  @override
  String uiValueItemsValue(String arg0, String arg1) {
    return '$arg0 件 · $arg1';
  }

  @override
  String get uiViewCart => '查看购物车';

  @override
  String get uiPayment => '付款';

  @override
  String get uiPaymentUnavailable => '付款暂不可用';

  @override
  String get uiThisIsADemoScreenNoQRCodeBillTransactionOrOrderIsCreated =>
      '此页面仅供演示，不会创建二维码、账单、交易或订单。';

  @override
  String get uiClose => '关闭';

  @override
  String get uiCartIsEmptyNoPaymentStatusAvailable => '购物车为空，暂无付款状态。';

  @override
  String get uiThereIsNoBillToPay => '暂无待付款账单。';

  @override
  String get uiPaymentDeadline => '付款截止时间';

  @override
  String get uiTotalPayment => '付款总额';

  @override
  String get uiPaymentMethod => '付款方式';

  @override
  String get uiSaveQR => '保存二维码';

  @override
  String get uiPreviewStatus => '预览状态';

  @override
  String get uiOrderID => '订单编号';

  @override
  String get uiQRUnavailable => '二维码暂不可用';

  @override
  String get uiViewExampleSuccessfulPayment => '查看付款成功示例';

  @override
  String get uiBackToCheckout => '返回结账';

  @override
  String get uiViewExampleUnsuccessfulPayment => '查看付款失败示例';

  @override
  String get uiCheckout => '结账';

  @override
  String
  get uiOfflineDemoStoresSchedulesProfilesPricesAndQRISAreExamplesNoPaymen =>
      '离线演示。商家、时间表、个人资料、价格及 QRIS 均为示例，不会创建付款或订单。';

  @override
  String get uiYourCartIsEmptyAddProductsBeforeCheckout => '购物车为空，请先添加商品再结账。';

  @override
  String get uiPickUpYourOrderAtTheStore => '请到店取货';

  @override
  String get uiNoDeliveryFeeSaveMore => '无需配送费，更省钱！';

  @override
  String uiPickupUntilValue(String arg0) {
    return '取货截止至 $arg0';
  }

  @override
  String get uiLocationDetails => '位置详情';

  @override
  String get uiOrderRecipient => '取货人';

  @override
  String get uiChange => '更改';

  @override
  String get uiPaymentSummary => '付款摘要';

  @override
  String get uiPickupTermsDemo => '取货条款（演示）';

  @override
  String
  get uiThisPageIsASimulationStoresLocationsAndSchedulesAreExamplesNoPayme =>
      '此页面仅供模拟。商家、位置和时间表均为示例，不会创建付款、订单或预订。正式服务条款暂未提供。';

  @override
  String get uiIAgreeToThe => '我同意';

  @override
  String get uiPickupTerms => '取货条款。';

  @override
  String get uiPayNow => '立即付款';

  @override
  String get payDemo => '模拟';

  @override
  String get payNoBill => '无需付款';

  @override
  String get paySample => '选择示例结果以查看下一步。购物车不会发生变化。';

  @override
  String get paySampleMethod => 'QRIS · 仅为示例';

  @override
  String get payOutcomes => '付款结果示例';

  @override
  String get paySuccess => '成功';

  @override
  String get payFailed => '未成功';

  @override
  String get payReceipt => '显示虚构收据';

  @override
  String get payHideReceipt => '隐藏虚构收据';

  @override
  String get payReceiptDemo => '模拟 · 虚构数据\n未发生交易或创建订单。';

  @override
  String get payReceiptStatus => '成功 · 模拟';

  @override
  String get payReceiptTime => '2026年12月14日 · 19:15 印尼西部时间';

  @override
  String reportLocal(String id) {
    return '$id · 本地检查';
  }

  @override
  String get reportDetailsTitle => '问题详情';

  @override
  String get reportPhotoTitle => '示例照片 · 可选';

  @override
  String get reportHint => '至少 10 个字符';

  @override
  String get reportLocalHint => '内容仅在此页显示。不会发送报告。';

  @override
  String get reportValidate => '检查内容';

  @override
  String get uiCart => '购物车';

  @override
  String get uiClearAll => '清空';

  @override
  String
  get uiOfflineDemoPricesAddOnsLocationsAndSchedulesAreExamplesTheCartClea =>
      '离线演示。价格、加料、位置和时间表均为示例。关闭应用后购物车会清空，不会预留库存或创建付款。';

  @override
  String get uiYourCartIsEmpty => '购物车还是空的';

  @override
  String get uiSelectFoodFromHomeToSeeItHere => '从首页选择食品，即可在这里查看。';

  @override
  String get uiContinueShopping => '继续购物';

  @override
  String get uiSampleStoreLocation => '示例商家位置';

  @override
  String get uiAddMoreFood => '添加其他美食';

  @override
  String get uiPickupAtStore => '到店自取';

  @override
  String uiPickupDeadlineValue(String arg0) {
    return '取货截止时间：$arg0';
  }

  @override
  String get uiNotesForStore => '给商家的备注';

  @override
  String get uiOrderSummary => '订单摘要';

  @override
  String
  get uiMakeSureYouCanArriveOnTimeTheActualScheduleIsUnavailableInTheDemo =>
      '请确保按时到店。演示版暂不提供实际时间表。';

  @override
  String get uiContinueToCheckout => '继续结账';

  @override
  String get uiCartIsEmptyNoDemoPaymentAvailable => '购物车为空，暂无付款示例。';

  @override
  String get uiExampleUnsuccessfulPayment => '付款失败示例';

  @override
  String get uiNoPaymentHasBeenProcessedOrConfirmedThisIsJustASampleScreen =>
      '尚未处理或确认任何付款，此页面仅供展示。';

  @override
  String get uiStatus => '状态';

  @override
  String get uiWhatYouCanDo => '你可以这样做';

  @override
  String get uiTryPayingAgain => '重试付款';

  @override
  String get uiChangePaymentMethod => '更换付款方式';

  @override
  String get uiNeedHelp => '需要帮助吗？';

  @override
  String get uiOrderDetails2 => '订单明细';

  @override
  String get uiSampleOrderDetails2 => '示例订单明细';

  @override
  String get uiExampleSuccessfulPayment => '付款成功示例';

  @override
  String
  get uiPreviewOfThePostPaymentScreenNoTransactionOrOrderHasBeenCreated =>
      '付款后页面预览。\n尚未创建交易或订单。';

  @override
  String get uiSampleMerchant => '示例商家';

  @override
  String get uiThisScheduleIsNotAnOrderConfirmation => '此时间安排不代表订单确认。';

  @override
  String get uiViewSampleOrders => '查看示例订单';

  @override
  String get uiChoosePaymentMethod => '选择付款方式';

  @override
  String get uiOnlyQRISIsShownAsAnExampleNoPaymentOrQRCodeIsGenerated =>
      '目前仅展示 QRIS 示例，不会创建付款或二维码。';

  @override
  String get uiSamplePaymentMethod => '示例付款方式';

  @override
  String get uiUseQRISDemo => '使用 QRIS（演示）';

  @override
  String get uiPasswordUpdated => '密码已更新！';

  @override
  String get uiPleaseSignInAgainUsingYourNewPassword => '请使用新密码\n重新登录。';

  @override
  String get uiBackToLogin => '返回登录';

  @override
  String get uiLocalSimulationNoPasswordsOrAccountsAreSaved =>
      '本地模拟。不会保存密码或账号。';

  @override
  String get uiQualityFoodFriendlierPrices => '优质美食，\n价格更实惠。';

  @override
  String
  get uiDiscoverQualitySurplusFoodFromTrustedNearbyBusinessesBeforePickupT =>
      '在取货截止前，发现附近可靠商家的优质剩余食品。';

  @override
  String get uiSignUp => '注册';

  @override
  String get uiAlreadyHaveAnAccount => '已有账号？';

  @override
  String get uiLogIn => '登录';

  @override
  String get uiRememberedYourPassword => '想起密码了吗？';

  @override
  String get uiDemoModeNoEmailOrCodeIsSent => '演示模式：不会发送邮件或验证码。';

  @override
  String get uiSendOTPCode => '发送验证码';

  @override
  String get uiForgotPassword => '忘记密码？';

  @override
  String get uiDonTWorryWeLlHelpRecoverYourAccount => '别担心，我们会帮你找回账号。';

  @override
  String get uiVerify => '验证';

  @override
  String get uiDemoModeUseCode5102NoEmailOrSMSIsSent =>
      '演示模式：使用验证码 5102。\n不会发送邮件或短信。';

  @override
  String get uiDidnTReceiveTheCode => '没有收到验证码？';

  @override
  String get uiResend => '重新发送';

  @override
  String get uiVerifyOTPCode => '验证一次性验证码';

  @override
  String get uiSignUpAndEnjoyDeliciousFoodAtLowerPrices => '注册即可享受\n价格更实惠的美食。';

  @override
  String get uiDemoViewNoRealNotificationsYet => '演示页面 · 暂无真实通知。';

  @override
  String get uiNotifications => '通知';

  @override
  String get uiMarkAsRead => '标记为已读';

  @override
  String get uiYourLatestUpdates => '你的最新动态。';

  @override
  String get uiThisFeatureIsUnavailableInTheOfflineDemo => '此功能在离线演示中暂不可用。';

  @override
  String get uiOpenDemoProfile => '打开演示资料';

  @override
  String get uiChooseLocation2 => '选择位置';

  @override
  String get uiBack => '返回';

  @override
  String get uiSearchForFood => '搜索美食…';

  @override
  String get uiClearSearch => '清除搜索';

  @override
  String get uiSearchFilters2 => '搜索筛选';

  @override
  String get uiMinimum => '最低';

  @override
  String get uiMaximum => '最高';

  @override
  String get uiSampleBadgeMerchantNotVerified => '示例徽章；商家尚未验证';

  @override
  String get uiQRISPromotion => 'QRIS 优惠';

  @override
  String get uiFlashSale => '限时抢购';

  @override
  String uiDemoPickupValueValue2(String arg0, String arg1) {
    return '示例取货 $arg0，$arg1';
  }

  @override
  String get uiNearYourLocation => '你附近';

  @override
  String get uiFindDeliciousFoodNearYou => '发现附近的美食…';

  @override
  String get uiFilterFood => '筛选美食';

  @override
  String get uiSearchSampleAreas => '搜索示例区域';

  @override
  String get uiCopyProductInformation => '复制商品信息';

  @override
  String uiSampleProductPhotoFromValue(String arg0) {
    return '来自 $arg0 的示例商品照片';
  }

  @override
  String get uiDecreaseDemoQuantity => '减少示例数量';

  @override
  String uiDemoQuantityValue(String arg0) {
    return '示例数量 $arg0';
  }

  @override
  String get uiIncreaseDemoQuantity => '增加示例数量';

  @override
  String get uiAccount => '账号';

  @override
  String get uiProductsAndOrders => '商品与订单';

  @override
  String get uiPaymentAndPickup => '付款与取货';

  @override
  String get uiBackToMyProfile => '返回我的资料';

  @override
  String get uiChangingPhotosIsUnavailable => '暂不支持更换照片';

  @override
  String get uiSampleEmail => '示例电子邮箱';

  @override
  String get uiAddPhoneNumber => '添加电话号码';

  @override
  String get uiOpenSettings => '打开设置';

  @override
  String get uiFood => '美食';

  @override
  String get uiStores => '商家';

  @override
  String get uiNoSampleFavoriteStores => '暂无收藏的示例商家。';

  @override
  String get uiNoSampleFavoriteFoods => '暂无收藏的示例美食。';

  @override
  String uiRemoveValueFromDemoFavorites(String arg0) {
    return '从示例收藏中移除 $arg0';
  }

  @override
  String get uiSearchOrders => '搜索订单';

  @override
  String get uiSearchSampleProductOrStoreName => '搜索示例商品或商家名称';

  @override
  String get uiCloseOrderHelp => '关闭订单帮助';

  @override
  String get uiHowDoIPickUpMyOrder => '如何取货？';

  @override
  String get uiOrderNotReady => '订单尚未准备好';

  @override
  String get uiStoreClosedOrHardToFind => '商家已关闭或难以找到';

  @override
  String get uiIncorrectOrder => '订单内容有误';

  @override
  String get uiPaymentIssue => '付款问题';

  @override
  String get uiPickupTime => '取货时间';

  @override
  String get uiDemoTotal => '示例总额';

  @override
  String get uiOpenOrderHelp => '打开订单帮助';

  @override
  String get uiStoreLocation => '商家位置';

  @override
  String get uiDemoPickupDeadline => '示例取货截止时间';

  @override
  String get uiDemoSubtotal => '示例小计';

  @override
  String get uiHowWasTheFoodAndPickupExperience => '餐食口味和取货体验如何？';

  @override
  String uiGiveValueStars(String arg0) {
    return '评 $arg0 星';
  }

  @override
  String get uiTastyFood => '味道不错';

  @override
  String get uiGoodPortion => '分量合适';

  @override
  String get uiNeatPackaging => '包装整洁';

  @override
  String get uiFriendlyStore => '商家友好';

  @override
  String get uiHelpOptionsUnavailable => '帮助选项暂不可用';

  @override
  String get uiHelloHowCanWeHelpWithYourSampleOrder => '你好！需要我们协助处理示例订单吗？';

  @override
  String get uiIMAtTheStoreButMyOrderIsnTReady => '我已经到店，但订单尚未准备好。';

  @override
  String get uiOfCourseCouldYouDescribeWhatSHappeningAtTheStore =>
      '好的，请描述一下店内的情况。';

  @override
  String get uiAttachmentsUnavailable => '附件暂不可用';

  @override
  String get uiWriteAMessage => '输入消息…';

  @override
  String get uiEmojiUnavailable => '表情符号暂不可用';

  @override
  String get uiSendSampleMessage => '发送示例消息';

  @override
  String get uiYourOrderIsReadyForPickup => '你的订单可以取货了！';

  @override
  String get uiWeRePreparingYourOrderNow => '我们正在准备你的订单。';

  @override
  String get uiThankYouForShoppingWithUs => '感谢惠顾！';

  @override
  String get uiOkayThankYou => '好的，谢谢！';

  @override
  String get uiSearchStoresOrMessages => '搜索商家或消息…';

  @override
  String get uiWriteASampleMessage => '输入示例消息…';

  @override
  String get uiAddSampleMessage => '添加示例消息';

  @override
  String get uiBackToStoreList => '返回商家列表';

  @override
  String get uiMapFiltersUnavailable => '地图筛选暂不可用';

  @override
  String get uiDeviceLocationUnavailable => '设备位置暂不可用';

  @override
  String get uiSearchStoreNameOrCategory => '搜索商家名称或类别…';

  @override
  String get uiStoreFiltersUnavailable => '商家筛选暂不可用';

  @override
  String uiValueSampleReviews(String arg0) {
    return '$arg0 条示例评价';
  }

  @override
  String get uiDistanceUnavailable2 => '距离暂不可用';

  @override
  String get uiSampleProducts => '示例商品';

  @override
  String get uiWalking => '步行';

  @override
  String get uiMotorcycle => '摩托车';

  @override
  String get uiCar => '汽车';

  @override
  String get uiBackToStoreMap => '返回商家地图';

  @override
  String get uiCopyStoreName => '复制商家名称';

  @override
  String get uiAddSampleProductToCart => '将示例商品加入购物车';

  @override
  String get uiAboutThePaymentPreview => '关于付款预览';

  @override
  String get uiQRISLogoSamplePaymentMethod => 'QRIS 标志，示例付款方式';

  @override
  String uiSubtotalValueItems(String arg0) {
    return '小计（$arg0 件）';
  }

  @override
  String get uiServiceFee => '服务费';

  @override
  String get uiIAgreeToTheDemoPickupTerms => '我同意演示取货条款';

  @override
  String get uiExampleSeparatePackagingLessSweetEtc => '例如：分开包装、少糖等。';

  @override
  String get uiServiceFeeDemo => '服务费（演示）';

  @override
  String get uiCheckInternetConnection => '检查网络连接';

  @override
  String get uiMakeSureYourConnectionIsStableBeforeRetrying => '重试前请确保网络连接稳定。';

  @override
  String get uiCheckTransactionHistory => '查看交易记录';

  @override
  String get uiCheckYourPaymentAppBeforeTryingAgain => '再次尝试前请查看付款应用。';

  @override
  String uiDecreaseValue(String arg0) {
    return '减少 $arg0';
  }

  @override
  String uiQuantityOfValueValue(String arg0, String arg1) {
    return '$arg0 数量：$arg1';
  }

  @override
  String uiIncreaseValue(String arg0) {
    return '增加 $arg0';
  }

  @override
  String uiRemoveValue(String arg0) {
    return '移除 $arg0';
  }

  @override
  String get uiPaymentStatus => '付款状态';

  @override
  String get uiPaymentTime => '付款时间';

  @override
  String get uiOrderID2 => '订单编号';

  @override
  String get uiQRISLogo => 'QRIS 标志';

  @override
  String get uiContinueToWelcome => '继续进入欢迎页面';

  @override
  String get uiPanganKitaLogo => 'PanganKita 标志';

  @override
  String uiDigitValue(String arg0) {
    return '第 $arg0 位';
  }

  @override
  String uiContinueWithValue(String arg0) {
    return '使用 $arg0 继续';
  }

  @override
  String get uiOrderReadyForPickup => '订单可以取货了！';

  @override
  String get uiSotoKesawanIsPreparingYourFavoriteFood =>
      'Soto Kesawan 正在准备你喜爱的餐食。';

  @override
  String get uiYourFavoritesAreOnSale => '你的收藏正在打折！';

  @override
  String get uiSaveUpTo60OnSelectedBreadAndSnacksToday => '今日精选面包和小吃最高立减 60%。';

  @override
  String get uiOrderCompleted => '订单已完成';

  @override
  String get uiSomethingTastyNearYou => '附近有美味';

  @override
  String get uiFindYourFavoriteFoodAtBetterPrices => '以更优惠的价格找到心仪美食。';

  @override
  String get uiRiceDishes => '米饭类';

  @override
  String get uiBreadPastries => '面包与糕点';

  @override
  String get uiCakesDesserts => '蛋糕与甜点';

  @override
  String uiSaveValue(String arg0) {
    return '节省 $arg0%';
  }

  @override
  String get uiSampleStock => '示例库存';

  @override
  String uiValueBoxesLeft(String arg0) {
    return '剩余 $arg0 盒';
  }

  @override
  String uiValuePortionsLeft(String arg0) {
    return '剩余 $arg0 份';
  }

  @override
  String uiValueBoxesLeft2(String arg0) {
    return '剩余 $arg0 盒';
  }

  @override
  String uiValuePiecesLeft(String arg0) {
    return '剩余 $arg0 份';
  }

  @override
  String uiValueMinutesLeft(String arg0) {
    return '剩余 $arg0 分钟';
  }

  @override
  String get uiActive => '进行中';

  @override
  String get uiCompleted => '已完成';

  @override
  String get uiCanceled => '已取消';

  @override
  String get uiOpenNow => '正在营业';

  @override
  String get uiBiggestDiscount => '最大折扣';

  @override
  String get uiNearest => '最近';

  @override
  String get uiRating => '评分';

  @override
  String get uiAllStores => '所有商家';

  @override
  String get uiDiscount => '折扣';

  @override
  String get uiPromotions => '优惠';

  @override
  String get uiToday => '今天';

  @override
  String get uiYesterday => '昨天';

  @override
  String get uiGoodMorning => '早上好，';

  @override
  String get uiSave => '省下';

  @override
  String get uiVincentExampleComDemo => 'vincent@example.com · 演示';

  @override
  String get uiPackOf52 => '（5 件装）';

  @override
  String get introTitle => '选购余量食品\n更省钱';

  @override
  String get introBody => '选择附近商店尚未售出的食品，按所示时间到店自取。';

  @override
  String get authWelcome => '欢迎回来';

  @override
  String get authCreate => '创建新账户';

  @override
  String get authReset => '设置新密码';

  @override
  String get authWelcomeHint => '演示模式。请使用示例信息登录。';

  @override
  String get authCreateHint => '注册仅为模拟。请使用示例信息。';

  @override
  String get authResetHint => '请使用示例密码。更改不会保存。';

  @override
  String get authPassword => '密码';

  @override
  String get authNew => '新密码';

  @override
  String get authConfirm => '确认密码';

  @override
  String get authMismatch => '两次输入的密码不一致。';

  @override
  String get authRule => '至少 8 个字符，包含字母和数字。';

  @override
  String get authFinish => '完成模拟';

  @override
  String get authForgot => '忘记密码？';

  @override
  String get authSocial => '或使用以下方式继续';

  @override
  String get authEmailHint => '示例邮箱@example.com';

  @override
  String get settingsDevice => '账户与设备';

  @override
  String get settingsRecovery => '重置密码';

  @override
  String get settingsExamples => '示例通知';

  @override
  String get settingsReset => '重新打开此页面时，设置将重置。';

  @override
  String get termsDemo => '正式条款尚未发布。此页说明演示版的功能限制。';

  @override
  String get termsAccount => '注册和密码找回仅为模拟，不会创建账户。';

  @override
  String get termsFood => '食品、价格、库存和订单仅为示例。加入购物车不会预订商品。';

  @override
  String get termsPayment => '不会处理账单、付款或取货。';

  @override
  String get uiWelcomeBack => '欢迎回来！';

  @override
  String get uiCreateAccount => '创建账号';

  @override
  String get uiCreateNewPassword => '设置新密码';

  @override
  String get uiFindYourFavoriteFoodsAtBetterPrices => '以更优惠的价格\n发现心仪美食。';

  @override
  String get uiChooseAPasswordThatSEasyToRememberButHardToGuess =>
      '请选择容易记住\n但不易被猜到的密码。';

  @override
  String get uiPassword => '密码';

  @override
  String get uiCreatePassword => '设置密码';

  @override
  String get uiNewPassword => '新密码';

  @override
  String get uiSignIn => '登录';

  @override
  String get uiSavePassword => '保存密码';

  @override
  String get uiDonTHaveAnAccount => '还没有账号？';

  @override
  String get uiPasswordsDoNotMatch => '两次输入的密码不一致。';

  @override
  String get uiDemoModeNoAuthenticationOrServerAccount =>
      '演示模式。没有真实身份验证或服务器账号。';

  @override
  String get uiConfirmNewPassword => '确认新密码';

  @override
  String get uiConfirmPassword => '确认密码';

  @override
  String get uiThisFieldIsRequired => '此项为必填项。';

  @override
  String get uiEnterAValidEmailAddress => '请输入有效的电子邮箱地址。';

  @override
  String get uiUseAtLeast8CharactersIncludingLettersAndNumbers =>
      '至少输入 8 个字符，包含字母和数字。';

  @override
  String get uiIncorrectDemoCodeUse5102 => '示例验证码错误，请输入 5102。';

  @override
  String get uiTheDemoCodeRemains5102NoSMSOrEmailIsSent =>
      '示例验证码仍为 5102，不会发送短信或邮件。';

  @override
  String get uiShowPassword => '显示密码';

  @override
  String get uiHidePassword => '隐藏密码';

  @override
  String get uiEnterYourFullName => '请输入全名。';

  @override
  String get uiEnterAValidEmailAddress2 => '请输入有效的电子邮箱地址。';

  @override
  String get uiDemoChangesCannotBeSavedToAnAccount => '演示更改无法保存到真实账号。';

  @override
  String get uiSampleProductAddedToLocalCart => '示例商品已加入本地购物车。';

  @override
  String get uiDemoCartQuantityLimitReached => '已达到示例购物车数量上限。';

  @override
  String get uiDemoProductInformationCopied => '已复制演示商品信息。';

  @override
  String get uiDemoLimit10ItemsPerConfigurationChangeTheQuantityInYourCart =>
      '演示限制：每种配置最多 10 件。请在购物车中调整数量。';

  @override
  String get uiSearchFoodOrStores => '搜索美食或商家';

  @override
  String get uiRemoveTemporaryFavorite => '取消临时收藏';

  @override
  String get uiTemporarilyFavorite => '临时收藏';

  @override
  String get uiNoInventoryIsReservedOrPaymentCreated => '不会预留库存或创建付款。';

  @override
  String get uiOrderUpdates => '订单更新';

  @override
  String get uiThankYouForHelpingReduceFoodWasteWithSotoKesawan =>
      '感谢你与 Soto Kesawan 一起减少食物浪费。';

  @override
  String get uiMawarBakeryCakeHasPreparedYourOrderPleaseCollectItBefore2030 =>
      'Mawar Bakery & Cake 已备好你的订单，请在 20:30 前取货。';

  @override
  String get uiWelcomeToPanganKita => '欢迎来到 PanganKita';

  @override
  String uiDemoPickupDeadlineValueValue(String arg0, String arg1) {
    return '示例取货截止时间：$arg0 · $arg1';
  }

  @override
  String get uiDemoData => '演示数据';

  @override
  String get uiSettings => '设置';

  @override
  String get uiAboutPanganKita => '关于 PanganKita';

  @override
  String get uiMessagesFromStores => '商家消息';

  @override
  String get uiPromotionsOffers => '促销与优惠';

  @override
  String get uiOrderHistory => '订单记录';

  @override
  String get uiMyLocation => '我的位置';

  @override
  String get uiHelpCenter => '帮助中心';

  @override
  String get uiLogOut => '退出登录';

  @override
  String get uiTryAnotherSearchTerm => '试试其他搜索词。';

  @override
  String get merchantLoadingEntry => '模拟加载优惠';

  @override
  String get merchantOfflineEntry => '模拟离线模式';

  @override
  String get merchantOfflineStatus => '当前离线';

  @override
  String get merchantOfflineUpdated => '示例数据更新于 18:20 WIB';

  @override
  String merchantOfflineStock(int count) {
    return '截至 18:20 WIB 还有 $count 份';
  }

  @override
  String get merchantOfflineDeadline => '请于 20:00 WIB 前取餐';

  @override
  String get merchantOfflineLock => '离线模式 · 库存已锁定';

  @override
  String merchantOfflineCount(int count) {
    return '上次记录的库存为 $count 份';
  }

  @override
  String get merchantOfflineDraftTitle => '离线创建草稿';

  @override
  String get merchantOfflineDraftHint => '草稿仅保存在本次会话中，不会上传。';

  @override
  String get merchantOfflineDraft => '创建离线草稿';

  @override
  String get merchantOfflineRetry => '正在重试…';

  @override
  String get uiMerchantPreviewLink => '查看商家预览';

  @override
  String get uiManageSurplus => '管理剩余食品';

  @override
  String get uiAddFood => '添加食品';

  @override
  String get uiDemoStoreMedan => '晚间面包店 · 棉兰';

  @override
  String get uiMerchantDemoStock => '商家预览 · 示例数据与库存';

  @override
  String get uiDemoDate => '2026年12月14日，星期一';

  @override
  String get uiEightPackagesToday => '今日共有8份可用';

  @override
  String get uiThreeOrdersToPrepare => '3笔待准备订单 · 示例';

  @override
  String get uiNearestDeadline => '最近截止时间 19:00 WIB';

  @override
  String get uiView => '查看';

  @override
  String get uiEightPackagesExpire => '8份剩余食品于20:00 WIB到期';

  @override
  String get uiEditOffer => '编辑商品';

  @override
  String get uiSaveFiftyPercent => '节省50%';

  @override
  String get uiPickupTimeDemo => '18:00–20:00 WIB取货';

  @override
  String get uiBackToCustomerHome => '返回顾客首页';

  @override
  String get uiDemoStore => '示例商家';

  @override
  String get uiDemoOfferOptions => '示例商品选项';

  @override
  String get merchantSurplusNav => '优惠';

  @override
  String get merchantSurplusResultsNav => '成果';

  @override
  String get merchantSurplusActiveTab => '进行中（2）';

  @override
  String get merchantSurplusDraftTab => '草稿（1）';

  @override
  String get merchantSurplusClosedTab => '已关闭';

  @override
  String get merchantSurplusDraftEmpty => '1 份示例草稿 · 暂不可编辑';

  @override
  String get merchantSurplusClosedEmpty => '此预览中没有已关闭的优惠';

  @override
  String get merchantSurplusUnavailableNav => '此商家页面暂不可用。';

  @override
  String get merchantSurplusCroissant => '奶油夹心可颂';

  @override
  String get merchantSurplusChocolateBread => '巧克力夹心面包';

  @override
  String merchantSurplusStock(int available, int reserved) {
    return '$available 份可领取 · $reserved 份已预订';
  }

  @override
  String get uiMerchantOrdersTitle => '店铺订单';

  @override
  String get uiMerchantScanQr => '扫描二维码';

  @override
  String get uiMerchantOrdersDemo => '店铺预览 · 所有订单均为示例';

  @override
  String get uiMerchantOrdersSort => '排序：最近取货截止时间';

  @override
  String get uiMerchantReadyAction => '标记为可取货';

  @override
  String get uiMerchantSampleBuyer => '示例订单 · 示例买家';

  @override
  String get uiMerchantChatTooltip => '示例订单聊天';

  @override
  String get merchantOrdersPreparingTab => '准备中';

  @override
  String get merchantOrdersReadyTab => '待取餐';

  @override
  String get merchantOrdersCompletedTab => '已完成';

  @override
  String merchantOrdersTabCount(String label, int count) {
    return '$label，$count 笔示例订单';
  }

  @override
  String get merchantOrdersReadyEmpty => '此预览中没有待取餐的订单。';

  @override
  String get merchantOrdersCompletedEmpty => '此预览中没有已完成的订单。';

  @override
  String merchantOrdersQueueAlert(int count) {
    return '有 $count 笔订单需要准备（示例）';
  }

  @override
  String merchantOrdersEarliest(String time) {
    return '最早截止时间：$time WIB';
  }

  @override
  String merchantOrdersDeadline(String time) {
    return '取餐截止时间：$time WIB 前';
  }

  @override
  String get merchantOrdersCroissant => '奶油夹心可颂';

  @override
  String get merchantOrdersChocolateBread => '巧克力夹心面包';

  @override
  String merchantOrdersBuyer(String reference, String buyer) {
    return '$reference · 示例顾客 $buyer';
  }

  @override
  String merchantOrdersProduct(int quantity, String product) {
    return '$product × $quantity';
  }

  @override
  String merchantOrdersPayment(String amount) {
    return '$amount · 到店支付（示例）';
  }

  @override
  String get merchantOrdersColdNote => '示例备注：交付时保持冷藏';

  @override
  String get merchantOfferTitle => '添加食品';

  @override
  String get merchantOfferPreview => '商家预览 · 示例数据';

  @override
  String get merchantOfferMerchant => 'Toko Roti Sore · 棉兰';

  @override
  String get merchantOfferStep => '第 1 步，共 4 步 · 优惠详情';

  @override
  String get merchantOfferChangePhoto => '更换照片';

  @override
  String get merchantOfferPhotoHelp => '为预览选择示例照片。';

  @override
  String get merchantOfferCroissant => '奶油夹心可颂';

  @override
  String get merchantOfferChocolateBread => '巧克力夹心面包';

  @override
  String get merchantOfferSampleContents => '1 个可颂';

  @override
  String get merchantOfferFoodName => '食品名称';

  @override
  String get merchantOfferCategory => '类别';

  @override
  String get merchantOfferBakery => '面包和糕点';

  @override
  String get merchantOfferRice => '米饭类';

  @override
  String get merchantOfferSnacks => '小吃';

  @override
  String get merchantOfferOriginalPrice => '原价';

  @override
  String get merchantOfferSurplusPrice => '余量食品价';

  @override
  String merchantOfferSavings(int percent) {
    return '节省 $percent%';
  }

  @override
  String get merchantOfferPackages => '可售份数';

  @override
  String get merchantOfferPackagesHelp => '仅填写未预订的份数（示例）。';

  @override
  String get merchantOfferAddPack => '增加一份';

  @override
  String get merchantOfferRemovePack => '减少一份';

  @override
  String get merchantOfferContents => '每份内容';

  @override
  String get merchantOfferContentsHint => '例如：1 个可颂、2 个面包等。';

  @override
  String get merchantOfferSaveDraft => '保存草稿';

  @override
  String get merchantOfferSaveUnavailable => '无法从此入口保存草稿。';

  @override
  String merchantOfferSaved(String time) {
    return '草稿已在本次会话中保存 · $time';
  }

  @override
  String get merchantOfferLocalOnly => '草稿仅在本次预览会话中保留。';

  @override
  String get merchantOfferNext => '继续设置时间和储存条件';

  @override
  String get merchantOfferNextUnavailable => '暂未提供时间和储存设置。优惠未发布。';

  @override
  String get merchantOfferRequired => '必填。';

  @override
  String get merchantOfferPriceError => '请输入大于零的整数印尼盾金额。';

  @override
  String get merchantOfferDiscountError => '余量食品价必须低于原价。';

  @override
  String get uiOrderReportStatusEntry => '查看示例报告状态';

  @override
  String get uiOrderReportStatusTitle => '报告状态';

  @override
  String get uiOrderReportStatusIdentifiers =>
      '#LP-DEMO-0241 · 订单 #PK-DEMO-1042';

  @override
  String get uiOrderReportStatusDisclaimer => '离线预览 · 并非真实报告';

  @override
  String get uiOrderReportStatusPhoto => '示例附件';

  @override
  String get uiOrderReportStatusReviewed => '审核中';

  @override
  String get uiOrderReportStatusReviewedHint => '此示例展示报告已收到并正在处理的状态。';

  @override
  String get uiOrderReportStatusRequest => '示例请求';

  @override
  String get uiOrderReportStatusRefund => '退款申请 · 30,000 印尼盾';

  @override
  String get uiOrderReportStatusPending => '尚未作出决定';

  @override
  String get uiOrderReportStatusSampleAttachment => '1 个示例附件';

  @override
  String get uiOrderReportStatusMoreInfo => '还有补充信息吗？';

  @override
  String get uiOrderReportStatusNoUpload => '离线预览无法发送信息或照片。';

  @override
  String get uiOrderReportStatusAddInfo => '补充信息';

  @override
  String get uiOrderReportStatusNoSupport => '离线预览未连接实时客服。';

  @override
  String get uiOrderReportStatusContact => '联系支持';

  @override
  String get uiOrderReportStatusPhotoDisclaimer => '仅为示意图，未上传任何照片。';

  @override
  String get uiOrderReportStatusReceived => '已收到报告';

  @override
  String get uiOrderReportStatusReceivedTime => '12 月 14 日 · 19:32（印尼西部时间）';

  @override
  String get uiOrderReportStatusEvidenceReview => '正在核查证据';

  @override
  String get uiOrderReportStatusReviewTime => '12 月 14 日 · 19:40（印尼西部时间）';

  @override
  String get uiOrderReportStatusReviewNote => '在此示例中，与店铺一起核查详情。';

  @override
  String get uiOrderReportStatusDecision => '报告处理结果';

  @override
  String get uiOrderReportStatusDecisionNote => '此示例尚未作出决定。';

  @override
  String get uiOrderReportStatusViewPhoto => '查看';

  @override
  String get reportStatusPreviewOptions => '报告状态预览选项';

  @override
  String get reportStatusNeedsInfo => '需要补充信息';

  @override
  String get reportStatusClosed => '报告已结束';

  @override
  String get reportStatusClosedSample => '报告已结束 · 示例';

  @override
  String get reportStatusPhotoNeeded => '需要包装照片';

  @override
  String get reportStatusPhotoRequest => '在此示例中，店铺请求提供商品标签或包装照片。';

  @override
  String get reportStatusReplyHint => '没有照片？也可以预览不附照片的回复。';

  @override
  String get reportStatusSampleRequest => '示例请求';

  @override
  String get reportStatusReplyWithoutPhoto => '回复但不附照片';

  @override
  String get reportStatusSampleReceivedAt => '示例时间 · 19:32（印尼西部时间）';

  @override
  String get reportStatusInfoRequested => '已请求补充信息';

  @override
  String get reportStatusSampleRequestedAt => '示例时间 · 20:05（印尼西部时间）';

  @override
  String get reportStatusRefundOutcome => '已收到退款';

  @override
  String get reportStatusSampleConfirmation => '顾客确认 · 示例';

  @override
  String get reportStatusAmount => '金额';

  @override
  String get reportStatusSampleAmount => '30,000 印尼盾 · 示例';

  @override
  String get reportStatusMethod => '方式';

  @override
  String get reportStatusSampleMethod => '由店铺直接退还 · 示例';

  @override
  String get reportStatusConfirmed => '已确认';

  @override
  String get reportStatusSampleDoneAt => '示例时间 · 20:20（印尼西部时间）';

  @override
  String get reportStatusStoreApproved => '店铺已同意';

  @override
  String get reportStatusSampleApprovalAt => '示例时间 · 18:00（印尼西部时间）';

  @override
  String get reportStatusReceiptConfirmed => '已确认收款';

  @override
  String get reportStatusNoRefund => '这只是示例，没有发生任何退款。';

  @override
  String get reportStatusBackToOrder => '返回订单';

  @override
  String get reportStatusStillAnIssue => '还有问题？';

  @override
  String get uiFoodInformationTitle => '食品信息';

  @override
  String get uiFoodInformationOpen => '查看食品信息';

  @override
  String get uiFoodInformationSubtitle => '配料、储存与处理详情';

  @override
  String get uiFoodInformationPrepared => '制作时间';

  @override
  String get uiFoodInformationExamplePickup => '示例取餐时间';

  @override
  String get uiFoodInformationOffline => '离线预览 · 未连接店铺数据';

  @override
  String get uiFoodInformationAsk => '询问店铺（预览）';

  @override
  String get uiFoodInformationUseBy => '店铺提供的食用期限';

  @override
  String get uiFoodInformationNoLimit => '此预览未提供店铺标注的食用期限。';

  @override
  String get uiFoodInformationStorage => '储存与处理';

  @override
  String get uiFoodInformationAtStore => '在店内';

  @override
  String get uiFoodInformationAfterPickup => '取餐后';

  @override
  String get uiFoodInformationIngredients => '配料与过敏原';

  @override
  String get uiFoodInformationMainIngredients => '主要配料';

  @override
  String get uiFoodInformationAllergenUnknown => '过敏原和交叉接触情况未知';

  @override
  String get uiFoodInformationNoAssumption => '缺少信息并不意味着不含过敏原。';

  @override
  String get orderReportLink => '报告问题（预览）';

  @override
  String get orderReportTitle => '报告问题';

  @override
  String get orderReportSampleOrder => '示例订单';

  @override
  String orderReportSampleReference(String reference) {
    return '示例订单 · $reference';
  }

  @override
  String orderReportQuantityTitle(int quantity, String title) {
    return '$quantity 份 · $title';
  }

  @override
  String get orderReportAttachmentLimit => '最多添加一张示例图片，不会上传文件。';

  @override
  String get orderReportOffline => '离线预览。填写的内容不会发送或保存。';

  @override
  String get orderReportIssue => '问题类型';

  @override
  String get orderReportQuality => '食品质量';

  @override
  String get orderReportPickup => '取餐问题';

  @override
  String get orderReportChooseIssue => '请选择问题类型。';

  @override
  String get orderReportDetails => '描述问题';

  @override
  String orderReportMinimum(int count) {
    return '请至少填写 $count 个字符来描述问题。';
  }

  @override
  String get orderReportPhoto => '辅助照片（可选）';

  @override
  String get orderReportSamplePhoto => '示例图片';

  @override
  String get orderReportAddPhoto => '添加示例照片';

  @override
  String get orderReportRemovePhoto => '移除示例照片';

  @override
  String get orderReportResolution => '期望的解决方式';

  @override
  String get orderReportReplacement => '更换餐品';

  @override
  String get orderReportRefund => '退款';

  @override
  String get orderReportChooseResolution => '请选择期望的解决方式。';

  @override
  String get orderReportResolutionNote => '不会处理任何更换或退款请求。';

  @override
  String get orderReportCheck => '检查示例表单';

  @override
  String get orderReportChecked => '示例表单已填写完整。未发送任何报告。';

  @override
  String get orderReportDemoOptions => '报告模拟选项';

  @override
  String get orderReportDemoNormal => '常规表单';

  @override
  String get orderReportDemoSendOption => '模拟提交报告';

  @override
  String get orderReportDemoPhotoOption => '模拟照片上传失败';

  @override
  String get orderReportDemoStart => '模拟发送';

  @override
  String get orderReportDemoSending => '正在模拟提交…';

  @override
  String get orderReportDemoProgressHint => '请稍候。此模拟不会生成报告编号。';

  @override
  String get orderReportDemoSendFailed => '报告未发送 · 模拟';

  @override
  String get orderReportDemoFailureRetains => '此页面保持打开时会保留已填内容。';

  @override
  String get orderReportDemoRetryHint => '可再次模拟，不会发送数据。';

  @override
  String get orderReportDemoRetrySend => '模拟重新发送';

  @override
  String get orderReportDemoKeepDraft => '在本次会话中保留草稿';

  @override
  String get orderReportDemoDraftKept => '已填内容仅保留在此表单中，关闭页面后清除。';

  @override
  String get orderReportDemoPhotoFailed => '照片上传失败 · 模拟';

  @override
  String get orderReportDemoRetryPhoto => '重试';

  @override
  String get orderReportDemoNoPhotoHint => '未访问任何文件。无需照片即可继续模拟。';

  @override
  String get orderReportDemoSendWithoutPhoto => '模拟不附照片发送';

  @override
  String get orderReportDemoPhotoReady => '示例图片已就绪。未上传任何照片。';

  @override
  String get orderReportDemoRemovePhoto => '移除';

  @override
  String get orderReportDemoOffline => '离线模拟。已填内容只在此页面打开时保留。';

  @override
  String get foodPreviewMenu => '食品信息示例';

  @override
  String get foodPreviewMissing => '当前商品 · 暂无信息';

  @override
  String get foodPreviewLoaded => '完整示例';

  @override
  String get foodPreviewLoading => '加载示例';

  @override
  String get foodPreviewOffline => '离线示例';

  @override
  String get foodPreviewDemo => '模拟 · 非当前商品信息';

  @override
  String get foodPreviewFetching => '正在加载食品信息…';

  @override
  String get foodPreviewCached => '已离线 · 示例副本 17:40 WIB';

  @override
  String get foodPreviewSaved => '已保存信息';

  @override
  String get foodPreviewRetry => '尝试重新连接';

  @override
  String get foodPreviewStale => '暂时无法检查更新。';

  @override
  String get foodPreviewUpdated => '商家示例 · 更新于12月14日 17:40 WIB';

  @override
  String get foodPreviewLimit => '12月14日 · 21:00 WIB';

  @override
  String get foodPreviewCondition => '以遵照示例商家的要求冷藏为前提。';

  @override
  String get foodPreviewMade => '12月14日 · 14:00 WIB';

  @override
  String get foodPreviewWindow => '12月14日 · 18:00–20:00 WIB';

  @override
  String get foodPreviewChilled => '冷藏（0–4°C）';

  @override
  String get foodPreviewCarry => '用保冷袋携带，尽快放入冰箱冷藏。';

  @override
  String get foodPreviewCream => '乳脂馅需保持冷藏。';

  @override
  String get foodPreviewIngredients => '小麦粉、牛奶、鸡蛋、黄油、糖、酵母、奶油。';

  @override
  String get foodPreviewAllergens => '过敏原含小麦、牛奶和鸡蛋。';

  @override
  String get foodPreviewContact => '暂无交叉接触信息。';

  @override
  String get foodPreviewAsk => '此为独立示例，商家未连接。';

  @override
  String get foodDemoBakery => '晚间面包店';

  @override
  String get foodDemoCity => '棉兰';

  @override
  String get foodDemoAllergyHeading => '含有过敏原';

  @override
  String get foodDemoWheat => '小麦';

  @override
  String get foodDemoMilk => '牛奶';

  @override
  String get foodDemoEggs => '鸡蛋';

  @override
  String get foodDemoIngredientsHeading => '配料';

  @override
  String get foodDemoAllergensHeading => '过敏原';

  @override
  String get foodDemoLoadingHint => '加载完成后将显示详细信息。';

  @override
  String get foodDemoHandling => '特殊处理';

  @override
  String get merchantTimingTitle => '时间与储存';

  @override
  String get merchantTimingStep => '第 2 步（共 4 步）· 时间与储存';

  @override
  String get merchantTimingNotice => '商家预览，不构成食品安全指引。保存草稿会在本次预览中同时保留优惠详情和时间。';

  @override
  String get merchantTimingPrepared => '制作或烹饪时间';

  @override
  String get merchantTimingPreparedDate => '制作日期';

  @override
  String get merchantTimingPreparedTime => '制作时间';

  @override
  String get merchantTimingLimit => '商家的食用时限（示例）';

  @override
  String get merchantTimingLimitDate => '示例截止日期';

  @override
  String get merchantTimingLimitTime => '示例截止时间';

  @override
  String get merchantTimingCondition => '示例时限对应所选的储存条件。';

  @override
  String get merchantTimingPickup => '取餐时段示例 · WIB';

  @override
  String get merchantTimingSameDay => '示例取餐日期与制作日期相同。';

  @override
  String get merchantTimingPickupStart => '开始';

  @override
  String get merchantTimingPickupEnd => '结束';

  @override
  String get merchantTimingStorage => '制作后的储存方式';

  @override
  String get merchantTimingStorageSelect => '选择示例储存条件';

  @override
  String get merchantTimingChilled => '冷藏（示例）';

  @override
  String get merchantTimingFrozen => '冷冻（示例）';

  @override
  String get merchantTimingRoom => '室温（示例）';

  @override
  String get merchantTimingUnknown => '尚不清楚';

  @override
  String get merchantTimingStoreNote => '商家备注（可选）';

  @override
  String get merchantTimingAfterPickup => '添加自定义提示（可选）';

  @override
  String get merchantTimingCustomerNote => '给顾客的示例备注（可选）';

  @override
  String get merchantTimingSaved => '优惠详情和时间已保存到本次预览的草稿。';

  @override
  String get merchantTimingNext => '继续填写食材与过敏原';

  @override
  String get merchantTimingNextUnavailable => '食材与过敏原步骤尚未开放，未发布任何优惠。';

  @override
  String get merchantTimingIncomplete => '请填写示例日期、时间和储存选项。';

  @override
  String get merchantTimingLimitError => '示例截止时间必须晚于制作时间。';

  @override
  String get merchantTimingPickupError => '取餐结束时间必须晚于开始时间。';

  @override
  String get merchantTimingBoundsError => '示例自取不得早于制作时间，并且必须在商家填写的示例截止时间之前结束。';

  @override
  String get merchantTimingEndAfterLimit => '自取必须在商家填写的示例截止时间之前结束。';

  @override
  String merchantTimingUseSuggestedEnd(String time) {
    return '使用 $time WIB（建议）';
  }

  @override
  String get merchantTimingExampleInstructions => '提示文案示例，不构成食品安全指引';

  @override
  String get merchantTimingExampleRefrigerate => '请尽快冷藏';

  @override
  String get merchantTimingExampleConsume => '请尽快食用';

  @override
  String get merchantFailureMenu => '商家预览选项';

  @override
  String get merchantFailureEntry => '模拟加载失败';

  @override
  String get merchantFailureBack => '返回示例优惠列表';

  @override
  String get merchantFailureTitle => '优惠加载失败';

  @override
  String get merchantFailureDescription => '这是加载失败的模拟画面。点击重试可返回示例列表，不会连接服务器。';

  @override
  String get merchantFailureRetry => '重试';

  @override
  String get merchantFailureOpenDraft => '打开已保存的草稿';

  @override
  String get merchantFailureNoDraft => '本次预览会话中没有已保存的草稿。';

  @override
  String get merchantFailureSupport => '联系我们（演示）';

  @override
  String get merchantFailureNoSupport => '此模拟画面未连接商家客服。';

  @override
  String get merchantFailureTabActive => '进行中';

  @override
  String get merchantFailureTabDraft => '草稿';

  @override
  String get merchantFailureTabClosed => '已关闭';

  @override
  String get merchantFailureRetrying => '正在重试示例列表，不会连接服务器。';

  @override
  String get merchantFailureSavedDraft => '打开已保存的草稿（1）';

  @override
  String get merchantEmptyMenu => '商家预览选项';

  @override
  String get merchantEmptyEntry => '模拟余量空状态';

  @override
  String get merchantEmptyBack => '返回示例优惠列表';

  @override
  String get merchantEmptyTitle => '暂无进行中的优惠';

  @override
  String get merchantEmptyNotice => '这是进行中标签页为空的示例。常规优惠列表没有变化。';

  @override
  String get merchantEmptyChecklist => '为示例准备三项信息';

  @override
  String get merchantEmptyPhoto => '示例照片和描述';

  @override
  String get merchantEmptyTiming => '取餐时间和食用期限';

  @override
  String get merchantEmptyPriceQuantity => '示例余量价格和数量';

  @override
  String get merchantEmptyAdd => '添加食物';

  @override
  String get merchantEmptyResume => '继续已保存的草稿（1 份）';

  @override
  String get merchantEmptyNoDraft => '本次预览会话中还没有保存的草稿。';

  @override
  String get merchantEmptyReplacementNote => '保存新草稿后，将替换本次会话中的示例草稿。';

  @override
  String get merchantEmptyTabActive => '进行中';

  @override
  String get merchantEmptyTabDraft => '草稿';

  @override
  String get merchantEmptyTabClosed => '已关闭';

  @override
  String get merchantEmptyTabSaved => '草稿（1）';

  @override
  String get merchantEmptyEditorFresh => '新草稿。保存后将替换本次会话先前保存的草稿。';

  @override
  String get merchantEmptyEditorMissingArtwork => '尚未选择示例图片';

  @override
  String get merchantCopyTitle => '复制草稿';

  @override
  String get merchantCopyUnpublished => '尚未发布';

  @override
  String get merchantCopyNotice => '商家预览。这是示例副本，不代表真实库存或优惠。';

  @override
  String get merchantCopyBanner => '已复制到示例草稿';

  @override
  String get merchantCopyClosedSample => '取餐时段已结束';

  @override
  String get merchantCopyEntry => '再次提供';

  @override
  String get merchantCopyProductName => '商品名称';

  @override
  String get merchantCopySampleName => '奶油可颂';

  @override
  String get merchantCopyNormalPrice => '示例原价';

  @override
  String get merchantCopyDiscountPrice => '示例余量价';

  @override
  String get merchantCopyDiscount => '五折';

  @override
  String get merchantCopyBatch => '填写新批次信息';

  @override
  String get merchantCopyQuantity => '示例份数';

  @override
  String get merchantCopyPrepared => '制作或烹饪时间';

  @override
  String get merchantCopyLimit => '商家标注的食用时限（示例）';

  @override
  String get merchantCopyPickup => '示例取餐时段 · 印尼西部时间';

  @override
  String get merchantCopyPreparedDate => '制作日期';

  @override
  String get merchantCopyPreparedTime => '制作时间';

  @override
  String get merchantCopyLimitDate => '示例时限日期';

  @override
  String get merchantCopyLimitTime => '示例时限时间';

  @override
  String get merchantCopyPickupStart => '取餐开始时间';

  @override
  String get merchantCopyPickupEnd => '取餐结束时间';

  @override
  String get merchantCopyStart => '开始';

  @override
  String get merchantCopyEnd => '结束';

  @override
  String get merchantCopyChooseDate => '选择日期';

  @override
  String get merchantCopyChooseTime => '选择时间';

  @override
  String get merchantCopyFresh => '仅复制示例名称和价格。示例取餐安排在制作当日。';

  @override
  String get merchantCopySave => '先保存草稿';

  @override
  String get merchantCopySaved => '示例草稿已保存在当前预览会话中。';

  @override
  String get merchantCopyIncomplete => '请填写大于零的份数以及示例批次的日期和时间。';

  @override
  String get merchantCopyLimitOrder => '示例时限必须晚于制作时间。';

  @override
  String get merchantCopyPickupOrder => '示例取餐结束时间必须晚于开始时间。';

  @override
  String get merchantCopyPickupBounds => '取餐起始时间不得早于制作时间，且须在示例时限前结束。';

  @override
  String get merchantCopyUnavailable => '未发布任何优惠。此按钮仅用于预览。';

  @override
  String get merchantCopyCheck => '检查示例草稿';

  @override
  String get uiMerchantVerificationAction => '查看取餐码';

  @override
  String get uiMerchantVerificationEnterTitle => '检查取餐码';

  @override
  String get uiMerchantVerificationTitle => '取餐核验';

  @override
  String get uiMerchantVerificationStatus => '取餐状态';

  @override
  String get uiMerchantVerificationDisclaimer => '离线预览 · 仅限示例订单和示例码';

  @override
  String get uiMerchantVerificationHandoffIntro => '交付餐品前的核验示例';

  @override
  String get uiMerchantVerificationMismatch => '此代码不在店铺示例中。';

  @override
  String get uiMerchantVerificationLength => '请输入六位示例码。';

  @override
  String get uiMerchantVerificationCameraTitle => '演示中无法使用摄像头';

  @override
  String get uiMerchantVerificationCameraHelp => '演示不会访问摄像头。请手动输入示例码。';

  @override
  String get uiMerchantVerificationEnterInstruction => '请输入示例取餐码。';

  @override
  String get uiMerchantVerificationSampleCodes =>
      '输入 000000 查看匹配结果，或输入 000001 查看状态未确认示例。请勿使用顾客的取餐码。';

  @override
  String get uiMerchantVerificationQrPreview => '预览扫码';

  @override
  String get uiMerchantVerificationSixDigits => '6 位数字';

  @override
  String get uiMerchantVerificationCheck => '检查代码';

  @override
  String get uiMerchantVerificationRetry => '重新检查';

  @override
  String get uiMerchantVerificationMatch => '代码匹配 · 订单 #DEMO-VER-1042';

  @override
  String get uiMerchantVerificationKeepCold => '冷藏处理示例';

  @override
  String get uiMerchantVerificationStoreNote => '这是店铺备注示例，不是食品安全指南。';

  @override
  String get uiMerchantVerificationSimulateOnly => '仅供模拟，不会修改订单。';

  @override
  String get uiMerchantVerificationConfirm => '模拟交付';

  @override
  String get uiMerchantVerificationOtherCode => '检查其他代码';

  @override
  String get uiMerchantVerificationFoodCheck => '示例餐品及数量相符。';

  @override
  String get uiMerchantVerificationPaymentCheck => '已收到示例付款。';

  @override
  String get uiMerchantVerificationVerificationCode => '核验码';

  @override
  String get uiMerchantVerificationWindowLabel => '取餐时段';

  @override
  String get uiMerchantVerificationWindow => '18:00 至 19:00（印尼西部时间）';

  @override
  String get uiMerchantVerificationAtStore => '到店付款';

  @override
  String get uiMerchantVerificationUnpaid => '30,000 印尼盾 · 未付款';

  @override
  String get uiMerchantVerificationBuyer => 'Nadia（示例）';

  @override
  String get uiMerchantVerificationItem => '2 份 · 奶油可颂';

  @override
  String get uiMerchantVerificationReady => '可取餐（示例）';

  @override
  String get uiMerchantVerificationSuccess => '取餐模拟成功';

  @override
  String get uiMerchantVerificationSuccessBody => '在模拟中，Nadia 已收到 2 份餐品。';

  @override
  String get uiMerchantVerificationNoTransaction => '这仅为剩余食品交付流程示例，未记录任何交易。';

  @override
  String get uiMerchantVerificationReturn => '返回队列';

  @override
  String get uiMerchantVerificationViewDetails => '查看详情';

  @override
  String get uiMerchantVerificationProduct => '奶油可颂';

  @override
  String get uiMerchantVerificationPacks => '2 份';

  @override
  String get uiMerchantVerificationConfirmationTime => '示例确认时间';

  @override
  String get uiMerchantVerificationConfirmationDate =>
      '12 月 14 日 · 18:42（印尼西部时间）';

  @override
  String get uiMerchantVerificationUsed => '示例订单已取餐';

  @override
  String get uiMerchantVerificationUsedHelp => '此示例码在本次模拟中已使用。';

  @override
  String get uiMerchantVerificationViewOrderDetails => '查看订单详情';

  @override
  String get uiMerchantVerificationUncertain => '取餐状态未确认';

  @override
  String get uiMerchantVerificationUncertainHelp => '这是连接中断的示例。请先检查状态再重试。';

  @override
  String get uiMerchantVerificationPending => '等待示例状态检查';

  @override
  String get uiMerchantVerificationDuplicateGuard => '请勿重复交付同一订单。';

  @override
  String get uiMerchantVerificationStatusUnavailable => '离线演示无法检查状态。';

  @override
  String get uiMerchantVerificationCheckStatus => '检查状态';

  @override
  String get uiMerchantVerificationSupportUnavailable => '离线演示未连接店铺支持。';

  @override
  String get uiMerchantVerificationStoreSupport => '店铺支持';

  @override
  String get uiMerchantVerificationCorrection => '请再次检查示例码的六位数字。';

  @override
  String sellerAvailable(String count) {
    return '$count 份可供预订，截止至印尼西部时间 20:00';
  }

  @override
  String get sellerManage => '管理';

  @override
  String get sellerReceived => '已收款（示例）';

  @override
  String get sellerStepThree => '第 3 步，共 4 步 · 示例草稿';

  @override
  String get sellerExpand => '查看详情';

  @override
  String get sellerCollapse => '收起详情';

  @override
  String get sellerBuyerPreview => '买家预览';

  @override
  String get sellerOriginal => '原价';

  @override
  String get sellerHandling => '特殊处理';

  @override
  String get sellerOptional => '选填';

  @override
  String get sellerMainHint => '填写主要配料';

  @override
  String get sellerReviewed => '此示例中商店已检查填写的内容。';

  @override
  String get sellerDate => '日期';

  @override
  String get sellerHour => '时间';

  @override
  String get sellerMade => '制作或烹饪时间';

  @override
  String get sellerLimit => '商店提供的食用期限';

  @override
  String get sellerSameDay => '当日取货 · 印尼西部时间';

  @override
  String get sellerNote => '商店备注';

  @override
  String get sellerInstructions => '顾客须知';

  @override
  String get sellerCopy => '再次上架';

  @override
  String get sellerCopyLock => '复制的草稿 · 无法在此处更改名称和价格。';

  @override
  String get sellerNewQuantity => '新数量';

  @override
  String get sellerCopyTime => '时间与数量仅适用于此副本。';

  @override
  String get sellerCheckDraft => '检查草稿';

  @override
  String get merchantOrdersHandledTitle => '已全部处理';

  @override
  String merchantOrdersPickupTotal(int count) {
    return '今天已领取 $count 份示例餐品。';
  }

  @override
  String get merchantOrdersViewCompleted => '查看已完成的订单';

  @override
  String get pickupSimulateDenied => '模拟拒绝相机权限';

  @override
  String get pickupPermissionTitle => '未授权使用相机';

  @override
  String get pickupPermissionPrompt => '允许访问相机以扫描取餐码。';

  @override
  String get pickupPermissionSettings => '打开设置';

  @override
  String get pickupPermissionDemoTitle => '相机设置预览';

  @override
  String get pickupPermissionDemoBody => '此演示不会打开设备设置或申请相机权限。请输入示例取餐码以继续。';

  @override
  String get pickupPermissionOrCode => '或输入取餐码';

  @override
  String get pickupPermissionHint => '没有相机也可以输入示例取餐码。';

  @override
  String get uiMerchantVerificationManualFallback => '不使用相机输入取餐码';

  @override
  String get uiMerchantVerificationAlreadyUsed => '此示例码无法再次使用。';

  @override
  String get uiMerchantVerificationUnpaidStatus => '未付款（示例）';

  @override
  String get merchantDemoCashier => '由示例收银员记录';

  @override
  String get merchantReviewTitle => '查看优惠';

  @override
  String get merchantReviewSubtitle => '请再次检查优惠草稿的详细信息。';

  @override
  String get merchantReviewDraft => '草稿 · 买家不可见';

  @override
  String merchantReviewPackages(int count) {
    return '草稿中有 $count 份';
  }

  @override
  String get merchantReviewDetails => '优惠详情';

  @override
  String get merchantReviewPickup => '取餐';

  @override
  String get merchantReviewPreparation => '制作时间';

  @override
  String get merchantReviewConsumeBy => '商家标注的食用期限';

  @override
  String get merchantReviewStorage => '储存';

  @override
  String get merchantReviewAllergens => '配料和过敏原';

  @override
  String get merchantReviewMissing => '暂无';

  @override
  String get merchantReviewPreviewNote => '仅供预览。请在编辑器中修改草稿。暂不支持发布。';

  @override
  String get merchantReviewBack => '返回草稿';

  @override
  String get merchantReviewUnavailable => '请从优惠编辑器打开此预览。';

  @override
  String get merchantReviewOpen => '查看示例草稿';

  @override
  String get closedSold => '已售罄';

  @override
  String get closedZero => '剩余 0 份';

  @override
  String closedQueue(int count) {
    return '店铺有 $count 笔订单正在备餐';
  }

  @override
  String closedOrderLink(int count) {
    return '查看订单 ($count)';
  }

  @override
  String get closedRepeatBread => '再次上架面包';

  @override
  String get closedEnd => '于 20:00 WIB 结束 · 3 份未售出';

  @override
  String get closedLimit => '店铺提供的食用期限（示例）· 21:00 WIB';

  @override
  String get closedTip => '取餐时段结束后，优惠随之结束。再次上架前，请重新检查食品状况。';

  @override
  String get publishedEntry => '预览已发布的优惠';

  @override
  String get publishedTitle => '优惠已发布';

  @override
  String get publishedNote => '仅供演示 · 顾客不可见';

  @override
  String get publishedReset => '重置演示';

  @override
  String get publishedStock => '调整剩余库存';

  @override
  String get publishedLess => '减少示例库存';

  @override
  String get publishedMore => '增加示例库存';

  @override
  String get publishedShare => '分享给顾客';

  @override
  String get publishedShareNote => '消息预览 · 未发送任何内容';

  @override
  String get publishedBuyer => '预览顾客页面';

  @override
  String publishedAvailable(int count) {
    return '演示剩余 $count 份';
  }

  @override
  String get merchantReviewPublish => '发布优惠';

  @override
  String get merchantReviewChecked => '我已核对价格、库存和食品信息。';

  @override
  String get merchantManageTitle => '管理优惠';

  @override
  String get merchantManageMerchant => 'Toko Roti Sore · 棉兰';

  @override
  String get merchantManageDemo => '商店模拟 · 示例数据和库存';

  @override
  String get merchantManageActive => '已启用（示例）';

  @override
  String get merchantManagePaused => '已暂停（示例）';

  @override
  String get merchantManageActiveTitle => '示例优惠已启用';

  @override
  String get merchantManagePausedTitle => '示例优惠已暂停';

  @override
  String get merchantManageActiveDescription => '仅在此预览中显示。';

  @override
  String get merchantManagePausedDescription => '暂时停止接收新订单。';

  @override
  String get merchantManageDismiss => '关闭提示';

  @override
  String get merchantManageAvailable => '可用';

  @override
  String get merchantManageReserved => '已预订';

  @override
  String get merchantManageSampleStats => '示例数量 · 无法在此修改库存';

  @override
  String get merchantManageDetails => '示例优惠详情';

  @override
  String get merchantManagePickup => '示例取货时段 · 印尼西部时间 18:00–20:00';

  @override
  String get merchantManageConsume => '此模拟未设置食用期限。';

  @override
  String get merchantManageStorage => '暂无储存信息。';

  @override
  String get merchantManagePause => '暂停示例优惠';

  @override
  String get merchantManageResume => '重新启用示例优惠';

  @override
  String get merchantManagePauseQuestion => '要暂停示例优惠吗？';

  @override
  String get merchantManagePauseExplanation => '此预览只会暂停示例优惠，不会更改真实订单或库存。';

  @override
  String get merchantManageCancel => '取消（保持启用）';

  @override
  String get merchantManageBack => '返回剩余食品';

  @override
  String get merchantManageUnavailable => '优惠示例不可用。';

  @override
  String merchantManagePauseOrders(int count) {
    return '已预订 $count 份。现有示例订单保持不变。';
  }

  @override
  String get merchantManagePauseSchedule => '取餐仍于 20:00 WIB 结束。';

  @override
  String get merchantManageCollected => '已取餐';

  @override
  String get merchantManageEdit => '编辑优惠';

  @override
  String get merchantManageEditHint => '无法编辑此示例优惠。';

  @override
  String get merchantManageOrdersHint => '示例订单尚未关联此优惠。';

  @override
  String get merchantManageHandling => '暂无处理说明。';

  @override
  String merchantManageOrders(int count) {
    return '查看订单（$count）';
  }

  @override
  String get merchantManageMixed => '上架 1 · 暂停 1';

  @override
  String get merchantManagePausedStock => '5 份上架 · 3 份暂停';

  @override
  String get merchantSetupTitle => '设置店铺';

  @override
  String get merchantSetupSave => '保存';

  @override
  String get merchantSetupIntro => '店铺设置预览，不会更改店铺账号。';

  @override
  String get merchantSetupStoreName => '晚间面包店';

  @override
  String get merchantSetupRegion => '棉兰，北苏门答腊 · 示例';

  @override
  String merchantSetupProgress(int completed) {
    return '已完成 3 个步骤中的 $completed 个';
  }

  @override
  String get merchantSetupProfile => '店铺资料';

  @override
  String get merchantSetupProfileHelp => '名称和联系方式仅为示例';

  @override
  String get merchantSetupPickupLocation => '取餐地点';

  @override
  String get merchantSetupPickupLocationHelp => '棉兰 · 示例地点';

  @override
  String get merchantSetupHours => '取餐时段';

  @override
  String get merchantSetupStart => '开始';

  @override
  String get merchantSetupEnd => '结束';

  @override
  String get merchantSetupZone => '示例时区：印尼西部时间（UTC+7）。';

  @override
  String get merchantSetupDirections => '给顾客的说明';

  @override
  String get merchantSetupExampleDirections => '请到收银台取餐并出示订单码。';

  @override
  String get merchantSetupLocalOnly => '取餐时段仅在店铺预览打开期间保留。';

  @override
  String get merchantSetupRangeError => '结束时间必须晚于同一天的开始时间。';

  @override
  String get merchantSetupSaved => '设置已保存在本次预览会话中。';

  @override
  String get merchantSetupSaveContinue => '保存并继续';

  @override
  String get merchantSetupLater => '稍后继续';

  @override
  String get merchantSetupSaveUnavailable => '请从店铺预览打开此设置，以保存示例。';

  @override
  String get merchantSetupEditHelp => '资料和地点仅为示例。您可以修改取餐时间和顾客取餐说明。';

  @override
  String get merchantResultsTitle => '店铺成果';

  @override
  String get merchantResultsStore => '晚间面包店 · 棉兰';

  @override
  String get merchantResultsStoreButton => '示例商店';

  @override
  String get merchantResultsStoreUnavailable => '此预览中尚无店铺资料。';

  @override
  String get merchantResultsDay => '日';

  @override
  String get merchantResultsWeek => '周';

  @override
  String get merchantResultsMonth => '月';

  @override
  String get merchantResultsCustom => '自定义';

  @override
  String get merchantResultsPeriodExample => '示例时段 · 选择范围';

  @override
  String get merchantResultsRevenue => '总收入';

  @override
  String get merchantResultsPackages => '售出份数';

  @override
  String get merchantResultsSaved => '挽救数量';

  @override
  String get merchantResultsUnavailable => '暂无数据';

  @override
  String get merchantResultsEmptyTitle => '此时段尚无取货记录';

  @override
  String get merchantResultsEmptyDescription => '取货数据可用后，成果将显示在这里。';

  @override
  String get merchantResultsViewOrders => '查看进行中的订单';

  @override
  String get merchantResultsChangePeriod => '更改时段';

  @override
  String get merchantResultsDemoNotice => '店铺预览：暂无已核实的交易或影响数据。';

  @override
  String get merchantResultsWeekDemo => '以下是模拟数据，并非门店的真实经营结果。';

  @override
  String get merchantResultsWeekAchievements => '本期示例成果';

  @override
  String get merchantResultsWeekPicked => '份剩余食品已取走';

  @override
  String merchantResultsWeekOffered(String collected, String offered) {
    return '示例供应 $offered 份，已取走 $collected 份';
  }

  @override
  String merchantResultsWeekNotPicked(String count) {
    return '有 $count 份示例套餐尚未记录为已取走';
  }

  @override
  String get merchantResultsWeekReviewOffers => '查看优惠';

  @override
  String get merchantResultsWeekDaily => '每日取餐量（示例）';

  @override
  String merchantResultsWeekDayValue(String day, String count) {
    return '$day：$count 次示例取餐';
  }

  @override
  String get merchantResultsWeekValue => '示例取餐金额';

  @override
  String get merchantResultsWeekRate => '取餐率';

  @override
  String get merchantResultsWeekCarbon => '碳影响';

  @override
  String get merchantResultsWeekNotCalculated => '尚未计算';

  @override
  String get merchantResultsWeekCarbonExplanation => '没有经验证的重量数据或计算方法。';

  @override
  String merchantResultsWeekRange(String start, String end) {
    return '$start至$end';
  }

  @override
  String get merchantIngredientsTitle => '配料与过敏原';

  @override
  String get merchantIngredientsStep => '第 3 步（共 4 步）· 配料与过敏原';

  @override
  String get merchantIngredientsNotice => '商家预览 · 示例信息未经核实';

  @override
  String get merchantIngredientsMain => '主要配料';

  @override
  String get merchantIngredientsMainHint => '填写示例主要配料';

  @override
  String get merchantIngredientsSpecial => '特殊配料与处理';

  @override
  String get merchantIngredientsSpecialHint => '示例备注（选填）';

  @override
  String get merchantIngredientsAllergens => '含有过敏原';

  @override
  String get merchantIngredientsAllergenHint => '请勾选示例中的所有过敏原（必填）。';

  @override
  String get merchantIngredientsWheat => '小麦';

  @override
  String get merchantIngredientsMilk => '牛奶';

  @override
  String get merchantIngredientsEgg => '蛋';

  @override
  String get merchantIngredientsPeanut => '花生';

  @override
  String get merchantIngredientsSoy => '大豆';

  @override
  String get merchantIngredientsSeafood => '海鲜';

  @override
  String get merchantIngredientsNone => '示例中不列出任何过敏原';

  @override
  String get merchantIngredientsCross => '交叉接触';

  @override
  String get merchantIngredientsCrossSelect => '示例状态';

  @override
  String get merchantIngredientsCrossUnknown => '尚不清楚';

  @override
  String get merchantIngredientsCrossPossible => '可能发生（示例）';

  @override
  String get merchantIngredientsAllergenCaution => '未填写不代表不含过敏原。';

  @override
  String get merchantIngredientsConfirmed => '我已检查这些示例填写内容。';

  @override
  String get merchantIngredientsNext => '查看优惠预览';

  @override
  String get merchantIngredientsSaved => '配料草稿已保存到本次预览会话。';

  @override
  String get merchantIngredientsRequired => '请先填写示例主要配料。';

  @override
  String get merchantIngredientsAllergenRequired => '请选择示例过敏原，或明确选择不列出任何过敏原。';

  @override
  String get merchantIngredientsReviewRequired => '请勾选确认已检查示例填写内容。';

  @override
  String get merchantIngredientsNextUnavailable => '无法从此页面查看优惠预览。';

  @override
  String get merchantIngredientsClear => '清除选择';

  @override
  String get merchantIngredientsCrossHint => '可能意外接触过敏原';

  @override
  String get merchantUsedTitle => '取餐码已使用';

  @override
  String get merchantUsedBody => 'Nadia 已于西印尼时间 18:42 领取此示例订单。';

  @override
  String get merchantUsedStatus => '已领取 · 西印尼时间 18:42';

  @override
  String get merchantUsedClear => '清除';

  @override
  String get merchantUsedScan => '扫描二维码';

  @override
  String get merchantCheckTitle => '检查取餐码';

  @override
  String get merchantModeLabel => '商家模式';

  @override
  String get merchantFinalStep => '第 4 步（共 4 步）· 查看优惠';

  @override
  String get merchantFinalPreview => '顾客卡片预览';

  @override
  String get merchantFinalDetails => '详情与库存';

  @override
  String get merchantFinalTiming => '取餐时间与储存';

  @override
  String get merchantFinalSave => '保存草稿';

  @override
  String get merchantFinalPublish => '发布优惠';

  @override
  String get merchantFinalUnavailable => '商家预览 · 暂不支持发布。';

  @override
  String get merchantFinalEdit => '编辑';

  @override
  String get merchantFinalPickup => '自提';

  @override
  String get merchantFinalPrice => '优惠价';

  @override
  String get merchantFinalNormal => '原价';

  @override
  String get merchantFinalStock => '库存';

  @override
  String merchantFinalPackages(int count) {
    return '$count 份';
  }

  @override
  String merchantFinalRemaining(int count) {
    return '剩余 $count 份';
  }
}
