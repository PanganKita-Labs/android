# PanganKita | Full App Walkthrough

<a name="screen-index"></a>
<a name="merchant-and-customer-previews"></a>

**[Consumer journey](#consumer-journey)** · **[Seller journey](#seller-journey)** · [Screenshot catalog](screenshots/README.md)

Start on **Beranda** to [find food](#home-feed). To follow one order from checkout to collection, use the Vincent demo profile and [switch roles](#seller-journey) in the same session. You can also [try a ready-made pickup](#pickup-verification).

> **Flutter demo** · The app shares example orders and stock between buyer and seller screens on this device. Payments, messages and pickups stay local. Use fictional details throughout.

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

Tap **Daftar Sekarang** to choose **Pembeli** or **Mitra Toko** before registration. Choose **Masuk** for an existing demo profile or **Lewati untuk jelajahi toko** to browse immediately.

<img src="screenshots/onboarding/choose-role.png" alt="Registration role choices for buyers and stores" width="250" />

<img src="screenshots/onboarding/sign-in-preview.png" alt="Sign-in form with sample email hint" width="250" />
<img src="screenshots/onboarding/register-preview.png" alt="Registration with password requirements and confirmation" width="250" />

The Facebook, Google and Apple buttons open a local [account picker](screenshots/onboarding/account-picker.png). Choose Vincent to try both roles. No provider credentials are requested. During registration the buyer confirms an area and the seller proceeds to store setup.

#### Password recovery

<img src="screenshots/onboarding/recovery-preview.png" alt="Password recovery" width="270" />

On **Masuk**, tap **Lupa kata sandi?** and enter an example email. Choose **Kirim Kode OTP**.

<img src="screenshots/onboarding/new-password-preview.png" alt="New password simulation" width="270" />

Enter the demo code `5102`, type matching passwords and tap **Simpan kata sandi**. The demo sends no email or SMS.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Home & food discovery

#### Home feed

<img src="screenshots/home-page/empty-cart-home.png" alt="Home with an empty cart and outlined Beranda icon" width="250" />
<img src="screenshots/home-page/homepage-widget-render.png" alt="The same Home header with two packages in the cart" width="250" />

Swipe through featured offers on **Beranda**. Tap **Pesan Sekarang** or browse by category. The cart badge counts packages and disappears when the cart is empty. The bell opens notifications.

Inventory, pickup deadlines, ratings, and locations are illustrative.

#### Search results

<img src="screenshots/search/search-results-preview.png" alt="Search results" width="270" />

From Home, submit a food search such as **Roti**. Select a result to open its product detail. Change the query or open **Filter pencarian** to refine local examples.

Search uses a local catalog.

#### Search filters

<img src="screenshots/search/search-filter-preview.png" alt="Search filters" width="270" />

Tap the filter icon. Set **Jarak maksimal**, toggle **Buka sekarang**, choose a sort order or expand **Rentang harga (Rp)**. Tap **Tampilkan 3 penawaran** to apply the example selection. The count changes as you filter.

**Atur ulang** clears the filters. Distances and hours use local examples.

#### No search results

<img src="screenshots/search/search-empty-preview.png" alt="No search results" width="270" />

Search for **Sushi**. Choose **Ubah Pencarian** or tap a suggested product. If filters hide the matches, use **Reset Filter**.

An empty result reflects only the local demonstration catalog.

#### Product details

<img src="screenshots/products/product-detail-widget-render.png" alt="Rendang meal with the quantity selector and optional extras" width="250" />
<img src="screenshots/products/per-package-addons.png" alt="Two packages with chili powder on the first and extra cheese on the second" width="250" />

**Jumlah paket** sets the number of meals. Choose two to configure each separately. Here **Paket 1** has chili powder and **Paket 2** has extra cheese. Two meals at Rp26.700 plus Rp7.000 and Rp10.000 bring the total to **Rp70.400**. Tap **Tambah ke keranjang**.

Favorites, stock, ratings and prices are illustrative. Adding to cart does not reserve inventory.

#### Food information

<img src="screenshots/products/food-buns.png" alt="Mawar Coconut Buns with store details, ingredients and allergens" width="250" />
<img src="screenshots/products/food-example.png" alt="Rendang meal with its own pickup and storage information" width="250" />

Open **Informasi makanan** to see the selected listing’s allergen notice, preparation time, pickup window, **Batas konsumsi**, ingredients and handling details. **Tanya Toko** opens an editable chat draft. The screenshots show illustrative seller entries.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Merchants & locations

#### Nearby merchant list

<img src="screenshots/merchants/nearby-stores-preview.png" alt="Nearby merchant list" width="270" />

Tap **Lihat daftar** from **Peta**, or open nearby stores from Home. Switch between **Terdekat**, **Buka Sekarang** and **Diskon Terbesar**. Tap a store or choose **Lihat Peta**.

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

Select **Ulasan** for the example rating and comments. The Mawar Bakery & Cake capture shows Vincent’s five-star review.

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

For the checkout example, add **two Mawar Coconut Buns** at Rp32.000 each. Select the store, adjust the quantity or use the [red bin](screenshots/cart-checkout/cart-delete-icon-red.png) to remove a line. Tap **Lanjut Checkout**.

The cart belongs to the current demo profile. Adding items alone leaves stock unchanged.

#### Checkout

<img src="screenshots/cart-checkout/checkout-widget-render.png" alt="Checkout for two packages from Mawar Bakery and Cake" width="250" />
<img src="screenshots/cart-checkout/checkout-confirm.png" alt="Pickup terms checked and the Rp64.000 payment action enabled" width="250" />

Review the pickup location, person collecting, items and total. Use **Ubah** beside the payment method. Scroll to the pickup terms, check the box and tap **Bayar Sekarang**.

The example total is **Rp64.000**. The demo never charges a payment account.

#### Payment-method sheet

<img src="screenshots/cart-checkout/payment-method-selection.png" alt="Payment-method sheet" width="270" />

Select **QRIS**, **OVO**, **DANA** or **Transfer bank**, then tap **Gunakan metode ini**. Dismissing the sheet keeps your previous choice.

No payment token, account, or scannable payment request is generated.

#### Payment status

<img src="screenshots/cart-checkout/payment-status-widget-render.png" alt="Payment status" width="270" />

Tap **Periksa status** to complete a valid local checkout. Long-press the same button to preview the unsuccessful path.

Success creates a local order, updates available stock and removes the purchased lines from the cart.

#### Success layout preview

<img src="screenshots/cart-checkout/payment-success-preview.png" alt="Success layout preview" width="270" />

Tap the receipt icon to inspect [Bukti pembayaran](screenshots/cart-checkout/payment-receipt-example.png). **Lihat pesanan** opens Orders. This example created **PK-029** for two packages at Mawar Bakery & Cake.

Follow [PK-029 through pickup](#follow-one-order-across-roles). Later orders get their own numbers and codes.

#### Unsuccessful payment layout preview

<img src="screenshots/cart-checkout/payment-failed-preview.png" alt="Unsuccessful payment layout preview" width="270" />

Choose **Coba Bayar Lagi** to retry or **Ganti Metode Pembayaran** to review the method.

A declined attempt leaves the basket available for another try.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Orders, pickup & reviews

#### Active order examples

<img src="screenshots/orders/active-orders-widget-render.png" alt="Active order examples" width="270" />

Open **Pesanan → Aktif**. A green **Siap diambil** badge means the code is available. Tap the copy icon on the ticket, **Chat Toko** for the conversation or **Detail Pesanan** for pickup details.

The [full cards](screenshots/orders/active-orders-card-redesign.png) show a ready order and a second order still marked **Disiapkan**. This screen includes existing examples as well as orders placed during the session.

#### Completed order examples

<img src="screenshots/orders/completed-orders-widget-render.png" alt="Completed order examples" width="270" />

On Orders, select **Selesai**. Explore the example completed cards and their **Lihat Detail** / **Beri Ulasan** actions when visible.

The illustrated completed order is Roti Abon Ayam from Raihan Bakery & Cake.

#### Canceled order examples

<img src="screenshots/orders/canceled-orders-widget-render.png" alt="Canceled order examples" width="270" />

Open **Dibatalkan** for the red status badge and neutral reason panel. **Cari Menu Lain** returns to discovery.

Canceling a preparing order restores its stock in the demo. [Compare the history after cancellation](screenshots/orders/canceled-order-reason-neutral.png).

#### Search order examples

<img src="screenshots/orders/order-search-preview.png" alt="Search order examples" width="270" />

On Orders, tap the search icon labelled **Cari pesanan**. Type a sample merchant or product name to filter the local cards across tabs.

Search does not query real order history.

#### Order detail

<img src="screenshots/orders/order-detail-preview.png" alt="Order detail" width="270" />

The sample order **MWR-028** has two packages, a QRIS mark and the same Rp64.000 total as its active card.

Real order IDs, payments, codes and pickup confirmations are unavailable.

#### Order help sheet

<img src="screenshots/orders/order-help-preview.png" alt="Order help sheet" width="270" />

From Order Detail, select **Bantuan Pesanan** or the help icon. Expand the offline question-and-answer rows. Close the sheet to return.

This is not a live support channel.

#### Report a problem

<img src="screenshots/orders/report-form.png" alt="Report form for two packages in order MWR-028" width="250" />
<img src="screenshots/orders/report-photo-delete-soft-red.png" alt="Attached example photo with its soft red delete control" width="250" />

Open **Detail Pesanan → Laporkan masalah**. Choose a problem, describe it, optionally add the sample photo and select a resolution. Tap **Periksa isian**, then **Kirim laporan**. This creates a report for that order in the local session.

Under **Opsi laporan**, choose **Pengiriman tertunda** to see [sending](screenshots/orders/report-sending.png) and [retry](screenshots/orders/report-failed.png), or **Lampiran bermasalah** for a [failed attachment](screenshots/orders/report-photo-failed.png). The demo uploads no files.

#### Report status

<img src="screenshots/orders/report-status.png" alt="Example report status in order help" width="250" />
<img src="screenshots/orders/report-needs-information.png" alt="Example follow-up asking for more information" width="250" />

The submitted report opens **Status laporan**. Use **Opsi laporan → Perlu informasi tambahan** to try a follow-up. **Konfirmasi penerimaan → Konfirmasi** shows the [closed report](screenshots/orders/report-closed.png). These screens simulate resolution without transferring funds.

#### Pickup preview

<img src="screenshots/orders/pickup-preview.png" alt="Pickup preview" width="270" />

Choose **Lihat Detail** under **Selesai** to see collection time, total and a used pickup code. **Beri Ulasan** opens the review form.

The demo rejects a second handoff with the same code.

#### Review form preview

<img src="screenshots/orders/review-preview.png" alt="Review form preview" width="270" />

From an example completed order or pickup page, choose **Beri Ulasan**. Adjust rating, tags and draft text. Inspect the photo and submission controls.

A rating enables submission for an eligible completed order. The review stays in the local session.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Chat & notifications

#### Chat list

<img src="screenshots/messaging/chat-widget-render.png" alt="Chat list" width="270" />

Select **Chat** from bottom navigation. Search sample conversations and tap a merchant row to enter the example thread.

Opening a conversation updates its unread state for that demo profile.

#### Merchant chat example

<img src="screenshots/messaging/merchant-chat-preview.png" alt="Merchant chat example" width="270" />

Select a chat row or choose **Chat Toko** from an active order example. Type messages into the temporary local conversation preview.

The app keeps chat history in the current session. It sends nothing to a real merchant.

#### Notifications

<img src="screenshots/notifications/notifications-widget-render.png" alt="Notifications" width="270" />

Tap the **Notifikasi** bell in the Home header. Filter example notices, open a card or change its read state locally.

There is no push delivery or persisted notification history.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

### Profile, settings & support

#### Example profile

<img src="screenshots/profile/profile-preview.png" alt="Example profile" width="270" />

Tap the Home avatar to open **Profil Saya**. Vincent’s profile includes **Ganti peran** for [switching to the store](#seller-journey).

The profile shows sample identity and account information.

#### Edit profile form

<img src="screenshots/profile/edit-profile-preview.png" alt="Edit profile form" width="270" />

From Profile, choose **Edit Profil**. Inspect and edit the illustrative fields.

Saved edits update the current demo profile for this session.

#### Favorites preview

<img src="screenshots/profile/favorites-preview.png" alt="Favorites preview" width="270" />

From Profile, choose **Favorit Saya**. Switch between sample food and store favorites. Remove local examples if offered.

Favorite selections belong to the current local profile.

#### Settings

<img src="screenshots/profile/settings-preview.png" alt="Settings" width="270" />

Choose **Pengaturan** for password recovery, language and notification switches. Open **Syarat & Ketentuan**, **Kebijakan Privasi** or support below.

The app can remember language and notification preferences on this device.

#### Terms status

<img src="screenshots/profile/settings-terms-preview.png" alt="Terms status" width="270" />

Tap **Syarat & Ketentuan** to read the in-app summary of accounts, orders, payments and food information.

This summary describes the demo.

#### Support conversation preview

<img src="screenshots/profile/support-preview.png" alt="Support conversation preview" width="270" />

From Profile or Settings, choose **Pusat Bantuan**. Select sample help prompts or compose text in the local support UI.

No message, attachment, or support request is submitted.

[Consumer index](#consumer-journey) · [Seller index](#seller-journey)

---

## Seller journey

With Vincent’s demo profile, tap the avatar on **Beranda**, then **Profil Saya → Ganti peran → Mitra Toko**. To return to the [buyer home feed](#home-feed), open **Opsi toko → Ganti peran → Pembeli**. Keep the app open between switches.

<img src="screenshots/onboarding/switch-role.png" alt="Role picker for switching between buyer and store views" width="250" />

| Task | Jump to a screen |
| --- | --- |
| Open the store | [Dashboard](#seller-dashboard) · [Pickup hours](#store-setup) · [Results](#store-results) |
| Create an offer | [1. Details](#step-1-offer-details) · [2. Pickup and storage](#step-2-pickup-and-storage) · [3. Ingredients](#step-3-ingredients-and-allergens) · [4. Final review](#step-4-final-offer-review) |
| Manage surplus | [Pause or resume](#manage-sample-merchant-offer) · [Publication preview](#publication-preview) · [Closed offers](#closed-offers) · [Copy a draft](#copy-a-draft) |
| Check other states | [Early draft](#preview-a-draft-from-step-1) · [Loading offers](#loading-offers) · [Offline offers](#offline-offers) · [Empty list](#simulate-an-empty-surplus-list) · [Load failure](#simulate-surplus-load-failure) |
| Prepare orders | [Orders](#store-orders) · [Empty pickup queue](#empty-pickup-queue) · [Camera access](#camera-access) |
| Verify pickup | [Check a code](#pickup-verification) · [Unmatched or uncertain](#code-problems) · [Handoff](#simulated-handoff) · [Used code](#used-pickup-code) |

### Follow one order across roles

Start with the [paid order](#success-layout-preview) for two packages of Mawar Coconut Buns at Rp32.000 each. In this session the first checkout produced **PK-029** for **Rp64.000** via QRIS. Use the reference on your own receipt if it differs.

1. As **Mitra Toko**, open **Pesanan → Disiapkan** and scroll to **PK-029**. Tap **Tandai siap diambil** and check **Siap Diambil**.

<img src="screenshots/merchants/checkout-in-queue.png" alt="PK-029 in the preparation queue" width="250" />
<img src="screenshots/merchants/checkout-ready.png" alt="PK-029 ready for pickup" width="250" />

2. Switch to **Pembeli** and open **Pesanan → Aktif**. Read the code on the ticket. Switch back to **Mitra Toko**, open the ready order and tap **Cek kode**. Enter `580029` for this example and tap **Periksa kode**.

<img src="screenshots/orders/checkout-code.png" alt="Buyer ticket with pickup code 580 029" width="250" />
<img src="screenshots/merchants/checkout-verify.png" alt="Merchant checking the two packages for PK-029" width="250" />

3. Tick both checks and tap **Konfirmasi penyerahan**. Switch back to **Pembeli → Pesanan → Selesai** to find the completed order.

<img src="screenshots/merchants/checkout-collected.png" alt="Store confirmation of collection" width="250" />
<img src="screenshots/orders/checkout-completed.png" alt="Completed PK-029 in the buyer order history" width="250" />

The demo queue header says **Toko Roti Sore** while the receipt names **Mawar Bakery & Cake**. Follow the order reference across screens. The examples below start from separate demo sessions.

### Seller dashboard

<img src="screenshots/merchants/surplus-id.png" alt="Surplus dashboard with active offers and a preparation alert" width="270" />

Use **Tambah makanan** to start a draft. **Pesanan** opens [store orders](#store-orders), **Toko** opens pickup settings and **Hasil** opens store results. The three-dot menu opens **Opsi toko**.

### Create an offer

#### Step 1. Offer details

<img src="screenshots/merchants/offer-editor.png" alt="Offer editor for the food, package contents, prices and quantity" width="270" />

From **Surplus → Tambah makanan**, enter the product details, prices and quantity. **Simpan draf** lets you reopen your work in this session. **Tinjau draf** opens an [early read-only preview](#preview-a-draft-from-step-1).

#### Step 2. Pickup and storage

<img src="screenshots/merchants/merchant-offer-timing.png" alt="Preparation time and pickup window" width="250" />
<img src="screenshots/merchants/merchant-offer-timing-instructions.png" alt="Storage choices and optional store instructions" width="250" />

Tap **Lanjut ke waktu & penyimpanan**. Set pickup to end before the store’s example limit. If the [validation message](screenshots/merchants/merchant-offer-timing-validation.png) appears, edit the times or tap the suggestion to apply it. Choose a storage option and try the sample notes. The notes illustrate what a store might enter and provide no safety guidance.

**Simpan draf** keeps both steps together. Continuing leaves the saved draft unchanged.

#### Step 3. Ingredients and allergens

<img src="screenshots/merchants/merchant-offer-ingredients-normal.png" alt="Ingredients and allergen choices" width="250" />
<img src="screenshots/merchants/merchant-offer-ingredients-declaration.png" alt="Optional cross-contact choices in the ingredients form" width="250" />

Tap **Lanjut ke bahan & alergen**. Enter the ingredients, select allergens or explicitly choose none, and choose a cross-contact option. Add the customer note and check **Saya sudah memeriksa informasi ini.** The information comes from the seller.

**Simpan draf** saves all three sections for this session. **Tinjau penawaran** continues without saving.

#### Step 4. Final offer review

<img src="screenshots/merchants/merchant-offer-ingredients-review.png" alt="Customer card and editable summaries in the final offer review" width="270" />

Review the customer card, stock and [expanded sections](screenshots/merchants/merchant-offer-review-expanded.png). Scroll to **Ringkas** to see the compact view above. **Lihat detail** expands the sections again.

Use **Edit** or **Kembali ke draf** to revise the offer. Once the required entries are complete, check **Harga, stok dan informasi makanan sudah benar.** Tap **Terbitkan penawaran** to add the offer to the local buyer catalog and open the [published offer](#publication-preview).

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Manage surplus

#### Manage sample merchant offer

<img src="screenshots/merchants/merchant-offer-management-active.png" alt="Active croissant offer with sample stock" width="250" />
<img src="screenshots/merchants/merchant-offer-management-paused.png" alt="Paused offer with the option to resume" width="250" />

In **Surplus → Aktif**, tap **Kelola** on the croissant and choose **Kelola penawaran → Jeda penawaran**. In the [confirmation sheet](screenshots/merchants/merchant-offer-management-confirmation.png), cancel to keep selling or confirm to pause. **Aktifkan kembali** resumes the offer.

#### Publication preview

<img src="screenshots/merchants/merchant-offer-published.png" alt="Simulated publication with a sample quantity and customer preview" width="270" />

After [Step 4](#step-4-final-offer-review), use the quantity controls to adjust stock. **Ubah penawaran** opens the editor and **Lihat tampilan pembeli** shows the buyer view. Publication stays within this demo session.

#### Closed offers

<img src="screenshots/merchants/surplus-closed-offers.png" alt="Closed offers showing sold-out bread and an expired croissant pickup window" width="270" />

Open **Ditutup** to compare sold-out bread with a croissant whose pickup window has ended. Use the order shortcut to see the store queue. To see how an active offer would look after publication, open the [publication preview](#publication-preview).

#### Copy a draft

<img src="screenshots/merchants/merchant-copy-draft-widget-render.png" alt="Copy of a closed offer awaiting a new quantity and pickup schedule" width="270" />

Choose **Tawarkan lagi**. The copied name and prices stay fixed. Enter a new quantity and schedule. **Simpan draf** keeps a separate copy for each item during the session. **Periksa draf** checks the entries without publishing.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Preview a draft from Step 1

<img src="screenshots/merchants/merchant-offer-review-widget-render.png" alt="Read-only preview of a partially completed draft" width="270" />

From **Surplus → Tambah makanan**, fill the editor fields and tap **Tinjau draf**. Publishing is disabled in this early preview. **Kembali ke draf** returns to the form. Continue through timing and ingredients to reach [Step 4](#step-4-final-offer-review).

### Loading offers

<img src="screenshots/merchants/surplus-loading.png" alt="Progress bar and three placeholder rows while sample offers load" width="270" />

Open **Opsi toko → Muat ulang** on the dashboard. Wait for the active offers to reload.

### Offline offers

<img src="screenshots/merchants/surplus-offline.png" alt="Two offline sample offers with last known quantities, locked stock and a retry button" width="270" />

Choose **Opsi toko → Offline**. **Coba lagi** retries locally. **Buat draf offline** opens an empty editor. Only saving replaces the session draft.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Simulate an empty Surplus list

<img src="screenshots/merchants/surplus-empty-widget-render.png" alt="Empty active list with an action to add food" width="270" />

Choose **Opsi toko → Surplus kosong**. **Tambah makanan** opens a blank editor. Go back to keep the previous draft or tap **Simpan draf** to replace it.

### Simulate Surplus load failure

<img src="screenshots/merchants/surplus-load-failure-widget-render.png" alt="Failed Surplus preview with retry and saved draft actions" width="270" />

Choose **Opsi toko → Gagal memuat**. **Coba lagi** retries locally. Use **Buka draf** to reopen a draft saved in this session.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Store orders

<img src="screenshots/orders/merchant-orders-id.png" alt="Seller order queue with preparation and pickup tabs" width="270" />

Open **Pesanan** from the dashboard. The queue includes seeded examples and [orders paid for in this session](#follow-one-order-across-roles).

#### Empty pickup queue

<img src="screenshots/merchants/merchant-pickup-queue-empty.png" alt="Empty ready-for-pickup tab with shortcuts to completed orders and Surplus" width="270" />

Open **Siap Diambil** when there are no ready orders. After marking an order ready, choose **Cek kode** to verify pickup.

#### Camera access

<img src="screenshots/merchants/merchant-pickup-verification-camera.png" alt="QR preview with a manual entry option" width="250" />
<img src="screenshots/merchants/merchant-pickup-permission-denied.png" alt="Manual entry remains available after simulated camera permission denial" width="250" />

When the scan target is no longer ready, open **Pindai kode → Bantuan kamera → Buka pengaturan** to inspect the fallback. With an eligible target the simulated scan can fill in the code. The app uses no device camera or system permission dialog here.

### Pickup verification

<img src="screenshots/merchants/pickup-entry.png" alt="Six-digit pickup code entry" width="270" />
<img src="screenshots/merchants/merchant-pickup-verification.png" alt="Matching pickup order with both handoff checks selected" width="270" />

Open **Pesanan → Cek kode**. Enter six digits. The existing order **MWR-028** uses `482631`. For a [new checkout](#follow-one-order-across-roles), use its own ticket.

#### Code problems

<img src="screenshots/merchants/merchant-pickup-verification-mismatch.png" alt="Correction hint for an unknown pickup code" width="250" />
<img src="screenshots/merchants/merchant-pickup-verification-uncertain.png" alt="Uncertain pickup status blocks handoff" width="250" />

From the general code entry screen, try `483291` for an unknown code or `000001` for an uncertain status. Neither permits a handoff.

#### Simulated handoff

<img src="screenshots/merchants/merchant-pickup-verification-completion.png" alt="Completion screen for the simulated pickup" width="270" />

Enter `482631` for **MWR-028** and tap **Periksa kode**. Tick both checks and tap **Konfirmasi penyerahan**. The order moves to the completed list.

#### Used pickup code

<img src="screenshots/merchants/merchant-pickup-verification-used.png" alt="Already-used code with the sample customer, pickup time and product card" width="270" />

Choose **Lihat rincian → Periksa kode lain** and enter `482631` again. **Kode sudah digunakan** shows the pickup details and prevents a second handoff.

**Bersihkan** clears the field. **Pindai QR** opens the simulated scanner.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

### Store setup

<img src="screenshots/merchants/merchant-store-setup-preview.png" alt="Store pickup hours and editable pickup instructions" width="270" />

Tap **Toko** on the bottom bar. Edit the example pickup hours and instructions. Tap **Simpan dan lanjutkan** to keep the settings in this demo session.

### Store results

<img src="screenshots/merchants/merchant-results-empty.png" alt="Store results without available metrics" width="250" />
<img src="screenshots/merchants/merchant-results-week.png" alt="Illustrative weekly results with daily bars" width="250" />

Open **Hasil**. The default **Minggu** view shows illustrative weekly figures. **Hari** and **Kustom** show empty results in this demo. For **Kustom**, select a [date range](screenshots/merchants/merchant-results-custom.png) and tap **Simpan**.

[Seller index](#seller-journey) · [Consumer index](#consumer-journey)

---

**About these screenshots**

The [screenshot catalog](screenshots/README.md) includes Flutter widget captures of app routes with demo data and large-text examples. Only the linked PK-029 sequence follows a single checkout across roles. These screens illustrate local behavior and do not establish backend or device coverage.

When a screen changes, refresh the affected image and update this guide and the catalog. See the [repository README](../README.md) and [Flutter app guide](../app/README.md) for setup and checks.
