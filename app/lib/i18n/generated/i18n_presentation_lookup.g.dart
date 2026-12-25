// GENERATED CODE - DO NOT MODIFY BY HAND.
// Source: app/lib/i18n/arb/*.arb.

import 'package:pangankita/i18n/generated/app_localizations.dart';

final _patternuiValueDistanceAndTimeUnavailable = RegExp(
  r'^(.+?)\ •\ jarak\ dan\ waktu\ belum\ tersedia$',
);
final _patternuiDemoPickupDeadlineValueValue = RegExp(
  r'^Batas\ pickup\ contoh:\ (.+?)\ ·\ (.+?)$',
);
final _patternuiRemoveValueFromDemoFavorites = RegExp(
  r'^Hapus\ (.+?)\ dari\ favorit$',
);
final _patternuiValueSampleFoodItemsFound = RegExp(
  r'^(.+?)\ makanan\ contoh\ ditemukan$',
);
final _patternuiSampleProductPhotoFromValue = RegExp(
  r'^Foto\ produk\ contoh\ dari\ (.+?)$',
);
final _patternuiDemoPickupValueValue = RegExp(
  r'^Pickup\ contoh:\ (.+?)\ ·\ (.+?)$',
);
final _patternuiDemoPickupLocationValue = RegExp(
  r'^Lokasi\ pickup\ contoh:\ (.+?)$',
);
final _patternuiDemoPickupDeadlineValue = RegExp(
  r'^Batas\ pickup\ contoh:\ (.+?)$',
);
final _patternuiDemoPickupValueValue2 = RegExp(
  r'^Pickup\ contoh\ (.+?),\ (.+?)$',
);
final _patternuiGiveValueStars = RegExp(r'^Beri\ rating\ (.+?)\ bintang$');
final _patternuiSubtotalValueItems = RegExp(r'^Subtotal\ \((.+?)\ item\)$');
final _patternuiPickUpAtValueDemo = RegExp(r'^Ambil\ (.+?)\ \(contoh\)$');
final _patternuiContinueWithValue = RegExp(r'^Lanjutkan\ dengan\ (.+?)$');
final _patternuiValuePiecesLeft = RegExp(r'^Tersisa\ (.+?)\ potong$');
final _patternuiValueItemsValue = RegExp(r'^(.+?)\ item\ ·\ (.+?)$');
final _patternuiPickupUntilValue = RegExp(r'^Pickup\ hingga\ (.+?)$');
final _patternuiPickupDeadlineValue = RegExp(r'^Batas\ pickup:\ (.+?)$');
final _patternuiDemoQuantityValue = RegExp(r'^Jumlah\ contoh\ (.+?)$');
final _patternuiValueSampleReviews = RegExp(r'^(.+?)\ ulasan\ contoh$');
final _patternuiQuantityOfValueValue = RegExp(r'^Jumlah\ (.+?):\ (.+?)$');
final _patternuiValuePortionsLeft = RegExp(r'^Tersisa\ (.+?)\ porsi$');
final _patternuiValueBoxesLeft2 = RegExp(r'^Tersisa\ (.+?)\ kotak$');
final _patternuiValueBoxesLeft = RegExp(r'^Sisa\ (.+?)\ kotak$');
final _patternuiValueMinutesLeft = RegExp(r'^(.+?)\ menit\ lagi$');
final _patternuiCategoryValue = RegExp(r'^Kategori:\ (.+?)$');
final _patternuiDecreaseValue = RegExp(r'^Kurangi\ (.+?)$');
final _patternuiIncreaseValue = RegExp(r'^Tambah\ (.+?)$');
final _patternuiSaveValue = RegExp(r'^Hemat\ (.+?)%$');
final _patternuiRemoveValue = RegExp(r'^Hapus\ (.+?)$');
final _patternuiDigitValue = RegExp(r'^Digit\ (.+?)$');
final _patternuiResultsForArg0 = RegExp(r'^Hasil\ untuk\ “(.+?)”$');
final _patternuiShowArg0Offers = RegExp(r'^Tampilkan\ (.+?)\ penawaran$');
final _patternuiArg0Offers = RegExp(r'^(.+?)\ penawaran$');
final _patternuiArg0PacksLeft = RegExp(r'^Sisa\ (.+?)\ paket$');
final _patternuiArg0Stores = RegExp(r'^(.+?)\ toko$');
final _patternuiPickUpArg0 = RegExp(r'^Ambil\ (.+?)$');
final _patternuiArg0Reviews = RegExp(r'^(.+?)\ ulasan$');
final _patternuiArg0PacksArg1 = RegExp(r'^(.+?)\ paket\ ·\ (.+?)$');
final _patternuiPickupLocationArg0 = RegExp(r'^Lokasi\ pickup:\ (.+?)$');
final _patternuiPickUpByArg0 = RegExp(r'^Ambil\ hingga\ (.+?)$');
final _patternui14DecArg0Wib = RegExp(r'^14\ Des\ ·\ (.+?)\ WIB$');
final _patternuiDistanceUpTo = RegExp(r'^Jarak\ ≤\ (.+?)$');

/// Translates display strings without changing their domain identifiers.
String translateI18nPresentation(AppLocalizations? strings, String value) {
  if (strings == null) return value;
  final literal = switch (value) {
    "Masukkan kode tanpa kamera" =>
      strings.uiMerchantVerificationManualFallback,
    "Periksa kembali keenam digit kode contoh." =>
      strings.uiMerchantVerificationCorrection,
    "Kode contoh ini tidak dapat digunakan kembali." =>
      strings.uiMerchantVerificationAlreadyUsed,
    "Belum dibayar (contoh)" => strings.uiMerchantVerificationUnpaidStatus,
    "Cek kode" => strings.uiMerchantVerificationAction,
    "Cek kode pengambilan" => strings.uiMerchantVerificationEnterTitle,
    "Verifikasi Pengambilan" => strings.uiMerchantVerificationTitle,
    "Status pengambilan" => strings.uiMerchantVerificationStatus,
    "Pratinjau offline · hanya pesanan dan kode contoh" =>
      strings.uiMerchantVerificationDisclaimer,
    "Verifikasi contoh sebelum makanan diserahkan" =>
      strings.uiMerchantVerificationHandoffIntro,
    "Kode tidak ditemukan dalam contoh toko ini." =>
      strings.uiMerchantVerificationMismatch,
    "Masukkan 6 digit kode contoh." => strings.uiMerchantVerificationLength,
    "Kamera tidak tersedia dalam demo" =>
      strings.uiMerchantVerificationCameraTitle,
    "Tidak ada akses kamera. Gunakan kode contoh secara manual." =>
      strings.uiMerchantVerificationCameraHelp,
    "Masukkan kode pengambilan contoh." =>
      strings.uiMerchantVerificationEnterInstruction,
    "Coba 000000 untuk kode cocok atau 000001 untuk status belum pasti. Jangan gunakan kode pelanggan." =>
      strings.uiMerchantVerificationSampleCodes,
    "Pratinjau pindai QR" => strings.uiMerchantVerificationQrPreview,
    "6 digit" => strings.uiMerchantVerificationSixDigits,
    "Periksa kode" => strings.uiMerchantVerificationCheck,
    "Periksa lagi" => strings.uiMerchantVerificationRetry,
    "Kode cocok · Pesanan #DEMO-VER-1042" =>
      strings.uiMerchantVerificationMatch,
    "Contoh penanganan dingin" => strings.uiMerchantVerificationKeepCold,
    "Ini contoh catatan toko, bukan panduan keamanan pangan." =>
      strings.uiMerchantVerificationStoreNote,
    "Simulasi saja. Tidak mengubah pesanan." =>
      strings.uiMerchantVerificationSimulateOnly,
    "Simulasikan penyerahan" => strings.uiMerchantVerificationConfirm,
    "Periksa kode lain" => strings.uiMerchantVerificationOtherCode,
    "Jumlah dan makanan contoh sudah sesuai." =>
      strings.uiMerchantVerificationFoodCheck,
    "Pembayaran contoh sudah diterima." =>
      strings.uiMerchantVerificationPaymentCheck,
    "Kode verifikasi" => strings.uiMerchantVerificationVerificationCode,
    "Jadwal ambil" => strings.uiMerchantVerificationWindowLabel,
    "18.00 – 19.00 WIB" => strings.uiMerchantVerificationWindow,
    "Pembayaran di toko" => strings.uiMerchantVerificationAtStore,
    "Rp30.000 · belum dibayar" => strings.uiMerchantVerificationUnpaid,
    "Nadia (contoh)" => strings.uiMerchantVerificationBuyer,
    "2 paket · Croissant isi krim" => strings.uiMerchantVerificationItem,
    "Siap diambil (contoh)" => strings.uiMerchantVerificationReady,
    "Simulasi pengambilan berhasil" => strings.uiMerchantVerificationSuccess,
    "2 paket diterima Nadia dalam simulasi." =>
      strings.uiMerchantVerificationSuccessBody,
    "Ini hanya contoh alur penyerahan makanan surplus. Tidak ada transaksi yang tercatat." =>
      strings.uiMerchantVerificationNoTransaction,
    "Kembali ke antrean" => strings.uiMerchantVerificationReturn,
    "Lihat rincian" => strings.uiMerchantVerificationViewDetails,
    "Croissant isi krim" => strings.uiMerchantVerificationProduct,
    "2 paket" => strings.uiMerchantVerificationPacks,
    "Waktu konfirmasi contoh" => strings.uiMerchantVerificationConfirmationTime,
    "14 Des · 18.42 WIB" => strings.uiMerchantVerificationConfirmationDate,
    "Pesanan contoh sudah diambil" => strings.uiMerchantVerificationUsed,
    "Kode contoh ini sudah dipakai dalam simulasi ini." =>
      strings.uiMerchantVerificationUsedHelp,
    "Lihat rincian pesanan" => strings.uiMerchantVerificationViewOrderDetails,
    "Status belum terpastikan" => strings.uiMerchantVerificationUncertain,
    "Contoh ketika koneksi terputus. Periksa status sebelum mencoba lagi." =>
      strings.uiMerchantVerificationUncertainHelp,
    "Menunggu pemeriksaan status contoh" =>
      strings.uiMerchantVerificationPending,
    "Jangan serahkan pesanan yang sama dua kali." =>
      strings.uiMerchantVerificationDuplicateGuard,
    "Pemeriksaan status tidak tersedia dalam demo offline." =>
      strings.uiMerchantVerificationStatusUnavailable,
    "Periksa status" => strings.uiMerchantVerificationCheckStatus,
    "Bantuan toko tidak terhubung dalam demo offline." =>
      strings.uiMerchantVerificationSupportUnavailable,
    "Bantuan toko" => strings.uiMerchantVerificationStoreSupport,
    "Lihat pratinjau untuk toko" => strings.uiMerchantPreviewLink,
    "Kelola surplus" => strings.uiManageSurplus,
    "Tambah makanan" => strings.uiAddFood,
    "Toko Roti Sore · Medan" => strings.uiDemoStoreMedan,
    "Pratinjau toko · data dan stok contoh" => strings.uiMerchantDemoStock,
    "Senin, 14 Desember 2026" => strings.uiDemoDate,
    "Total 8 paket tersedia hari ini" => strings.uiEightPackagesToday,
    "3 pesanan perlu disiapkan · contoh" => strings.uiThreeOrdersToPrepare,
    "Batas terdekat 19.00 WIB" => strings.uiNearestDeadline,
    "Lihat" => strings.uiView,
    "8 paket surplus berakhir pukul 20.00 WIB" => strings.uiEightPackagesExpire,
    "Edit penawaran" => strings.uiEditOffer,
    "Hemat 50%" => strings.uiSaveFiftyPercent,
    "Ambil 18.00–20.00 WIB" => strings.uiPickupTimeDemo,
    "Kembali ke Home pembeli" => strings.uiBackToCustomerHome,
    "Toko contoh" => strings.uiDemoStore,
    "Opsi penawaran contoh" => strings.uiDemoOfferOptions,
    "Pesanan toko" => strings.uiMerchantOrdersTitle,
    "Scan QR" => strings.uiMerchantScanQr,
    "Pratinjau toko · semua pesanan adalah contoh" =>
      strings.uiMerchantOrdersDemo,
    "Urutkan: Batas pengambilan terdekat" => strings.uiMerchantOrdersSort,
    "Tandai siap diambil" => strings.uiMerchantReadyAction,
    "Pesanan contoh · pembeli contoh" => strings.uiMerchantSampleBuyer,
    "Chat pesanan contoh" => strings.uiMerchantChatTooltip,
    "Lihat contoh status laporan" => strings.uiOrderReportStatusEntry,
    "Status laporan" => strings.uiOrderReportStatusTitle,
    "#LP-DEMO-0241 · Pesanan #PK-DEMO-1042" =>
      strings.uiOrderReportStatusIdentifiers,
    "Pratinjau offline · bukan laporan nyata" =>
      strings.uiOrderReportStatusDisclaimer,
    "Lampiran contoh" => strings.uiOrderReportStatusPhoto,
    "Sedang ditinjau" => strings.uiOrderReportStatusReviewed,
    "Contoh saat laporan diterima dan sedang diproses." =>
      strings.uiOrderReportStatusReviewedHint,
    "Permintaan contoh" => strings.uiOrderReportStatusRequest,
    "Pengembalian dana · Rp30.000" => strings.uiOrderReportStatusRefund,
    "Belum diputuskan" => strings.uiOrderReportStatusPending,
    "1 lampiran contoh" => strings.uiOrderReportStatusSampleAttachment,
    "Ada informasi tambahan?" => strings.uiOrderReportStatusMoreInfo,
    "Informasi dan foto tidak dapat dikirim dalam pratinjau offline." =>
      strings.uiOrderReportStatusNoUpload,
    "Tambahkan informasi" => strings.uiOrderReportStatusAddInfo,
    "Bantuan langsung tidak terhubung dalam pratinjau offline." =>
      strings.uiOrderReportStatusNoSupport,
    "Hubungi bantuan" => strings.uiOrderReportStatusContact,
    "Hanya ilustrasi. Tidak ada foto yang diunggah." =>
      strings.uiOrderReportStatusPhotoDisclaimer,
    "Laporan diterima" => strings.uiOrderReportStatusReceived,
    "14 Des · 19.32 WIB" => strings.uiOrderReportStatusReceivedTime,
    "Bukti sedang diperiksa" => strings.uiOrderReportStatusEvidenceReview,
    "14 Des · 19.40 WIB" => strings.uiOrderReportStatusReviewTime,
    "Dalam contoh ini, rincian diperiksa bersama toko." =>
      strings.uiOrderReportStatusReviewNote,
    "Keputusan laporan" => strings.uiOrderReportStatusDecision,
    "Belum ada keputusan dalam contoh ini." =>
      strings.uiOrderReportStatusDecisionNote,
    "Informasi makanan" => strings.uiFoodInformationTitle,
    "Lihat informasi makanan" => strings.uiFoodInformationOpen,
    "Detail bahan, penyimpanan & penanganan" =>
      strings.uiFoodInformationSubtitle,
    "Dibuat" => strings.uiFoodInformationPrepared,
    "Jadwal pengambilan contoh" => strings.uiFoodInformationExamplePickup,
    "Pratinjau offline · data toko tidak terhubung" =>
      strings.uiFoodInformationOffline,
    "Tanyakan ke toko (contoh)" => strings.uiFoodInformationAsk,
    "Batas konsumsi dari toko" => strings.uiFoodInformationUseBy,
    "Pratinjau ini tidak memuat batas konsumsi dari toko." =>
      strings.uiFoodInformationNoLimit,
    "Penyimpanan & penanganan" => strings.uiFoodInformationStorage,
    "Di toko" => strings.uiFoodInformationAtStore,
    "Setelah diambil" => strings.uiFoodInformationAfterPickup,
    "Bahan & Alergen" => strings.uiFoodInformationIngredients,
    "Bahan utama" => strings.uiFoodInformationMainIngredients,
    "Alergen dan kontak silang belum diketahui" =>
      strings.uiFoodInformationAllergenUnknown,
    "Tidak ada data bukan berarti bebas alergen." =>
      strings.uiFoodInformationNoAssumption,
    "Contoh pesanan tidak tersedia." => strings.uiExampleOrderUnavailable,
    "Contoh chat toko tidak tersedia." =>
      strings.uiExampleMerchantChatUnavailable,
    "Contoh pengambilan tidak tersedia." => strings.uiExamplePickupUnavailable,
    "Contoh ulasan tidak tersedia." => strings.uiExampleReviewUnavailable,
    "Mandala by Pass, Medan · contoh lokasi" =>
      strings.uiMandalaByPassMedanSampleLocation,
    "Filter" => strings.uiFilter,
    "Jarak belum tersedia" => strings.uiDistanceUnavailable,
    "Belum ketemu makananmu" => strings.uiCanTFindYourFood,
    "Coba kata kunci lain dari contoh makanan yang tersedia." =>
      strings.uiTryAnotherKeywordFromTheAvailableSampleFoods,
    "Ubah Pencarian" => strings.uiEditSearch,
    "Reset Filter" => strings.uiResetFilters,
    "Mungkin Kamu Suka" => strings.uiYouMayAlsoLike,
    "Filter Pencarian" => strings.uiSearchFilters,
    "Reset" => strings.uiReset,
    "Kategori" => strings.uiCategory,
    "Rentang harga (Rp)" => strings.uiPriceRangeRp,
    "Jarak" => strings.uiDistance,
    "Filter jarak belum tersedia pada data contoh." =>
      strings.uiDistanceFilteringIsUnavailableInTheDemoData,
    "Urutkan" => strings.uiSortBy,
    "Hanya toko buka" => strings.uiOpenStoresOnly,
    "Status buka belum tersedia pada data contoh." =>
      strings.uiStoreOpeningStatusIsUnavailableInTheDemoData,
    "Tampilkan Hasil" => strings.uiShowResults,
    "Urutan contoh" => strings.uiExampleSorting,
    "Harga terendah" => strings.uiLowestPrice,
    "FLASH SALE" => strings.uiFLASHSALE,
    "Croissant Favoritmu,\nDiskon Hingga 60%" =>
      strings.uiYourFavoriteCroissantsUpTo60Off,
    "Pesan Sekarang!" => strings.uiOrderNow,
    "Demo offline · Semua penawaran, lokasi, rating, dan stok adalah contoh." =>
      strings.uiOfflineDemoAllOffersLocationsRatingsAndStockAreSampleData,
    "Diurutkan dari jarak pickup terdekat" =>
      strings.uiSortedByNearestPickupDistance,
    "Lihat Semua" => strings.uiViewAll,
    "Tidak ada makanan yang cocok dengan pencarianmu." =>
      strings.uiNoFoodsMatchYourSearch,
    "Toko Terlaris" => strings.uiWantToBrowseByStore,
    "Temukan toko favorit banyak orang." => strings.uiExploreNearbyMerchants,
    "Pilih Lokasi" => strings.uiChooseLocation,
    "Gunakan lokasi saat ini" => strings.uiUseCurrentLocation,
    "Akses lokasi belum tersedia" => strings.uiLocationAccessIsUnavailable,
    "Lokasi pilihan" => strings.uiSelectedLocation,
    "Pencarian terakhir" => strings.uiRecentSearches,
    "Area contoh tidak ditemukan." => strings.uiSampleAreaNotFound,
    "Area ini hanya contoh tampilan; belum menentukan hasil berdasarkan jarak." =>
      strings.uiThisAreaIsForDisplayOnlyDistanceBasedResultsAreNotAvailable,
    "Gunakan Lokasi Ini" => strings.uiUseThisLocation,
    "Peta ilustrasi - bukan lokasi langsung" =>
      strings.uiIllustrativeMapNotALiveLocation,
    "Produk contoh" => strings.uiSampleProduct,
    "Pilih Tambahan" => strings.uiChooseAddOns,
    "Bikin rasanya makin nikmat! (contoh)" => strings.uiMakeItEvenTastierDemo,
    "Ulasan Pelanggan" => strings.uiCustomerReviews,
    "Pelanggan Demo" => strings.uiDemoCustomer,
    "Ulasan contoh" => strings.uiSampleReview,
    "Ini contoh tampilan ulasan pelanggan. Belum ada ulasan nyata untuk produk demo ini." =>
      strings
          .uiThisIsASampleCustomerReviewThereAreNoRealReviewsForThisDemoProduct,
    "Tambah ke Keranjang (Demo)" => strings.uiAddToCartDemo,
    "Demo offline · Favorit hanya berlaku selama halaman terbuka. Produk, lokasi, tambahan, dan ulasan adalah contoh. Jumlah 1-10 item tidak mengubah stok atau membuat pesanan." =>
      strings
          .uiOfflineDemoFavoritesLastOnlyWhileThisPageIsOpenProductsLocationsAd,
    "Syarat & Ketentuan" => strings.uiTermsConditions,
    "Informasi penggunaan versi contoh PanganKita" =>
      strings.uiInformationAboutUsingThePanganKitaDemo,
    "Kebijakan Privasi" => strings.uiPrivacyPolicy,
    "Kebijakan Privasi belum tersedia" => strings.uiPrivacyPolicyUnavailable,
    "Dokumen resmi belum tersedia dalam contoh aplikasi ini." =>
      strings.uiTheOfficialDocumentIsNotYetAvailableInThisDemo,
    "Kembali ke Pengaturan" => strings.uiBackToSettings,
    "Edit Profil" => strings.uiEditProfile,
    "Ubah Foto" => strings.uiChangePhoto,
    "Keamanan" => strings.uiSecurity,
    "Ubah Password" => strings.uiChangePassword,
    "Simpan Perubahan" => strings.uiSaveChanges,
    "Nama lengkap" => strings.uiFullName,
    "Email" => strings.uiEmail,
    "Nomor telepon" => strings.uiPhoneNumber,
    "Nomor telepon membantu toko menghubungimu." =>
      strings.uiAPhoneNumberHelpsMerchantsContactYou,
    "Profil Saya" => strings.uiMyProfile,
    "Terima kasih sudah ikut menyelamatkan makanan." =>
      strings.uiThankYouForHelpingSaveFood,
    "Favorit Saya" => strings.uiMyFavorites,
    "Simpan yang kamu suka, temukan lagi kapan saja." =>
      strings.uiSaveWhatYouLoveAndFindItAnytime,
    "Favorit contoh. Harga dan ketersediaan belum terhubung." =>
      strings.uiDemoFavoritesPricesAndAvailabilityAreNotConnected,
    "Toko favorit contoh" => strings.uiSampleFavoriteStore,
    "Contoh tampilan · belum ada pesanan selesai." =>
      strings.uiDemoViewNoCompletedOrdersYet,
    "Tidak ada pesanan contoh yang cocok." => strings.uiNoMatchingSampleOrders,
    "Total pembayaran contoh" => strings.uiSamplePaymentTotal,
    "Contoh" => strings.uiDemo,
    "Waktu diambil: Belum tersedia" => strings.uiPickupTimeUnavailable,
    "Lihat Detail" => strings.uiViewDetails,
    "Beri Ulasan" => strings.uiWriteReview,
    "Pesanan" => strings.uiOrders,
    "Makanan favoritmu, siap dinikmati." =>
      strings.uiYourFavoriteFoodReadyToEnjoy,
    "Contoh pesanan aktif" => strings.uiSampleActiveOrders,
    "Contoh tampilan · belum ada pesanan nyata." =>
      strings.uiDemoViewThereAreNoRealOrders,
    "Kode pengambilan" => strings.uiPickupCode,
    "Belum tersedia" => strings.uiUnavailable,
    "Chat Toko" => strings.uiMessageStore,
    "Detail Pesanan" => strings.uiOrderDetails,
    "Bantuan Pesanan" => strings.uiOrderHelp,
    "Ada yang bisa kami bantu?" => strings.uiHowCanWeHelp,
    "Hubungi CS" => strings.uiContactCustomerSupport,
    "ID pesanan belum tersedia" => strings.uiOrderIDUnavailable,
    "Pengambilan" => strings.uiPickup,
    "Pesanan sudah diambil!" => strings.uiOrderPickedUp,
    "Contoh tampilan pengambilan selesai.\nBelum ada pengambilan nyata yang dikonfirmasi." =>
      strings.uiSampleCompletedPickupViewNoRealPickupHasBeenConfirmed,
    "Terima kasih telah memilih makanan surplus." =>
      strings.uiThankYouForChoosingSurplusFood,
    "Kembali ke Beranda" => strings.uiBackToHome,
    "Contoh tampilan · belum ada pesanan dibatalkan." =>
      strings.uiDemoViewNoCanceledOrdersYet,
    "Pesanan yang dibatalkan akan muncul di sini." =>
      strings.uiCanceledOrdersWillAppearHere,
    "Belum ada pembayaran" => strings.uiNoPaymentYet,
    "Alasan pembatalan: Belum tersedia" =>
      strings.uiCancellationReasonUnavailable,
    "Cari Menu Lain" => strings.uiBrowseOtherFood,
    "Belum ada pesanan atau kode yang dibuat." =>
      strings.uiNoOrderOrCodeHasBeenCreated,
    "Informasi pengambilan" => strings.uiPickupInformation,
    "Rincian pembayaran" => strings.uiPaymentDetails,
    "Contoh detail pesanan" => strings.uiSampleOrderDetails,
    "Status pesanan belum tersedia." => strings.uiOrderStatusUnavailable,
    "Bagaimana makananmu?" => strings.uiHowWasYourFood,
    "Ceritakan pengalamanmu" => strings.uiTellUsAboutYourExperience,
    "Tampilkan nama saya" => strings.uiDisplayMyName,
    "Pilihan ini hanya contoh dan tidak disimpan." =>
      strings.uiThisOptionIsADemoAndIsNotSaved,
    "Kirim Ulasan" => strings.uiSubmitReview,
    "Tambah foto (opsional)" => strings.uiAddPhotoOptional,
    "Tambah foto" => strings.uiAddPhoto,
    "Bantuan PanganKita" => strings.uiPanganKitaHelp,
    "Customer Service • contoh" => strings.uiCustomerSupportDemo,
    "Siap diambil • contoh" => strings.uiReadyForPickupDemo,
    "Percakapan contoh" => strings.uiSampleConversation,
    "Chat" => strings.uiChat,
    "Terhubung dengan toko favoritmu." =>
      strings.uiStayConnectedWithYourFavoriteStores,
    "Contoh tampilan · belum ada percakapan nyata." =>
      strings.uiDemoViewNoRealConversationsYet,
    "Tidak ada contoh yang cocok." => strings.uiNoMatchingExamples,
    "Belum dibaca" => strings.uiUnread,
    "Semua" => strings.uiAll,
    "Belum ada contoh pesan untuk toko ini." =>
      strings.uiNoSampleMessagesForThisStore,
    "Percakapan contoh. Pesan tidak dikirim atau disimpan." =>
      strings.uiSampleConversationMessagesAreNotSentOrSaved,
    "Toko di Sekitarmu" => strings.uiStoresNearYou,
    "Peta ilustrasi • posisi toko contoh" =>
      strings.uiIllustrativeMapSampleStoreLocations,
    "Lihat daftar" => strings.uiViewList,
    "Petunjuk Arah" => strings.uiDirections,
    "Lihat Toko" => strings.uiViewStore,
    "Contoh tampilan · belum memakai lokasi atau data toko nyata." =>
      strings.uiDemoViewNoLiveLocationOrStoreDataIsUsed,
    "Tidak ada toko contoh yang cocok." => strings.uiNoMatchingSampleStores,
    "Pilihan toko" => strings.uiFeaturedStores,
    "4 toko contoh untuk pratinjau" => strings.ui4SampleStoresToPreview,
    "Lihat Peta" => strings.uiViewMap,
    "Lokasi saya (contoh)" => strings.uiMyLocationDemo,
    "Rute ilustrasi" => strings.uiIllustrativeRoute,
    "Buka di Aplikasi Peta" => strings.uiOpenInMaps,
    "Nama toko contoh disalin." => strings.uiSampleStoreNameCopied,
    "Detail Toko" => strings.uiStoreDetails,
    "Lihat peta ›" => strings.uiViewMap2,
    "Isi 5 pcs" => strings.uiPackOf5,
    "Roti panggang dengan garlic butter dan keju · contoh" =>
      strings.uiGarlicButterAndCheeseToastDemo,
    "Ulasan toko" => strings.uiStoreReviews,
    "Rating contoh, belum diverifikasi." => strings.uiSampleRatingsNotVerified,
    "Belum ada ulasan toko dalam demo offline." =>
      strings.uiNoStoreReviewsInTheOfflineDemo,
    "Tentang toko" => strings.uiAboutStore,
    "Informasi toko ini berasal dari data contoh demo offline." =>
      strings.uiThisStoreInformationComesFromOfflineDemoData,
    "Lihat Keranjang" => strings.uiViewCart,
    "Pembayaran" => strings.uiPayment,
    "Pembayaran belum tersedia" => strings.uiPaymentUnavailable,
    "Layar ini hanya contoh. Tidak ada kode QR, tagihan, transaksi, atau pesanan yang dibuat." =>
      strings.uiThisIsADemoScreenNoQRCodeBillTransactionOrOrderIsCreated,
    "Tutup" => strings.uiClose,
    "Keranjang kosong. Belum ada status pembayaran." =>
      strings.uiCartIsEmptyNoPaymentStatusAvailable,
    "Belum ada tagihan yang perlu diselesaikan." =>
      strings.uiThereIsNoBillToPay,
    "Batas waktu pembayaran" => strings.uiPaymentDeadline,
    "Total pembayaran" => strings.uiTotalPayment,
    "Metode pembayaran" => strings.uiPaymentMethod,
    "Simpan QR" => strings.uiSaveQR,
    "Status pratinjau" => strings.uiPreviewStatus,
    "ID Pesanan" => strings.uiOrderID,
    "QR belum tersedia" => strings.uiQRUnavailable,
    "Lihat contoh pembayaran berhasil" =>
      strings.uiViewExampleSuccessfulPayment,
    "Kembali ke Checkout" => strings.uiBackToCheckout,
    "Lihat contoh pembayaran belum berhasil" =>
      strings.uiViewExampleUnsuccessfulPayment,
    "Checkout" => strings.uiCheckout,
    "Demo offline. Toko, jadwal, profil, harga, dan QRIS hanya contoh. Tidak ada pembayaran atau pesanan dibuat." =>
      strings
          .uiOfflineDemoStoresSchedulesProfilesPricesAndQRISAreExamplesNoPaymen,
    "Keranjang kosong. Tambahkan produk sebelum checkout." =>
      strings.uiYourCartIsEmptyAddProductsBeforeCheckout,
    "Pesanan diambil langsung di toko" => strings.uiPickUpYourOrderAtTheStore,
    "Tidak ada biaya antar, lebih hemat!" => strings.uiNoDeliveryFeeSaveMore,
    "Detail lokasi" => strings.uiLocationDetails,
    "Pengambil pesanan" => strings.uiOrderRecipient,
    "Ubah" => strings.uiChange,
    "Ringkasan pembayaran" => strings.uiPaymentSummary,
    "Ketentuan pengambilan (demo)" => strings.uiPickupTermsDemo,
    "Halaman ini hanya simulasi. Toko, lokasi, dan jadwal adalah contoh. Tidak ada pembayaran, pesanan, atau reservasi dibuat. Ketentuan layanan sebenarnya belum tersedia." =>
      strings
          .uiThisPageIsASimulationStoresLocationsAndSchedulesAreExamplesNoPayme,
    "Saya setuju dengan " => strings.uiIAgreeToThe,
    "ketentuan pengambilan." => strings.uiPickupTerms,
    "Bayar Sekarang" => strings.uiPayNow,
    "Keranjang" => strings.uiCart,
    "Hapus Semua" => strings.uiClearAll,
    "Demo offline. Harga, tambahan, lokasi, dan jadwal adalah contoh. Keranjang hilang saat aplikasi ditutup. Tidak ada stok yang dipesan atau pembayaran dibuat." =>
      strings
          .uiOfflineDemoPricesAddOnsLocationsAndSchedulesAreExamplesTheCartClea,
    "Keranjangmu masih kosong" => strings.uiYourCartIsEmpty,
    "Pilih makanan dari Beranda untuk melihat ringkasan di sini." =>
      strings.uiSelectFoodFromHomeToSeeItHere,
    "Kembali Belanja" => strings.uiContinueShopping,
    "Lokasi toko contoh" => strings.uiSampleStoreLocation,
    "Tambah menu lain" => strings.uiAddMoreFood,
    "Ambil di toko" => strings.uiPickupAtStore,
    "Catatan untuk toko" => strings.uiNotesForStore,
    "Ringkasan pesanan" => strings.uiOrderSummary,
    "Pastikan kamu bisa datang sesuai jadwal. Jadwal aktual belum tersedia dalam demo." =>
      strings
          .uiMakeSureYouCanArriveOnTimeTheActualScheduleIsUnavailableInTheDemo,
    "Lanjut Checkout" => strings.uiContinueToCheckout,
    "Keranjang kosong. Tidak ada contoh pembayaran." =>
      strings.uiCartIsEmptyNoDemoPaymentAvailable,
    "Contoh pembayaran belum berhasil" => strings.uiExampleUnsuccessfulPayment,
    "Belum ada pembayaran yang diproses atau dikonfirmasi. Ini hanya contoh tampilan." =>
      strings.uiNoPaymentHasBeenProcessedOrConfirmedThisIsJustASampleScreen,
    "Status" => strings.uiStatus,
    "Yang bisa kamu lakukan" => strings.uiWhatYouCanDo,
    "Coba Bayar Lagi" => strings.uiTryPayingAgain,
    "Ganti Metode Pembayaran" => strings.uiChangePaymentMethod,
    "Butuh bantuan?" => strings.uiNeedHelp,
    "Rincian pesanan" => strings.uiOrderDetails2,
    "Rincian pesanan contoh" => strings.uiSampleOrderDetails2,
    "Contoh pembayaran berhasil" => strings.uiExampleSuccessfulPayment,
    "Pratinjau tampilan setelah pembayaran.\nBelum ada transaksi atau pesanan yang dibuat." =>
      strings.uiPreviewOfThePostPaymentScreenNoTransactionOrOrderHasBeenCreated,
    "Merchant contoh" => strings.uiSampleMerchant,
    "Jadwal ini bukan konfirmasi pesanan." =>
      strings.uiThisScheduleIsNotAnOrderConfirmation,
    "Lihat contoh pesanan" => strings.uiViewSampleOrders,
    "Pilih metode pembayaran" => strings.uiChoosePaymentMethod,
    "Saat ini hanya QRIS sebagai contoh tampilan. Tidak ada pembayaran atau kode QR yang dibuat." =>
      strings.uiOnlyQRISIsShownAsAnExampleNoPaymentOrQRCodeIsGenerated,
    "Metode contoh yang ditampilkan" => strings.uiSamplePaymentMethod,
    "Gunakan QRIS (contoh)" => strings.uiUseQRISDemo,
    "Password Berhasil Diperbarui!" => strings.uiPasswordUpdated,
    "Silakan masuk kembali menggunakan\npassword baru." =>
      strings.uiPleaseSignInAgainUsingYourNewPassword,
    "Kembali ke Login" => strings.uiBackToLogin,
    "Simulasi lokal. Tidak ada password atau akun yang disimpan." =>
      strings.uiLocalSimulationNoPasswordsOrAccountsAreSaved,
    "Makanan Berkualitas,\nHarga Lebih Bersahabat." =>
      strings.uiQualityFoodFriendlierPrices,
    "Temukan makanan surplus berkualitas dari bisnis terpercaya di sekitarmu sebelum waktu pengambilannya berakhir." =>
      strings
          .uiDiscoverQualitySurplusFoodFromTrustedNearbyBusinessesBeforePickupT,
    "Daftar" => strings.uiSignUp,
    "Sudah punya akun?" => strings.uiAlreadyHaveAnAccount,
    "Login" => strings.uiLogIn,
    "Sudah ingat password?" => strings.uiRememberedYourPassword,
    "Mode demo: tidak ada email atau kode yang dikirim." =>
      strings.uiDemoModeNoEmailOrCodeIsSent,
    "Kirim Kode OTP" => strings.uiSendOTPCode,
    "Lupa Password?" => strings.uiForgotPassword,
    "Tenang, kami bantu pulihkan akunmu." =>
      strings.uiDonTWorryWeLlHelpRecoverYourAccount,
    "Verifikasi" => strings.uiVerify,
    "Mode demo: gunakan kode 5102.\nTidak ada email atau SMS yang dikirim." =>
      strings.uiDemoModeUseCode5102NoEmailOrSMSIsSent,
    "Belum menerima kode?" => strings.uiDidnTReceiveTheCode,
    "Kirim Ulang" => strings.uiResend,
    "Verifikasi Kode OTP" => strings.uiVerifyOTPCode,
    "Daftar dan nikmati makanan lezat\ndengan harga lebih hemat." =>
      strings.uiSignUpAndEnjoyDeliciousFoodAtLowerPrices,
    "Contoh tampilan · belum ada notifikasi nyata." =>
      strings.uiDemoViewNoRealNotificationsYet,
    "Notifikasi" => strings.uiNotifications,
    "Tandai dibaca" => strings.uiMarkAsRead,
    "Kabar terbaru untukmu." => strings.uiYourLatestUpdates,
    "Fitur ini belum tersedia dalam demo offline." =>
      strings.uiThisFeatureIsUnavailableInTheOfflineDemo,
    "Buka profil contoh" => strings.uiOpenDemoProfile,
    "Pilih lokasi" => strings.uiChooseLocation2,
    "Kembali" => strings.uiBack,
    "Cari makanan..." => strings.uiSearchForFood,
    "Hapus pencarian" => strings.uiClearSearch,
    "Filter pencarian" => strings.uiSearchFilters2,
    "Minimum" => strings.uiMinimum,
    "Maksimum" => strings.uiMaximum,
    "Badge contoh; merchant belum diverifikasi" =>
      strings.uiSampleBadgeMerchantNotVerified,
    "Promo QRIS" => strings.uiQRISPromotion,
    "Flash Sale" => strings.uiFlashSale,
    "Dekat dari Lokasimu" => strings.uiNearYourLocation,
    "Temukan makanan lezat di sekitarmu..." =>
      strings.uiFindDeliciousFoodNearYou,
    "Filter makanan" => strings.uiFilterFood,
    "Cari area contoh" => strings.uiSearchSampleAreas,
    "Salin informasi produk" => strings.uiCopyProductInformation,
    "Kurangi jumlah contoh" => strings.uiDecreaseDemoQuantity,
    "Tambah jumlah contoh" => strings.uiIncreaseDemoQuantity,
    "Akun" => strings.uiAccount,
    "Produk dan pesanan" => strings.uiProductsAndOrders,
    "Pembayaran dan pengambilan" => strings.uiPaymentAndPickup,
    "Kembali ke Profil Saya" => strings.uiBackToMyProfile,
    "Ubah foto belum tersedia" => strings.uiChangingPhotosIsUnavailable,
    "Email contoh" => strings.uiSampleEmail,
    "Tambahkan nomor telepon" => strings.uiAddPhoneNumber,
    "Buka Pengaturan" => strings.uiOpenSettings,
    "Makanan" => strings.uiFood,
    "Toko" => strings.uiStores,
    "Tidak ada toko favorit contoh." => strings.uiNoSampleFavoriteStores,
    "Tidak ada makanan favorit contoh." => strings.uiNoSampleFavoriteFoods,
    "Cari pesanan" => strings.uiSearchOrders,
    "Cari nama produk atau toko contoh" =>
      strings.uiSearchSampleProductOrStoreName,
    "Tutup Bantuan Pesanan" => strings.uiCloseOrderHelp,
    "Bagaimana cara mengambil pesanan?" => strings.uiHowDoIPickUpMyOrder,
    "Pesanan belum siap" => strings.uiOrderNotReady,
    "Toko tutup atau sulit ditemukan" => strings.uiStoreClosedOrHardToFind,
    "Pesanan tidak sesuai" => strings.uiIncorrectOrder,
    "Kendala pembayaran" => strings.uiPaymentIssue,
    "Waktu pengambilan" => strings.uiPickupTime,
    "Total contoh" => strings.uiDemoTotal,
    "Buka Bantuan Pesanan" => strings.uiOpenOrderHelp,
    "Lokasi toko" => strings.uiStoreLocation,
    "Batas pickup contoh" => strings.uiDemoPickupDeadline,
    "Subtotal contoh" => strings.uiDemoSubtotal,
    "Bagaimana rasa makanan dan pengalaman pengambilanmu?" =>
      strings.uiHowWasTheFoodAndPickupExperience,
    "Rasa enak" => strings.uiTastyFood,
    "Porsi pas" => strings.uiGoodPortion,
    "Kemasan rapi" => strings.uiNeatPackaging,
    "Toko ramah" => strings.uiFriendlyStore,
    "Opsi bantuan belum tersedia" => strings.uiHelpOptionsUnavailable,
    "Halo! Ada yang bisa kami bantu terkait pesanan contoh?" =>
      strings.uiHelloHowCanWeHelpWithYourSampleOrder,
    "Saya sudah di toko, tetapi pesanan belum tersedia." =>
      strings.uiIMAtTheStoreButMyOrderIsnTReady,
    "Baik, Kak. Bisa ceritakan kondisi di lokasi?" =>
      strings.uiOfCourseCouldYouDescribeWhatSHappeningAtTheStore,
    "Lampiran belum tersedia" => strings.uiAttachmentsUnavailable,
    "Tulis pesan..." => strings.uiWriteAMessage,
    "Emoji belum tersedia" => strings.uiEmojiUnavailable,
    "Kirim pesan contoh" => strings.uiSendSampleMessage,
    "Pesanan Kakak sudah siap diambil, ya" =>
      strings.uiYourOrderIsReadyForPickup,
    "Baik, kak. Pesanan sedang kami siapkan." =>
      strings.uiWeRePreparingYourOrderNow,
    "Terima kasih sudah berbelanja, kak!" =>
      strings.uiThankYouForShoppingWithUs,
    "Siap, kak. Terima kasih!" => strings.uiOkayThankYou,
    "Cari toko atau pesan..." => strings.uiSearchStoresOrMessages,
    "Tulis pesan contoh..." => strings.uiWriteASampleMessage,
    "Tambahkan pesan contoh" => strings.uiAddSampleMessage,
    "Kembali ke daftar toko" => strings.uiBackToStoreList,
    "Filter peta belum tersedia" => strings.uiMapFiltersUnavailable,
    "Lokasi perangkat belum tersedia" => strings.uiDeviceLocationUnavailable,
    "Cari nama toko atau kategori..." => strings.uiSearchStoreNameOrCategory,
    "Filter toko belum tersedia" => strings.uiStoreFiltersUnavailable,
    "jarak belum ada" => strings.uiDistanceUnavailable2,
    "produk contoh" => strings.uiSampleProducts,
    "Jalan kaki" => strings.uiWalking,
    "Motor" => strings.uiMotorcycle,
    "Mobil" => strings.uiCar,
    "Kembali ke peta toko" => strings.uiBackToStoreMap,
    "Salin nama toko" => strings.uiCopyStoreName,
    "Salin kode pengambilan" => strings.uiCopyPickupCode,
    "Kode pengambilan disalin." => strings.uiPickupCodeCopied,
    "Tambah produk contoh ke keranjang" => strings.uiAddSampleProductToCart,
    "Tentang pratinjau pembayaran" => strings.uiAboutThePaymentPreview,
    "Logo QRIS, metode pembayaran contoh" =>
      strings.uiQRISLogoSamplePaymentMethod,
    "Biaya layanan" => strings.uiServiceFee,
    "Saya setuju dengan ketentuan pengambilan demo" =>
      strings.uiIAgreeToTheDemoPickupTerms,
    "Contoh: kemasan dipisah, jangan terlalu manis, dll." =>
      strings.uiExampleSeparatePackagingLessSweetEtc,
    "Biaya layanan (demo)" => strings.uiServiceFeeDemo,
    "Periksa koneksi internet" => strings.uiCheckInternetConnection,
    "Pastikan koneksi stabil sebelum mencoba lagi." =>
      strings.uiMakeSureYourConnectionIsStableBeforeRetrying,
    "Cek riwayat transaksi" => strings.uiCheckTransactionHistory,
    "Periksa aplikasi pembayaranmu sebelum mencoba lagi." =>
      strings.uiCheckYourPaymentAppBeforeTryingAgain,
    "Status pembayaran" => strings.uiPaymentStatus,
    "Waktu pembayaran" => strings.uiPaymentTime,
    "ID pesanan" => strings.uiOrderID2,
    "Logo QRIS" => strings.uiQRISLogo,
    "Lanjut ke sambutan" => strings.uiContinueToWelcome,
    "Logo PanganKita" => strings.uiPanganKitaLogo,
    "Pesanan siap diambil!" => strings.uiOrderReadyForPickup,
    "Soto Kesawan sedang menyiapkan makanan favoritmu." =>
      strings.uiSotoKesawanIsPreparingYourFavoriteFood,
    "Favoritmu lagi diskon!" => strings.uiYourFavoritesAreOnSale,
    "Hemat hingga 60% untuk roti dan camilan pilihan hari ini." =>
      strings.uiSaveUpTo60OnSelectedBreadAndSnacksToday,
    "Pesanan selesai" => strings.uiOrderCompleted,
    "Ada yang enak di dekatmu" => strings.uiSomethingTastyNearYou,
    "Temukan makanan favorit dengan harga yang lebih hemat." =>
      strings.uiFindYourFavoriteFoodAtBetterPrices,
    "Aneka Nasi" => strings.uiRiceDishes,
    "Roti & Pastry" => strings.uiBreadPastries,
    "Kue & Dessert" => strings.uiCakesDesserts,
    "Stok contoh" => strings.uiSampleStock,
    "Aktif" => strings.uiActive,
    "Selesai" => strings.uiCompleted,
    "Dibatalkan" => strings.uiCanceled,
    "Buka Sekarang" => strings.uiOpenNow,
    "Diskon Terbesar" => strings.uiBiggestDiscount,
    "Terdekat" => strings.uiNearest,
    "Rating" => strings.uiRating,
    "Semua toko" => strings.uiAllStores,
    "Diskon" => strings.uiDiscount,
    "Promo" => strings.uiPromotions,
    "Hari ini" => strings.uiToday,
    "Kemarin" => strings.uiYesterday,
    "Selamat Pagi, " => strings.uiGoodMorning,
    "Hemat " => strings.uiSave,
    "vincent@example.com • contoh" => strings.uiVincentExampleComDemo,
    "(Isi 5 pcs)" => strings.uiPackOf52,
    "Selamat datang kembali!" => strings.uiWelcomeBack,
    "Buat Akun Baru" => strings.uiCreateAccount,
    "Buat Password Baru" => strings.uiCreateNewPassword,
    "Temukan makanan favorit dengan\nharga lebih hemat." =>
      strings.uiFindYourFavoriteFoodsAtBetterPrices,
    "Pastikan password mudah diingat\nnamun sulit ditebak." =>
      strings.uiChooseAPasswordThatSEasyToRememberButHardToGuess,
    "Password" => strings.uiPassword,
    "Buat password" => strings.uiCreatePassword,
    "Password baru" => strings.uiNewPassword,
    "Masuk" => strings.uiSignIn,
    "Simpan Password" => strings.uiSavePassword,
    "Belum punya akun?" => strings.uiDonTHaveAnAccount,
    "Konfirmasi password tidak cocok." => strings.uiPasswordsDoNotMatch,
    "Mode demo. Tidak ada autentikasi atau akun server." =>
      strings.uiDemoModeNoAuthenticationOrServerAccount,
    "Konfirmasi password baru" => strings.uiConfirmNewPassword,
    "Konfirmasi password" => strings.uiConfirmPassword,
    "Kolom wajib diisi." => strings.uiThisFieldIsRequired,
    "Masukkan format email yang valid." => strings.uiEnterAValidEmailAddress,
    "Gunakan minimal 8 karakter, termasuk huruf dan angka." =>
      strings.uiUseAtLeast8CharactersIncludingLettersAndNumbers,
    "Kode demo tidak cocok. Gunakan 5102." =>
      strings.uiIncorrectDemoCodeUse5102,
    "Kode demo masih 5102. Tidak ada SMS atau email yang dikirim." =>
      strings.uiTheDemoCodeRemains5102NoSMSOrEmailIsSent,
    "Tampilkan password" => strings.uiShowPassword,
    "Sembunyikan password" => strings.uiHidePassword,
    "Masukkan nama lengkap." => strings.uiEnterYourFullName,
    "Masukkan email yang valid." => strings.uiEnterAValidEmailAddress2,
    "Perubahan contoh belum dapat disimpan ke akun." =>
      strings.uiDemoChangesCannotBeSavedToAnAccount,
    "Produk contoh ditambahkan ke keranjang lokal." =>
      strings.uiSampleProductAddedToLocalCart,
    "Batas jumlah contoh dalam keranjang sudah tercapai." =>
      strings.uiDemoCartQuantityLimitReached,
    "Informasi produk demo disalin." => strings.uiDemoProductInformationCopied,
    "Batas pratinjau 10 item per pilihan. Ubah jumlah di keranjang." =>
      strings.uiDemoLimit10ItemsPerConfigurationChangeTheQuantityInYourCart,
    "Cari makanan atau toko" => strings.uiSearchFoodOrStores,
    "Hapus favorit sementara" => strings.uiRemoveTemporaryFavorite,
    "Favoritkan sementara" => strings.uiTemporarilyFavorite,
    "Tidak ada stok yang dipesan atau pembayaran dibuat." =>
      strings.uiNoInventoryIsReservedOrPaymentCreated,
    "Update pesanan" => strings.uiOrderUpdates,
    "Terima kasih sudah menyelamatkan makanan bersama Soto Kesawan." =>
      strings.uiThankYouForHelpingReduceFoodWasteWithSotoKesawan,
    "Mawar Bakery & Cake sudah menyiapkan pesananmu. Ambil sebelum 20.30, ya." =>
      strings.uiMawarBakeryCakeHasPreparedYourOrderPleaseCollectItBefore2030,
    "Selamat datang di PanganKita" => strings.uiWelcomeToPanganKita,
    "Data contoh" => strings.uiDemoData,
    "Pengaturan" => strings.uiSettings,
    "Tentang PanganKita" => strings.uiAboutPanganKita,
    "Pesan dari toko" => strings.uiMessagesFromStores,
    "Promo & penawaran" => strings.uiPromotionsOffers,
    "Riwayat Pesanan" => strings.uiOrderHistory,
    "Lokasi Saya" => strings.uiMyLocation,
    "Pusat Bantuan" => strings.uiHelpCenter,
    "Keluar" => strings.uiLogOut,
    "Coba kata kunci lain." => strings.uiTryAnotherSearchTerm,
    "Masuk sebagai siapa?" => strings.uiWhoAreYouSigningInAs,
    "Daftar sebagai siapa?" => strings.uiWhichAccountWouldYouLike,
    "Pilih peran yang ingin kamu gunakan." =>
      strings.uiChooseHowYouWantToUseTheApp,
    "Pilih jenis akun yang ingin kamu buat." =>
      strings.uiChooseTheTypeOfAccountToCreate,
    "Ingat pilihan saya di perangkat ini" =>
      strings.uiRememberMyChoiceOnThisDevice,
    "Pembeli" => strings.uiBuyer,
    "Mitra Toko" => strings.uiStorePartner,
    "Cari dan pesan makanan." => strings.uiFindAndOrderFood,
    "Kelola stok dan pesanan." => strings.uiManageStockAndOrders,
    "Kamu bisa berganti peran lewat Profil." =>
      strings.uiSwitchRolesFromYourProfile,
    "Isi detail akun setelah memilih peran." =>
      strings.uiChooseARoleThenEnterYourDetails,
    "Ganti peran" => strings.uiSwitchRoles,
    "Pilih akun" => strings.uiChooseAnAccount,
    "Pilih akun untuk melanjutkan." => strings.uiChooseAnAccountToContinue,
    "Kembali ke pilihan masuk" => strings.uiBackToSignInOptions,
    "Nama toko" => strings.uiStoreName,
    "Kode tidak cocok. Coba lagi." => strings.uiIncorrectCodeTryAgain,
    "Kode verifikasi: 5102" => strings.uiVerificationCode5102,
    "Email sudah digunakan." => strings.uiEmailAlreadyInUse,
    "Tidak ada toko favorit." => strings.uiNoFavoriteStores,
    "Tidak ada makanan favorit." => strings.uiNoFavoriteFoods,
    "Toko favorit" => strings.uiFavoriteStore,
    "Terima kasih sudah menyelamatkan makanan bersama Raihan Bakery & Cake." =>
      strings.uiThankYouForSavingFoodWithRaihanBakeryCake,
    "Privasi" => strings.uiPrivacy,
    "Data di aplikasi" => strings.uiDataInTheApp,
    "Ringkasan penggunaan data" => strings.uiHowYourDataIsUsed,
    "Informasi akun" => strings.uiAccountInformation,
    "Kelola nama, foto, dan nomor telepon melalui Edit Profil." =>
      strings.uiManageYourNamePhotoAndPhoneNumberInEdit,
    "Di perangkat" => strings.uiOnThisDevice,
    "Bahasa dan pilihan peran dapat diingat di perangkat ini." =>
      strings.uiThisDeviceCanRememberYourLanguageAndRole,
    "Keamanan akun" => strings.uiAccountSecurity,
    "Jaga kerahasiaan kata sandi dan kode verifikasi akunmu." =>
      strings.uiKeepYourPasswordAndVerificationCodesPrivate,
    "Ketentuan penggunaan" => strings.uiTermsOfUse,
    "Tentang layanan" => strings.uiAboutTheService,
    "Ringkasan untuk pengguna" => strings.uiSummaryForUsers,
    "Pilih Pembeli atau Mitra Toko sesuai kebutuhanmu." =>
      strings.uiChooseBuyerOrStorePartnerToSuitYourNeeds,
    "Pesanan dan pembayaran" => strings.uiOrdersAndPayments,
    "Periksa jumlah, total, metode pembayaran, dan batas pengambilan sebelum memesan." =>
      strings.uiCheckTheQuantityTotalPaymentMethodAndPickupDeadline,
    "Periksa bahan, alergen, dan petunjuk penyimpanan dari toko sebelum memesan." =>
      strings.uiCheckTheIngredientsAllergensAndStorageInstructionsFromThe,
    "Belum ada notifikasi." => strings.uiNoNotificationsYet,
    "Pesanan sedang disiapkan" => strings.uiOrderBeingPrepared,
    "Kontak toko" => strings.uiStoreContact,
    "Tidak ada pesanan yang perlu disiapkan." => strings.uiNoOrdersToPrepare,
    "Chat pesanan" => strings.uiOrderChat,
    "Masukkan 6 digit kode pengambilan." => strings.uiEnterThe6DigitPickupCode,
    "Kode pengambilan tidak ditemukan." => strings.uiPickupCodeNotFound,
    "Pesanan masih disiapkan." => strings.uiThisOrderIsStillBeingPrepared,
    "Verifikasi pengambilan" => strings.uiVerifyPickup,
    "Verifikasi sebelum makanan diserahkan" =>
      strings.uiVerifyBeforeHandingOverFood,
    "Pindai kode" => strings.uiScanCode,
    "atau masukkan kode dari pembeli" => strings.uiOrEnterTheBuyerSCode,
    "Tidak ada kode yang siap dipindai" => strings.uiNoCodeReadyToScan,
    "Masukkan kode pembeli secara manual." =>
      strings.uiEnterTheBuyerSCodeManually,
    "Periksa kembali keenam digit kode." => strings.uiCheckAllSixDigits,
    "Kode cocok · Pesanan" => strings.uiCodeMatchedOrder,
    "Siap diambil" => strings.uiReadyForPickup,
    "Pembayaran QRIS" => strings.uiQrisPayment,
    "Belum dibayar" => strings.uiUnpaid,
    "Jumlah dan makanan sudah sesuai." => strings.uiTheFoodAndQuantityMatch,
    "Pembayaran sudah diterima." => strings.uiPaymentReceived,
    "Konfirmasi penyerahan" => strings.uiConfirmHandoff,
    "Pengambilan berhasil" => strings.uiPickupSuccessful,
    "diterima" => strings.uiReceivedBy,
    "Waktu konfirmasi" => strings.uiConfirmationTime,
    "Pesanan selesai. Kode pengambilan sudah digunakan." =>
      strings.uiOrderCompleteThePickupCodeHasBeenUsed,
    "Kode ini tidak dapat digunakan kembali." =>
      strings.uiThisCodeCannotBeReused,
    "Periksa status sebelum mencoba lagi." =>
      strings.uiCheckTheStatusBeforeTryingAgain,
    "Menunggu pemeriksaan status" => strings.uiAwaitingStatusCheck,
    "Draf sudah lengkap." => strings.uiDraftDetailsAreComplete,
    "Harga, stok dan informasi makanan sudah benar." =>
      strings.uiThePricesStockAndFoodInformationAreCorrect,
    "Lengkapi petunjuk untuk pelanggan dan kontak silang." =>
      strings.uiCompleteCustomerInstructionsAndCrossContactInformation,
    "Periksa kembali detail penawaran." =>
      strings.uiPleaseCheckTheOfferDetailsAgain,
    "Pisahkan kemasannya, ya." => strings.uiPleasePackSeparately,
    "Pastikan kamu bisa datang sesuai jadwal." =>
      strings.uiMakeSureYouCanArriveOnTime,
    "Ketentuan pengambilan" => strings.uiPickupTermsLabel,
    "Datang ke toko sebelum batas pengambilan dan tunjukkan kode pengambilan di kasir." =>
      strings.uiArriveBeforeThePickupDeadlineAndShowTheCashier,
    "Saya setuju dengan ketentuan pengambilan" =>
      strings.uiIAgreeToThePickupTerms,
    "Pembayaran belum berhasil" => strings.uiPaymentUnsuccessful,
    "Belum ada pembayaran yang diproses atau dikonfirmasi. Silakan coba lagi." =>
      strings.uiPaymentHasNotBeenProcessedOrConfirmedPleaseTry,
    "Pilih metode untuk pesanan ini." =>
      strings.uiChooseAPaymentMethodForThisOrder,
    "Gunakan QRIS" => strings.uiUseQris,
    "Pembayaran QR" => strings.uiQrPayment,
    "Memeriksa pembayaran" => strings.uiCheckingPayment,
    "Rincian pesanan lengkap" => strings.uiOrderDetailsComplete,
    "Pembayaran sedang diperiksa" => strings.uiCheckingPaymentStatus,
    "Menunggu konfirmasi toko" => strings.uiAwaitingStoreConfirmation,
    "Bukti pembayaran" => strings.uiPaymentReceipt,
    "Pembayaran berhasil" => strings.uiPaymentSuccessful,
    "Toko sedang menyiapkan pesananmu." =>
      strings.uiTheStoreIsPreparingYourOrder,
    "Tunjukkan kode pengambilan di kasir." =>
      strings.uiShowTheCashierYourPickupCode,
    "Lihat pesanan" => strings.uiViewOrder,
    "Waktu" => strings.uiTime,
    "Harga per paket" => strings.uiPricePerPack,
    "Tidak ada pesanan yang cocok." => strings.uiNoMatchingOrders,
    "Pesanan aktif" => strings.uiActiveOrders,
    "Cari nama produk atau toko" => strings.uiSearchByProductOrStore,
    "Batalkan pesanan" => strings.uiCancelOrder,
    "Batalkan pesanan?" => strings.uiCancelThisOrder,
    "Tunjukkan kode ini di kasir." => strings.uiShowThisCodeToTheCashier,
    "Batas pickup" => strings.uiPickupDeadline,
    "Waktu pickup" => strings.uiPickupTimeLabel,
    "Subtotal" => strings.uiSubtotal,
    "Ambil sebelum" => strings.uiPickUpBefore,
    "Alasan pembatalan: Jadwal berubah" =>
      strings.uiReasonForCancellationChangeOfPlans,
    "Dibayar" => strings.uiPaid,
    "Lihat status laporan" => strings.uiViewReportStatus,
    "Tunjukkan kode" => strings.uiShowCode,
    "di kasir sebelum" => strings.uiAtTheCounterBefore,
    "Periksa status pesanan atau hubungi toko melalui chat." =>
      strings.uiCheckYourOrderStatusOrMessageTheStore,
    "Periksa alamat pengambilan lalu hubungi toko." =>
      strings.uiCheckThePickupAddressAndContactTheStore,
    "Laporkan masalah dan sertakan rincian pesanan." =>
      strings.uiReportTheIssueAndIncludeYourOrderDetails,
    "Periksa riwayat transaksi sebelum mencoba lagi." =>
      strings.uiCheckYourTransactionHistoryBeforeTryingAgain,
    "26 Oktober 2026" => strings.ui26October2026,
    "14 Desember 2026" => strings.ui14December2026,
    "14 Des 2026 · 19.15 WIB" => strings.ui14Dec20261915Wib,
    "Waktu diambil: 19.48 WIB" => strings.uiCollectedAt1948Wib,
    "Sudah diulas" => strings.uiReviewed,
    "Terima kasih sudah menyelamatkan makanan." =>
      strings.uiThanksForSavingFood,
    "Terpakai" => strings.uiUsed,
    "Ulasan terkirim" => strings.uiReviewSubmitted,
    "Hapus foto" => strings.uiRemovePhoto,
    "Foto siap dilampirkan." => strings.uiPhotoReadyToAttach,
    "Isian sudah lengkap." => strings.uiAllFieldsAreComplete,
    "Foto · Opsional" => strings.uiPhotoOptional,
    "Saya hanya menerima satu dari dua paket." =>
      strings.uiIReceivedOnlyOneOfTheTwoPacks,
    "Tidak ada laporan untuk pesanan ini." => strings.uiNoReportForThisOrder,
    "Konfirmasi penerimaan" => strings.uiConfirmReceipt,
    "Sudah menerima penyelesaian dari toko?" =>
      strings.uiHasTheStoreResolvedYourIssue,
    "Konfirmasi" => strings.uiConfirm,
    "Lampiran" => strings.uiAttachment,
    "Balasan" => strings.uiReply,
    "Batal" => strings.uiCancel,
    "Kirim" => strings.uiSend,
    "Opsi laporan" => strings.uiReportOptions,
    "Permintaan" => strings.uiRequest,
    "1 lampiran" => strings.ui1Attachment,
    "Foto gagal diunggah" => strings.uiPhotoUploadFailed,
    "Kamu dapat melanjutkan tanpa foto." =>
      strings.uiYouCanContinueWithoutAPhoto,
    "Penggantian makanan diterima" => strings.uiReplacementReceived,
    "Konfirmasi pelanggan" => strings.uiCustomerConfirmation,
    "Dikembalikan langsung oleh toko" => strings.uiReturnedDirectlyByTheStore,
    "Maksimal satu foto." => strings.uiUpToOnePhoto,
    "Foto kemasan" => strings.uiPackagePhoto,
    "Tidak punya foto? Balas dengan jumlah paket yang diterima." =>
      strings.uiNoPhotoReplyWithTheNumberOfPacksReceived,
    "Toko meminta foto label atau kemasan produk." =>
      strings.uiTheStoreRequestedAPhotoOfTheLabelOr,
    "Kirim ulang" => strings.uiResendLabel,
    "Kirim tanpa foto" => strings.uiSendWithoutPhoto,
    "Kirim laporan" => strings.uiSubmitReport,
    "Tunggu sebentar." => strings.uiPleaseWait,
    "Periksa isian lalu coba lagi." => strings.uiCheckYourDetailsAndTryAgain,
    "Periksa kembali rincian laporanmu." =>
      strings.uiCheckTheDetailsOfYourReport,
    "Mengirim…" => strings.uiSending,
    "Laporan belum terkirim" => strings.uiReportNotSent,
    "Pengiriman tertunda" => strings.uiPendingSubmission,
    "Lampiran bermasalah" => strings.uiAttachmentIssue,
    "Rincian diperiksa bersama toko." =>
      strings.uiDetailsAreBeingCheckedWithTheStore,
    "Menunggu keputusan toko." => strings.uiAwaitingTheStoreSDecision,
    "paket" => strings.uiPacks,
    "dari" => strings.uiOutOf,
    "bintang" => strings.uiStars,
    "14 Des · 19.55 WIB" => strings.ui14Dec1955Wib,
    "14 Des · 19.57 WIB" => strings.ui14Dec1957Wib,
    "14 Des · 20.05 WIB" => strings.ui14Dec2005Wib,
    "14 Des · 20.18 WIB" => strings.ui14Dec2018Wib,
    "14 Des · 20.20 WIB" => strings.ui14Dec2020Wib,
    "Medan" => strings.foodDemoCity,
    "Alergen" => strings.uiAllergens,
    "Ambil" => strings.uiPickUp,
    "Ambil hari ini" => strings.uiPickUpToday,
    "Ambil hingga" => strings.uiPickUpBy,
    "Area tidak ditemukan." => strings.uiAreaNotFound,
    "Atur ulang" => strings.uiResetFiltersLabel,
    "Bagikan di chat" => strings.uiShareInChat,
    "Bagikan produk" => strings.uiShareProduct,
    "Bahan, alergen & penyimpanan" => strings.uiIngredientsAllergensStorage,
    "Buka profil" => strings.uiOpenProfile,
    "Buka sekarang" => strings.uiOpenNowLabel,
    "Cari area" => strings.uiFindAnArea,
    "Catatan pesanan" => strings.uiOrderNote,
    "Chat toko tidak ditemukan." => strings.uiStoreChatNotFound,
    "Coba kata kunci lain dari makanan yang tersedia." =>
      strings.uiTryADifferentFoodKeyword,
    "Customer Service" => strings.uiCustomerSupport,
    "Detail produk" => strings.uiProductDetails,
    "Draf" => strings.uiDrafts,
    "Emoji" => strings.uiChooseEmoji,
    "Hasil yang sesuai" => strings.uiMatchingResults,
    "Informasi dari toko" => strings.uiInformationFromTheStore,
    "Jarak maksimal" => strings.uiMaximumDistance,
    "Jika tetap didinginkan sesuai petunjuk toko." =>
      strings.uiIfRefrigeratedAsDirectedByTheStore,
    "Jumlah paket" => strings.uiNumberOfPacks,
    "Kembali online untuk menerbitkan penawaran." =>
      strings.uiReconnectToPublishTheOffer,
    "Kirim pesan" => strings.uiSendMessage,
    "Kurangi jumlah" => strings.uiDecreaseQuantity,
    "Lampirkan pesanan" => strings.uiAttachOrder,
    "Lampirkan produk" => strings.uiAttachProduct,
    "Lihat kode pesanan →" => strings.uiViewOrderCode,
    "Lokasi saya" => strings.uiMyLocationLabel,
    "menit" => strings.uiMin,
    "nama@email.com" => strings.uiNameEmailCom,
    "Online" => strings.uiConnected,
    "Opsi penawaran" => strings.uiOfferOptions,
    "Pencarian populer" => strings.uiPopularSearches,
    "Pengambilan tidak ditemukan." => strings.uiPickupNotFound,
    "Pengembalian dana" => strings.uiRefund,
    "Penggantian makanan" => strings.uiFoodReplacement,
    "Pesanan saya" => strings.uiMyOrders,
    "Pesanan tidak ditemukan." => strings.uiOrderNotFound,
    "produk aktif" => strings.uiActiveProducts,
    "QRIS" => strings.uiQrisPaymentLabel,
    "Roti panggang dengan garlic butter dan keju" =>
      strings.uiGarlicButterAndCheeseToast,
    "Rotinya enak dan pengambilannya cepat." =>
      strings.uiGreatBreadAndQuickPickup,
    "Stok habis" => strings.uiSoldOut,
    "Tambah jumlah" => strings.uiIncreaseQuantity,
    "Tambah produk ke keranjang" => strings.uiAddProductToCart,
    "Tanya toko" => strings.uiAskTheStore,
    "Tanya Toko" => strings.uiAskTheShop,
    "Tidak ada percakapan yang cocok." => strings.uiNoMatchingConversations,
    "Tidak ada toko yang cocok." => strings.uiNoMatchingStores,
    "Total" => strings.uiTotalAmount,
    "Tunjukkan kode pesanan di kasir." =>
      strings.uiShowYourOrderCodeAtTheCounter,
    "Ulasan tidak ditemukan." => strings.uiReviewNotFound,
    "Urutkan berdasarkan" => strings.uiSortByLabel,
    "Vincent · 5 bintang" => strings.uiVincent5Stars,
    "Di dekatmu" => strings.uiNearby,
    "Favoritkan" => strings.uiAddToFavorites,
    "Hapus favorit" => strings.uiRemoveFromFavorites,
    "Buka" => strings.uiOpen,
    "Gagal menyalin. Coba lagi." => strings.uiCopyFailedTryAgain,
    "Informasi produk disalin." => strings.uiProductInformationCopied,
    "Nama toko disalin." => strings.uiStoreNameCopied,
    "Produk ditambahkan ke keranjang." => strings.uiProductAddedToCart,
    "Batas jumlah dalam keranjang sudah tercapai." =>
      strings.uiCartQuantityLimitReached,
    "Jumlah melebihi stok yang tersedia." =>
      strings.uiQuantityExceedsAvailableStock,
    "Halo, Kak! Pesananmu sudah siap." => strings.uiHiYourOrderIsReady,
    "Saya sudah tiba." => strings.uiIVeArrived,
    "Tunjukkan kode pesanan ke kasir, ya." =>
      strings.uiPleaseShowYourOrderCodeAtTheCounter,
    "Halo! Ada yang ingin ditanyakan tentang produk ini?" =>
      strings.uiHiAnyQuestionsAboutThisProduct,
    "Terima kasih, Kak. Kami akan memeriksanya." =>
      strings.uiThankYouWeLlCheckOnThat,
    "Apakah croissant ini dibuat di area yang juga digunakan untuk mengolah kacang?" =>
      strings.uiIsThisCroissantPreparedInAnAreaThatAlso,
    "Apakah produk ini dibuat di area yang juga digunakan untuk mengolah kacang?" =>
      strings.uiIsThisProductPreparedInAnAreaThatAlso,
    "Kontak silang mungkin terjadi." => strings.uiCrossContactIsPossible,
    "Gandum, susu, telur" => strings.uiWheatMilkEggs,
    "Dalam kemasan tertutup" => strings.uiInASealedPackage,
    "Ikuti petunjuk pada kemasan toko." =>
      strings.uiFollowTheInstructionsOnTheStoreSPackaging,
    "Halo! Ada yang bisa kami bantu terkait pesananmu?" =>
      strings.uiHiHowCanWeHelpWithYourOrder,
    "Saya sudah di toko, tetapi pesanan belum siap." =>
      strings.uiIMAtTheStoreButTheOrderIsn,
    "produk" => strings.uiProducts,
    "2 produk" => strings.ui2Products,
    "1 produk" => strings.ui1Product,
    "Ambil 19.30–20.30" => strings.uiPickUp19302030,
    "Batas 10 item per pilihan. Ubah jumlah di keranjang." =>
      strings.uiLimitOf10PerSelectionChangeTheQuantityIn,
    "Ayam" => strings.uiChicken,
    "Roti" => strings.uiBread,
    "Soto" => strings.uiSotoSoup,
    "Mawar Coconut Buns (Isi 5 pcs)" => strings.uiMawarCoconutBunsPackOf5,
    "1 paket kurang" => strings.ui1PackMissing,
    "Gandum, susu" => strings.uiWheatMilk,
    "Gandum, telur" => strings.uiWheatEgg,
    "Kedelai" => strings.uiSoy,
    "Tepung terigu, susu, telur, mentega, gula, ragi, krim susu." =>
      strings.uiWheatFlourMilkEggsButterSugarYeastCream,
    "Tepung terigu, susu, telur, mentega, gula, cokelat." =>
      strings.uiWheatFlourMilkEggsButterSugarChocolate,
    "Tepung terigu, kelapa, susu, telur, gula." =>
      strings.uiWheatFlourCoconutMilkEggsSugar,
    "Tepung terigu, bawang putih, keju, mentega." =>
      strings.uiWheatFlourGarlicCheeseButter,
    "Tepung terigu, telur, abon ayam, susu." =>
      strings.uiWheatFlourEggsChickenFlossMilk,
    "Nasi, jeroan, kuah soto, kecap." => strings.uiRiceOffalSotoBrothSoySauce,
    "Ayam, tepung terigu, telur." => strings.uiChickenWheatFlourEggs,
    "Nasi, ayam, daging sapi, santan, kecap." =>
      strings.uiRiceChickenBeefCoconutMilkSoySauce,
    "Bawa dengan tas berpendingin, segera simpan di kulkas." =>
      strings.uiUseACoolerBagAndRefrigeratePromptly,
    "Isian krim susu perlu tetap dingin." =>
      strings.uiKeepTheCreamFillingChilled,
    "Didinginkan (0–4°C)" => strings.uiChilled04C,
    "Roti isi cokelat" => strings.uiChocolateBread,
    "Transfer bank" => strings.uiBankTransfer,
    "Gunakan metode ini" => strings.uiSelectThisPayment,
    "Batalkan" => strings.uiConfirmCancel,
    "Belum ada pesanan aktif" => strings.uiNoActiveOrders,
    "Pesanan yang sedang diproses akan muncul di sini." =>
      strings.uiActiveOrdersHint,
    "Belum ada pesanan yang selesai." => strings.uiNoCompletedOrders,
    "Belum ada percakapan" => strings.uiNoChats,
    "Buka produk lalu pilih Tanya Toko." => strings.uiChatsHint,
    "Semua pesan sudah dibaca." => strings.uiReadAllChats,
    "Cari makanan" => strings.uiFindFood,
    "Pesanan selesai setelah toko memeriksa kode dan menyerahkan pesanan." =>
      strings.uiHandoffHint,
    _ => null,
  };
  if (literal != null) return literal;
  return _translateInterpolated(strings, value);
}

String _translateInterpolated(AppLocalizations strings, String value) {
  final matchuiValueDistanceAndTimeUnavailable =
      _patternuiValueDistanceAndTimeUnavailable.firstMatch(value);
  if (matchuiValueDistanceAndTimeUnavailable != null) {
    final match = matchuiValueDistanceAndTimeUnavailable;
    return strings.uiValueDistanceAndTimeUnavailable(match.group(1) ?? '');
  }
  final matchuiDemoPickupDeadlineValueValue =
      _patternuiDemoPickupDeadlineValueValue.firstMatch(value);
  if (matchuiDemoPickupDeadlineValueValue != null) {
    final match = matchuiDemoPickupDeadlineValueValue;
    return strings.uiDemoPickupDeadlineValueValue(
      match.group(1) ?? '',
      match.group(2) ?? '',
    );
  }
  final matchuiRemoveValueFromDemoFavorites =
      _patternuiRemoveValueFromDemoFavorites.firstMatch(value);
  if (matchuiRemoveValueFromDemoFavorites != null) {
    final match = matchuiRemoveValueFromDemoFavorites;
    return strings.uiRemoveValueFromDemoFavorites(match.group(1) ?? '');
  }
  final matchuiValueSampleFoodItemsFound = _patternuiValueSampleFoodItemsFound
      .firstMatch(value);
  if (matchuiValueSampleFoodItemsFound != null) {
    final match = matchuiValueSampleFoodItemsFound;
    return strings.uiValueSampleFoodItemsFound(match.group(1) ?? '');
  }
  final matchuiSampleProductPhotoFromValue =
      _patternuiSampleProductPhotoFromValue.firstMatch(value);
  if (matchuiSampleProductPhotoFromValue != null) {
    final match = matchuiSampleProductPhotoFromValue;
    return strings.uiSampleProductPhotoFromValue(match.group(1) ?? '');
  }
  final matchuiDemoPickupValueValue = _patternuiDemoPickupValueValue.firstMatch(
    value,
  );
  if (matchuiDemoPickupValueValue != null) {
    final match = matchuiDemoPickupValueValue;
    return strings.uiDemoPickupValueValue(
      match.group(1) ?? '',
      match.group(2) ?? '',
    );
  }
  final matchuiDemoPickupLocationValue = _patternuiDemoPickupLocationValue
      .firstMatch(value);
  if (matchuiDemoPickupLocationValue != null) {
    final match = matchuiDemoPickupLocationValue;
    return strings.uiDemoPickupLocationValue(match.group(1) ?? '');
  }
  final matchuiDemoPickupDeadlineValue = _patternuiDemoPickupDeadlineValue
      .firstMatch(value);
  if (matchuiDemoPickupDeadlineValue != null) {
    final match = matchuiDemoPickupDeadlineValue;
    return strings.uiDemoPickupDeadlineValue(match.group(1) ?? '');
  }
  final matchuiDemoPickupValueValue2 = _patternuiDemoPickupValueValue2
      .firstMatch(value);
  if (matchuiDemoPickupValueValue2 != null) {
    final match = matchuiDemoPickupValueValue2;
    return strings.uiDemoPickupValueValue2(
      match.group(1) ?? '',
      match.group(2) ?? '',
    );
  }
  final matchuiGiveValueStars = _patternuiGiveValueStars.firstMatch(value);
  if (matchuiGiveValueStars != null) {
    final match = matchuiGiveValueStars;
    return strings.uiGiveValueStars(match.group(1) ?? '');
  }
  final matchuiSubtotalValueItems = _patternuiSubtotalValueItems.firstMatch(
    value,
  );
  if (matchuiSubtotalValueItems != null) {
    final match = matchuiSubtotalValueItems;
    return strings.uiSubtotalValueItems(match.group(1) ?? '');
  }
  final matchuiPickUpAtValueDemo = _patternuiPickUpAtValueDemo.firstMatch(
    value,
  );
  if (matchuiPickUpAtValueDemo != null) {
    final match = matchuiPickUpAtValueDemo;
    return strings.uiPickUpAtValueDemo(match.group(1) ?? '');
  }
  final matchuiContinueWithValue = _patternuiContinueWithValue.firstMatch(
    value,
  );
  if (matchuiContinueWithValue != null) {
    final match = matchuiContinueWithValue;
    return strings.uiContinueWithValue(match.group(1) ?? '');
  }
  final matchuiValuePiecesLeft = _patternuiValuePiecesLeft.firstMatch(value);
  if (matchuiValuePiecesLeft != null) {
    final match = matchuiValuePiecesLeft;
    return strings.uiValuePiecesLeft(match.group(1) ?? '');
  }
  final matchuiValueItemsValue = _patternuiValueItemsValue.firstMatch(value);
  if (matchuiValueItemsValue != null) {
    final match = matchuiValueItemsValue;
    return strings.uiValueItemsValue(
      match.group(1) ?? '',
      match.group(2) ?? '',
    );
  }
  final matchuiPickupUntilValue = _patternuiPickupUntilValue.firstMatch(value);
  if (matchuiPickupUntilValue != null) {
    final match = matchuiPickupUntilValue;
    return strings.uiPickupUntilValue(match.group(1) ?? '');
  }
  final matchuiPickupDeadlineValue = _patternuiPickupDeadlineValue.firstMatch(
    value,
  );
  if (matchuiPickupDeadlineValue != null) {
    final match = matchuiPickupDeadlineValue;
    return strings.uiPickupDeadlineValue(match.group(1) ?? '');
  }
  final matchuiDemoQuantityValue = _patternuiDemoQuantityValue.firstMatch(
    value,
  );
  if (matchuiDemoQuantityValue != null) {
    final match = matchuiDemoQuantityValue;
    return strings.uiDemoQuantityValue(match.group(1) ?? '');
  }
  final matchuiValueSampleReviews = _patternuiValueSampleReviews.firstMatch(
    value,
  );
  if (matchuiValueSampleReviews != null) {
    final match = matchuiValueSampleReviews;
    return strings.uiValueSampleReviews(match.group(1) ?? '');
  }
  final matchuiQuantityOfValueValue = _patternuiQuantityOfValueValue.firstMatch(
    value,
  );
  if (matchuiQuantityOfValueValue != null) {
    final match = matchuiQuantityOfValueValue;
    return strings.uiQuantityOfValueValue(
      match.group(1) ?? '',
      match.group(2) ?? '',
    );
  }
  final matchuiValuePortionsLeft = _patternuiValuePortionsLeft.firstMatch(
    value,
  );
  if (matchuiValuePortionsLeft != null) {
    final match = matchuiValuePortionsLeft;
    return strings.uiValuePortionsLeft(match.group(1) ?? '');
  }
  final matchuiValueBoxesLeft2 = _patternuiValueBoxesLeft2.firstMatch(value);
  if (matchuiValueBoxesLeft2 != null) {
    final match = matchuiValueBoxesLeft2;
    return strings.uiValueBoxesLeft2(match.group(1) ?? '');
  }
  final matchuiValueBoxesLeft = _patternuiValueBoxesLeft.firstMatch(value);
  if (matchuiValueBoxesLeft != null) {
    final match = matchuiValueBoxesLeft;
    return strings.uiValueBoxesLeft(match.group(1) ?? '');
  }
  final matchuiValueMinutesLeft = _patternuiValueMinutesLeft.firstMatch(value);
  if (matchuiValueMinutesLeft != null) {
    final match = matchuiValueMinutesLeft;
    return strings.uiValueMinutesLeft(match.group(1) ?? '');
  }
  final matchuiCategoryValue = _patternuiCategoryValue.firstMatch(value);
  if (matchuiCategoryValue != null) {
    final match = matchuiCategoryValue;
    return strings.uiCategoryValue(match.group(1) ?? '');
  }
  final matchuiDecreaseValue = _patternuiDecreaseValue.firstMatch(value);
  if (matchuiDecreaseValue != null) {
    final match = matchuiDecreaseValue;
    return strings.uiDecreaseValue(match.group(1) ?? '');
  }
  final matchuiIncreaseValue = _patternuiIncreaseValue.firstMatch(value);
  if (matchuiIncreaseValue != null) {
    final match = matchuiIncreaseValue;
    return strings.uiIncreaseValue(match.group(1) ?? '');
  }
  final matchuiSaveValue = _patternuiSaveValue.firstMatch(value);
  if (matchuiSaveValue != null) {
    final match = matchuiSaveValue;
    return strings.uiSaveValue(match.group(1) ?? '');
  }
  final matchuiRemoveValue = _patternuiRemoveValue.firstMatch(value);
  if (matchuiRemoveValue != null) {
    final match = matchuiRemoveValue;
    return strings.uiRemoveValue(match.group(1) ?? '');
  }
  final matchuiDigitValue = _patternuiDigitValue.firstMatch(value);
  if (matchuiDigitValue != null) {
    final match = matchuiDigitValue;
    return strings.uiDigitValue(match.group(1) ?? '');
  }
  final matchuiResultsForArg0 = _patternuiResultsForArg0.firstMatch(value);
  if (matchuiResultsForArg0 != null) {
    final match = matchuiResultsForArg0;
    return strings.uiResultsForArg0(match.group(1) ?? '');
  }
  final matchuiShowArg0Offers = _patternuiShowArg0Offers.firstMatch(value);
  if (matchuiShowArg0Offers != null) {
    final match = matchuiShowArg0Offers;
    return strings.uiShowArg0Offers(match.group(1) ?? '');
  }
  final matchuiArg0Offers = _patternuiArg0Offers.firstMatch(value);
  if (matchuiArg0Offers != null) {
    final match = matchuiArg0Offers;
    return strings.uiArg0Offers(match.group(1) ?? '');
  }
  final matchuiArg0PacksLeft = _patternuiArg0PacksLeft.firstMatch(value);
  if (matchuiArg0PacksLeft != null) {
    final match = matchuiArg0PacksLeft;
    return strings.uiArg0PacksLeft(match.group(1) ?? '');
  }
  final matchuiArg0Stores = _patternuiArg0Stores.firstMatch(value);
  if (matchuiArg0Stores != null) {
    final match = matchuiArg0Stores;
    return strings.uiArg0Stores(match.group(1) ?? '');
  }
  final matchuiPickUpArg0 = _patternuiPickUpArg0.firstMatch(value);
  if (matchuiPickUpArg0 != null) {
    final match = matchuiPickUpArg0;
    return strings.uiPickUpArg0(match.group(1) ?? '');
  }
  final matchuiArg0Reviews = _patternuiArg0Reviews.firstMatch(value);
  if (matchuiArg0Reviews != null) {
    final match = matchuiArg0Reviews;
    return strings.uiArg0Reviews(match.group(1) ?? '');
  }
  final matchuiArg0PacksArg1 = _patternuiArg0PacksArg1.firstMatch(value);
  if (matchuiArg0PacksArg1 != null) {
    final match = matchuiArg0PacksArg1;
    return strings.uiArg0PacksArg1(match.group(1) ?? '', match.group(2) ?? '');
  }
  final matchuiPickupLocationArg0 = _patternuiPickupLocationArg0.firstMatch(
    value,
  );
  if (matchuiPickupLocationArg0 != null) {
    final match = matchuiPickupLocationArg0;
    return strings.uiPickupLocationArg0(match.group(1) ?? '');
  }
  final matchuiPickUpByArg0 = _patternuiPickUpByArg0.firstMatch(value);
  if (matchuiPickUpByArg0 != null) {
    final match = matchuiPickUpByArg0;
    return strings.uiPickUpByArg0(match.group(1) ?? '');
  }
  final matchui14DecArg0Wib = _patternui14DecArg0Wib.firstMatch(value);
  if (matchui14DecArg0Wib != null) {
    final match = matchui14DecArg0Wib;
    return strings.ui14DecArg0Wib(match.group(1) ?? '');
  }
  final matchuiDistanceUpTo = _patternuiDistanceUpTo.firstMatch(value);
  if (matchuiDistanceUpTo != null) {
    final match = matchuiDistanceUpTo;
    return strings.uiDistanceUpTo(match.group(1) ?? '');
  }
  return value;
}
