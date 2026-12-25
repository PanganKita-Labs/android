# PanganKita | Full App Walkthrough

<a name="screen-index"></a>
<a name="merchant-and-customer-previews"></a>

**[Consumer journey](#consumer-journey)** · **[Seller journey](#seller-journey)** · [Screenshot catalog](screenshots/README.md)

Start on **Beranda** to [find food](#home-feed) or [check a pickup](#pickup-preview) as a customer. To try the seller tools, scroll down on **Beranda** and tap **Lihat pratinjau untuk toko**. From there you can [create an offer](#create-an-offer) or [check a pickup code](#pickup-verification).

> **Flutter demo** · Stores, listings, orders and pickup codes are examples. The app does not create accounts, reserve stock, charge payments, deliver messages or confirm real pickups. Opening the seller preview leaves account permissions unchanged.

## Consumer journey

| Task | Jump to a screen |
| --- | --- |
| Get started | [Welcome](#welcome) · [Password recovery](#password-recovery) |
| Find food | [Home](#home-feed) · [Results](#search-results) · [Filters](#search-filters) · [No results](#no-search-results) · [Product](#product-details) · [Food information](#food-information) |
| Find a store | [Nearby stores](#nearby-merchant-list) · [Map](#illustrative-merchant-map) · [Directions](#directions-preview) · [Products](#store-detail-products) · [Reviews](#store-reviews-tab) · [About](#store-about-tab) · [Location](#location-selection) |
| Check out | [Cart](#cart) · [Checkout](#checkout) · [Payment method](#payment-method-sheet) · [Status](#payment-status) · [Success](#success-layout-preview) · [Unsuccessful payment](#unsuccessful-payment-layout-preview) |
| Find an order | [Active](#active-order-examples) · [Completed](#completed-order-examples) · [Canceled](#canceled-order-examples) · [Search](#search-order-examples) · [Details](#order-detail) |
| Pick up or get help | [Help](#order-help-sheet) · [Report a problem](#report-a-problem) · [Report status](#report-status) · [Pickup](#pickup-preview) · [Leave a review](#review-form-preview) |
| Stay in touch | [Chat list](#chat-list) · [Chat with a store](#merchant-chat-example) · [Notifications](#notifications) |
| Manage your profile | [Profile](#example-profile) · [Edit](#edit-profile-form) · [Favorites](#favorites-preview) · [Settings](#settings) · [Terms](#terms-status) · [Support](#support-conversation-preview) |

### Onboarding & recovery

#### Welcome

<img src="screenshots/onboarding/welcome-preview.png" alt="Welcome" width="270" />

After the splash screen, tap **Daftar Sekarang** to preview registration or **Masuk** to open the sign-in form. To browse without signing in, tap **Lewati untuk jelajahi toko** to go straight to **Beranda**.

<img src="screenshots/onboarding/sign-in-preview.png" alt="Sign-in form with sample email hint" width="250" />
<img src="screenshots/onboarding/register-preview.png" alt="Registration with password requirements and confirmation" width="250" />

Use example details. The forms validate entries locally. Facebook, Google and Apple buttons show a demo notice. No account is created.

#### Password recovery

<img src="screenshots/onboarding/recovery-preview.png" alt="Password recovery" width="270" />

From Login, choose the password-recovery action. Enter an example email and choose **Kirim Kode OTP** to proceed to the demonstration verification flow.

<img src="screenshots/onboarding/new-password-preview.png" alt="New password simulation" width="270" />

After the example code, enter a matching sample password twice and choose **Selesaikan simulasi**. No email, SMS or password-reset request is sent.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Home & food discovery

#### Home feed

<img src="screenshots/home-page/homepage-widget-render.png" alt="Home feed" width="270" />

On **Beranda**, swipe through the offers and tap **Pesan sekarang** to open the featured food. Search, choose a category or browse nearby stores. Scroll to **Lihat pratinjau untuk toko** for the [seller dashboard](#seller-dashboard).

Inventory, pickup deadlines, ratings, and locations are illustrative.

#### Search results

<img src="screenshots/search/search-results-preview.png" alt="Search results" width="270" />

From Home, submit a food search such as **Roti**. Select a result to open its product detail. Change the query or open **Filter pencarian** to refine local examples.

Search uses a local catalog.

#### Search filters

<img src="screenshots/search/search-filter-preview.png" alt="Search filters" width="270" />

On Search, select the **Filter pencarian** control. Adjust supported category/price and sort options, then select **Tampilkan Hasil**. **Reset** clears local filters.

Actual distance and merchant opening-hours filters are unavailable.

#### No search results

<img src="screenshots/search/search-empty-preview.png" alt="No search results" width="270" />

Search for a term with no matching sample foods, such as **Sushi**. Use **Ubah Pencarian**, **Reset Filter**, or a sample recommendation to recover.

An empty result reflects only the local demonstration catalog.

#### Product details

<img src="screenshots/products/product-detail-widget-render.png" alt="Product details" width="270" />

Tap a food card in Home, Search or a store listing. Check the example pickup deadline. Choose add-ons and quantity to see the total, then tap **Tambah ke keranjang**.

Favorites, stock, ratings and prices are illustrative. Adding to cart does not reserve inventory.

#### Food information

<img src="screenshots/products/food-unknown.png" alt="Food details with no verified allergen information" width="250" />
<img src="screenshots/products/food-example.png" alt="Separate example of seller-provided food information" width="250" />

Open **Informasi makanan** on a product. Check the allergen notice first. The menu offers a separate example with store details, plus [loading](screenshots/products/food-loading.png) and [offline](screenshots/products/food-offline.png) states. The example lists **Batas konsumsi** below pickup. Missing details stay unknown.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Merchants & locations

#### Nearby merchant list

<img src="screenshots/merchants/nearby-stores-preview.png" alt="Nearby merchant list" width="270" />

Tap **Lihat daftar** on the **Peta** tab or open nearby stores from Home. Search example merchants, select a store card to view its details, or press **Lihat Peta**.

The list is not ranked using live geolocation or live merchant data.

#### Illustrative merchant map

<img src="screenshots/merchants/nearby-map-preview.png" alt="Illustrative merchant map" width="270" />

Tap **Peta**, the fourth bottom tab, or choose **Lihat Peta** from nearby stores. Select a sample map marker to inspect a merchant. From the detail sheet choose **Lihat Toko** or **Petunjuk Arah**.

Map markers and distances use example data.

#### Directions preview

<img src="screenshots/merchants/directions-preview.png" alt="Directions preview" width="270" />

From an illustrative merchant map sheet, choose **Petunjuk Arah**. Toggle **Jalan kaki**, **Motor**, or **Mobil**. **Lihat Toko** opens the example merchant.

No real route, ETA, or live external map launch is provided.

#### Store detail products

<img src="screenshots/merchants/store-detail-preview.png" alt="Store detail: products" width="270" />

Select a merchant from the nearby-store list or map. Explore **Produk**, **Ulasan**, and **Tentang** tabs. Product add controls affect only the demo cart.

Merchant information, pickup times and ratings are sample data.

#### Store reviews tab

<img src="screenshots/merchants/store-tab-ulasan.png" alt="Store reviews tab" width="270" />

On Store Detail, select **Ulasan**. View the sample rating and the empty local review state. Switch tabs to continue browsing.

No real customer reviews are fetched.

#### Store about tab

<img src="screenshots/merchants/store-tab-tentang.png" alt="Store about tab" width="270" />

On Store Detail, select **Tentang**. Read example category, pickup address and timing. Use another tab to return to products.

These details do not establish operational store hours or pickup availability.

#### Location selection

<img src="screenshots/location/location-selection-preview.png" alt="Location selection" width="270" />

Tap the area label on Home, or open location selection from the example profile. Choose one of the example Medan areas and confirm to change the Home area for the current session.

The app does not request or use live device location and the area is not persisted.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Cart, checkout & payment previews

#### Cart

<img src="screenshots/cart-checkout/cart-widget-render.png" alt="Cart" width="270" />

Add an item from Product Details or tap the cart button on Home. Modify quantities, remove items, clear the example cart or continue to Checkout.

The cart lasts for this session. It creates no order or reservation.

#### Checkout

<img src="screenshots/cart-checkout/checkout-widget-render.png" alt="Checkout" width="270" />

Continue from a non-empty demo cart. Review line items, amounts and sample pickup details. Select **Ubah** to inspect the payment-method sheet. After acknowledging the demo terms, **Bayar Sekarang** opens the payment-status preview.

No charge, reservation, payment request or actual order is created.

#### Payment-method sheet

<img src="screenshots/cart-checkout/payment-method-selection.png" alt="Payment-method sheet" width="270" />

On Checkout, select **Ubah** next to the illustrative QRIS method. Inspect the QRIS-only example, then choose **Gunakan QRIS (contoh)** to dismiss the sheet.

No payment token, account, or scannable payment request is generated.

#### Payment status

<img src="screenshots/cart-checkout/payment-status-widget-render.png" alt="Payment status" width="270" />

After **Bayar Sekarang**, choose **Berhasil** or **Belum berhasil** to see either sample outcome. Return to checkout or **Beranda** without changing the cart.

The QR code, countdown, transaction ID and payment confirmation are unavailable.

#### Success layout preview

<img src="screenshots/cart-checkout/payment-success-preview.png" alt="Success layout preview" width="270" />

Choose **Berhasil**. Check pickup deadlines above the order details. The receipt icon toggles [fictional payment details](screenshots/cart-checkout/payment-receipt-example.png). Return to Home or open the sample orders.

This is a sample state. A real payment has not succeeded.

#### Unsuccessful payment layout preview

<img src="screenshots/cart-checkout/payment-failed-preview.png" alt="Unsuccessful payment layout preview" width="270" />

Choose **Belum berhasil** to review example next steps or the payment method.

No failed transaction has actually been recorded.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Orders, pickup & reviews

#### Active order examples

<img src="screenshots/orders/active-orders-widget-render.png" alt="Active order examples" width="270" />

Select **Pesanan** in the bottom navigation. Use **Aktif**, **Selesai**, and **Dibatalkan** to switch examples. On an active example, **Detail Pesanan** opens order details and **Chat Toko** opens a sample conversation.

These cards are demonstrations and are not connected to checkout.

#### Completed order examples

<img src="screenshots/orders/completed-orders-widget-render.png" alt="Completed order examples" width="270" />

On Orders, select **Selesai**. Explore the example completed cards and their **Lihat Detail** / **Beri Ulasan** actions when visible.

Completion and pickup times are illustrative. The snapshot may be scrolled below the page title.

#### Canceled order examples

<img src="screenshots/orders/canceled-orders-widget-render.png" alt="Canceled order examples" width="270" />

On Orders, select **Dibatalkan**. Review the cancellation example and use **Cari Menu Lain** to return to discovery.

No cancellation or inventory restoration occurred.

#### Search order examples

<img src="screenshots/orders/order-search-preview.png" alt="Search order examples" width="270" />

On Orders, tap the search icon labelled **Cari pesanan**. Type a sample merchant or product name to filter the local cards across tabs.

Search does not query real order history.

#### Order detail

<img src="screenshots/orders/order-detail-preview.png" alt="Order detail" width="270" />

From an active example, select **Detail Pesanan**. Review the sample product, merchant and timeline and select **Bantuan Pesanan** for offline guidance.

Real order IDs, payments, codes and pickup confirmations are unavailable.

#### Order help sheet

<img src="screenshots/orders/order-help-preview.png" alt="Order help sheet" width="270" />

From Order Detail, select **Bantuan Pesanan** or the help icon. Expand the offline question-and-answer rows. Close the sheet to return.

This is not a live support channel.

#### Report a problem

<img src="screenshots/orders/report-form.png" alt="Example order report with a choice of requested outcome" width="250" />
<img src="screenshots/orders/report-photo-failed.png" alt="Simulated photo failure on the order report" width="250" />

From an active order, open **Detail Pesanan → Laporkan masalah (contoh)**. Use the menu to try [sending](screenshots/orders/report-sending.png), a [failed submission](screenshots/orders/report-failed.png) or a photo failure. The draft lasts until you leave the form. The app uploads no files.

#### Report status

<img src="screenshots/orders/report-status.png" alt="Example report status in order help" width="250" />
<img src="screenshots/orders/report-needs-information.png" alt="Example follow-up asking for more information" width="250" />

In **Bantuan Pesanan**, expand **Pesanan tidak sesuai** and tap **Lihat contoh status laporan**. Use the menu to try a request for more information or a [closed report](screenshots/orders/report-closed.png). These examples are independent of the form.

#### Pickup preview

<img src="screenshots/orders/pickup-preview.png" alt="Pickup preview" width="270" />

On completed-order examples, select **Lihat Detail** to open a pickup illustration. Inspect the placeholder pickup details and use **Beri Ulasan** to open the review form.

No usable pickup code or confirmed pickup exists.

#### Review form preview

<img src="screenshots/orders/review-preview.png" alt="Review form preview" width="270" />

From an example completed order or pickup page, choose **Beri Ulasan**. Adjust rating, tags and draft text. Inspect the photo and submission controls.

The review is not uploaded or saved.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Chat & notifications

#### Chat list

<img src="screenshots/messaging/chat-widget-render.png" alt="Chat list" width="270" />

Select **Chat** from bottom navigation. Search sample conversations and tap a merchant row to enter the example thread.

Conversations, unread counts and timestamps are static examples.

#### Merchant chat example

<img src="screenshots/messaging/merchant-chat-preview.png" alt="Merchant chat example" width="270" />

Select a chat row or choose **Chat Toko** from an active order example. Type messages into the temporary local conversation preview.

Messages are not delivered to a merchant, synced or persisted.

#### Notifications

<img src="screenshots/notifications/notifications-widget-render.png" alt="Notifications" width="270" />

Tap the **Notifikasi** bell in the Home header. Filter example notices, open a card or change its read state locally.

There is no push delivery or persisted notification history.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Profile, settings & support

#### Example profile

<img src="screenshots/profile/profile-preview.png" alt="Example profile" width="270" />

Tap the Home avatar. Choose **Edit Profil**, **Favorit Saya**, **Pengaturan**, **Pusat Bantuan**, or the example area selector.

The profile shows sample identity and account information.

#### Edit profile form

<img src="screenshots/profile/edit-profile-preview.png" alt="Edit profile form" width="270" />

From Profile, choose **Edit Profil**. Inspect and edit the illustrative fields.

Profile changes are not saved to an account.

#### Favorites preview

<img src="screenshots/profile/favorites-preview.png" alt="Favorites preview" width="270" />

From Profile, choose **Favorit Saya**. Switch between sample food and store favorites. Remove local examples if offered.

These are not persisted account favorites.

#### Settings

<img src="screenshots/profile/settings-preview.png" alt="Settings" width="270" />

From Profile, choose **Pengaturan**. The account section links to password recovery and language settings. The notification switches reset when you reopen the screen. Open the terms, privacy or support sections below.

Preferences and notification switches are not saved to an account.

#### Terms status

<img src="screenshots/profile/settings-terms-preview.png" alt="Terms status" width="270" />

From Settings, select **Syarat & Ketentuan**. Read the status of the currently unpublished formal terms and navigate back.

This is not a published legal agreement or a production policy.

#### Support conversation preview

<img src="screenshots/profile/support-preview.png" alt="Support conversation preview" width="270" />

From Profile or Settings, choose **Pusat Bantuan**. Select sample help prompts or compose text in the local support UI.

No message, attachment, or support request is submitted.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

## Seller journey

On **Beranda**, scroll to **Lihat pratinjau untuk toko** and tap it to open **Surplus**. Use Android Back from the dashboard to return to the [consumer home feed](#home-feed).

| Task | Jump to a screen |
| --- | --- |
| Open the store | [Dashboard](#seller-dashboard) · [Pickup hours](#store-setup) · [Results](#store-results) |
| Create an offer | [1. Details](#step-1-offer-details) · [2. Pickup and storage](#step-2-pickup-and-storage) · [3. Ingredients](#step-3-ingredients-and-allergens) · [4. Final review](#step-4-final-offer-review) |
| Manage surplus | [Pause or resume](#manage-sample-merchant-offer) · [Publication preview](#publication-preview) · [Closed offers](#closed-offers) · [Copy a draft](#copy-a-draft) |
| Check other states | [Early draft](#preview-a-draft-from-step-1) · [Loading offers](#loading-offers) · [Offline offers](#offline-offers) · [Empty list](#simulate-an-empty-surplus-list) · [Load failure](#simulate-surplus-load-failure) |
| Prepare orders | [Orders](#store-orders) · [Empty pickup queue](#empty-pickup-queue) · [Camera access](#camera-access) |
| Verify pickup | [Check a code](#pickup-verification) · [Unmatched or uncertain](#code-problems) · [Handoff](#simulated-handoff) · [Used code](#used-pickup-code) |

### Seller dashboard

<img src="screenshots/merchants/surplus-id.png" alt="Surplus dashboard with active offers and a preparation alert" width="270" />

Use **Tambah makanan** to start a draft. Select **Pesanan** or the preparation alert to see [store orders](#store-orders). **Toko** opens pickup settings and **Hasil** opens store results. Some earlier captures omit the top-right menu used for simulations.

### Create an offer

#### Step 1. Offer details

<img src="screenshots/merchants/offer-editor.png" alt="Offer editor for the food, package contents, prices and quantity" width="270" />

From **Surplus → Tambah makanan**, enter the product details, prices and quantity. **Simpan draf** lets you reopen your work in this session. **Tinjau draf contoh** opens an [early read-only preview](#preview-a-draft-from-step-1).

#### Step 2. Pickup and storage

<img src="screenshots/merchants/merchant-offer-timing.png" alt="Preparation time and pickup window" width="250" />
<img src="screenshots/merchants/merchant-offer-timing-instructions.png" alt="Storage choices and optional store instructions" width="250" />

Tap **Lanjut ke waktu & penyimpanan**. Set pickup to end before the store’s example limit. If the [validation message](screenshots/merchants/merchant-offer-timing-validation.png) appears, edit the times or tap the suggestion to apply it. Choose a storage option and try the sample notes. The notes illustrate what a store might enter and provide no safety guidance.

**Simpan draf** keeps both steps together. Continuing leaves the saved draft unchanged.

#### Step 3. Ingredients and allergens

<img src="screenshots/merchants/merchant-offer-ingredients-normal.png" alt="Ingredients and allergen choices" width="250" />
<img src="screenshots/merchants/merchant-offer-ingredients-declaration.png" alt="Optional cross-contact choices in the ingredients form" width="250" />

Tap **Lanjut ke bahan & alergen**. Enter ingredients and select allergens or explicitly choose none. Check **Saya sudah memeriksa isian contoh ini.** These are seller entries and carry no safety guarantee.

**Simpan draf** saves all three sections for this session. **Tinjau penawaran** continues without saving.

#### Step 4. Final offer review

<img src="screenshots/merchants/merchant-offer-ingredients-review.png" alt="Customer card and editable summaries in the final offer review" width="270" />

Check the customer card, remaining stock and the three summaries. Tap **Lihat detail** to [expand all three sections](screenshots/merchants/merchant-offer-review-expanded.png). Choose **Ringkas** to collapse them. In the compact view, tap the pickup time to see preparation time and the store’s limit.

Use **Edit** to revisit a section. Changing the food name, category or package contents clears the previous ingredient answers. Back returns to Step 3 with your entries intact. **Simpan Draf** saves all three sections and returns to Step 3. **Terbitkan Penawaran** stays disabled. The [publication preview](#publication-preview) uses a separate sample offer.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Manage surplus

#### Manage sample merchant offer

<img src="screenshots/merchants/merchant-offer-management-active.png" alt="Active croissant offer with sample stock" width="250" />
<img src="screenshots/merchants/merchant-offer-management-paused.png" alt="Paused offer with the option to resume" width="250" />

In **Surplus → Aktif**, tap **Kelola** on the croissant and choose **Kelola penawaran**. Tap **Jeda penawaran contoh** to open the [confirmation sheet](screenshots/merchants/merchant-offer-management-confirmation.png). Cancel or go back to keep the offer active. Confirm to pause it, then tap **Aktifkan kembali contoh** to resume. The pause lasts across tabs until you leave the seller preview.

#### Publication preview

<img src="screenshots/merchants/merchant-offer-published.png" alt="Simulated publication with a sample quantity and customer preview" width="270" />

From **Kelola penawaran**, choose **Simulasi penawaran terbit**. Change the local quantity or inspect the customer view. This publishes nothing and sends no message.

#### Closed offers

<img src="screenshots/merchants/surplus-closed-offers.png" alt="Closed offers showing sold-out bread and an expired croissant pickup window" width="270" />

Open **Ditutup** to compare sold-out bread with a croissant whose pickup window has ended. Use the order shortcut to see the store queue. To see how an active offer would look after publication, open the [publication preview](#publication-preview).

#### Copy a draft

<img src="screenshots/merchants/merchant-copy-draft-widget-render.png" alt="Copy of a closed offer awaiting a new quantity and pickup schedule" width="270" />

Choose **Tawarkan roti lagi** or **Tawarkan lagi**. The copied name and prices stay fixed. Enter a new quantity and schedule. **Simpan draf** keeps a separate copy for each item during the session. **Periksa draf** checks the entries without publishing.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Preview a draft from Step 1

<img src="screenshots/merchants/merchant-offer-review-widget-render.png" alt="Read-only preview of a partially completed draft" width="270" />

From **Home → Lihat pratinjau untuk toko → Tambah makanan**, fill the editor fields and tap **Tinjau draf contoh**. This early preview is read-only. It shows the current offer and any matching timing, storage and ingredient entries. Missing values stay unavailable. **Kembali ke draf** returns to your form without saving. For [Step 4](#step-4-final-offer-review), continue through timing and ingredients.

### Loading offers

<img src="screenshots/merchants/surplus-loading.png" alt="Progress bar and three placeholder rows while sample offers load" width="270" />

On **Kelola surplus**, open **Opsi pratinjau toko → Simulasi memuat penawaran**. Wait four seconds to return to **Aktif**, or use Back to cancel and return to the previous tab.

### Offline offers

<img src="screenshots/merchants/surplus-offline.png" alt="Two offline sample offers with last known quantities, locked stock and a retry button" width="270" />

On **Kelola surplus**, open **Opsi pratinjau toko → Simulasi offline**. **Coba lagi** simulates a retry. **Buat draf offline** opens an empty editor. Only an explicit save replaces the session draft. Nothing is uploaded.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Simulate an empty Surplus list

<img src="screenshots/merchants/surplus-empty-widget-render.png" alt="Empty active list with an action to add food" width="270" />

On **Kelola surplus**, open **Opsi pratinjau toko** at the top right and choose **Simulasi surplus kosong**. **Tambah makanan** opens a blank editor. Going back keeps the previous draft. Only **Simpan draf** replaces it. The sample listings, stock and orders stay unchanged.

### Simulate Surplus load failure

<img src="screenshots/merchants/surplus-load-failure-widget-render.png" alt="Failed Surplus preview with retry and saved draft actions" width="270" />

On **Kelola surplus**, open **Opsi pratinjau toko → Simulasi gagal memuat**. **Coba lagi** returns to **Aktif** after a local retry. Back cancels the retry and restores the previous tab. **Buka draf tersimpan** can reopen a draft saved in this session. The support simulation contacts no one.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Store orders

<img src="screenshots/orders/merchant-orders-id.png" alt="Seller order queue with preparation and pickup tabs" width="270" />

Open **Pesanan** from the dashboard or tap the preparation alert. Use **Surplus** to return. These sample orders are independent of the consumer checkout.

#### Empty pickup queue

<img src="screenshots/merchants/merchant-pickup-queue-empty.png" alt="Empty ready-for-pickup tab with shortcuts to completed orders and Surplus" width="270" />

Choose **Siap Diambil**. Tap **Lihat pesanan selesai** to see completed orders or **Kelola penawaran** to return to **Surplus**. Use **Cek kode** in **Pesanan** for manual entry or the QR preview.

#### Camera access

<img src="screenshots/merchants/merchant-pickup-verification-camera.png" alt="QR preview with a manual entry option" width="250" />
<img src="screenshots/merchants/merchant-pickup-permission-denied.png" alt="Manual entry remains available after simulated camera permission denial" width="250" />

Choose **Cek kode → Pratinjau pindai QR → Simulasikan izin ditolak**. **Buka pengaturan** explains the simulation. The app never opens the camera or changes system settings.

### Pickup verification

<img src="screenshots/merchants/merchant-pickup-verification.png" alt="Matching pickup order with both handoff checks selected" width="270" />

Open **Pesanan → Cek kode**. Enter exactly six digits. Use `000000` for a [matching order](#simulated-handoff) or try one of the cases below.

#### Code problems

<img src="screenshots/merchants/merchant-pickup-verification-mismatch.png" alt="Correction hint for an unknown pickup code" width="250" />
<img src="screenshots/merchants/merchant-pickup-verification-uncertain.png" alt="Uncertain pickup status blocks handoff" width="250" />

Try `483291` for an unknown code or `000001` for an uncertain status. Neither permits a handoff.

#### Simulated handoff

<img src="screenshots/merchants/merchant-pickup-verification-completion.png" alt="Completion screen for the simulated pickup" width="270" />

Enter `000000` and tap **Periksa kode**. Tick both checks and tap **Simulasikan penyerahan**. The example queue and stock stay unchanged.

#### Used pickup code

<img src="screenshots/merchants/merchant-pickup-verification-used.png" alt="Already-used code with the sample customer, pickup time and product card" width="270" />

After the simulated handoff, choose **Lihat rincian → Periksa kode lain**. Enter `000000` again during the same visit. **Kode sudah digunakan** shows the sample customer and pickup time. Tap the product for order details.

**Bersihkan** clears the field. **Pindai QR** opens the camera fallback. Neither permits a second handoff during this visit.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Store setup

<img src="screenshots/merchants/merchant-store-setup-preview.png" alt="Store pickup hours and editable pickup instructions" width="270" />

Tap **Toko** from **Surplus** or **Pesanan**, or use the storefront icon on the dashboard. Edit the example pickup hours and instructions. Tap **Simpan dan lanjutkan**. You can reopen the settings across tabs until you leave the seller preview. No account changes are saved.

### Store results

<img src="screenshots/merchants/merchant-results-empty.png" alt="Store results without available metrics" width="250" />
<img src="screenshots/merchants/merchant-results-week.png" alt="Illustrative weekly results with daily bars" width="250" />

Open **Hasil** from **Surplus** or **Pesanan**. Choose **Kustom** and select a [custom date range](screenshots/merchants/merchant-results-custom.png). Default and custom results are unavailable. **Minggu** shows sample figures. **Tinjau penawaran** returns to **Surplus**.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

---

**About these screenshots**

The [screenshot catalog](screenshots/README.md) includes Android emulator captures and Flutter widget renders, including large-text examples. Device insets vary. Some captures start on a test route. They illustrate the demo and do not establish backend behavior or device coverage.

When a screen changes, refresh the affected image and update this guide and the catalog. See the [repository README](../README.md) and [Flutter app guide](../app/README.md) for setup and checks.
