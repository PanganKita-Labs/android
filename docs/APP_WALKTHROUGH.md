# PanganKita | Full App Walkthrough

A screen-by-screen tour of the **Flutter demonstration**. The original tour uses **1080 × 2338** Android emulator images. The [screenshot catalog](screenshots/README.md) also includes standard and large-text Flutter widget captures. This is a guided navigation/reference document, not proof of a running backend or mobile responsiveness across other devices.

> **Demo-only:** Example stores, food, users, prices, orders, pickup windows, payment screens and conversations are illustrative. This repository does not operate real authentication, reservations, payments, messaging or GPS navigation.

## At a glance

```text
Welcome / demo account screens
              |
              v
Home --> Search --> Product --> Cart --> Checkout --> Payment previews
  |                      |
  +--> Nearby merchants -+--> Store --> Map / Directions
  |
  +--> Orders --> Details / Pickup preview --> Review preview
  |
  +--> Chat --> Merchant chat
  +--> Peta --> Nearby merchant list
  +--> Header bell --> Notifications
  +--> Profile --> Edit / Favorites / Settings / Support / Location
```

Routes and buttons shown below are the **implemented prototype interactions**. Some screenshots were taken through direct test-route navigation, so a capture is not proof that every screen is accessible through a complete real-world journey.

## Screen index

- [Merchant and customer previews](#merchant-and-customer-previews)
- [Onboarding & recovery](#onboarding--recovery) (2 screenshots)
- [Home & food discovery](#home--food-discovery) (5 screenshots)
- [Merchants & locations](#merchants--locations) (7 screenshots)
- [Cart, checkout & payment previews](#cart-checkout--payment-previews) (6 screenshots)
- [Orders, pickup & reviews](#orders-pickup--reviews) (8 screenshots)
- [Chat & notifications](#chat--notifications) (3 screenshots)
- [Profile, settings & support](#profile-settings--support) (6 screenshots)

---

## Merchant and customer previews

### Seller pickup queue and camera access

In **Pesanan**, choose **Siap Diambil** to see the [empty pickup queue](screenshots/merchants/merchant-pickup-queue-empty.png). Use the shortcuts to open completed examples or manage offers.

Choose **Cek kode** → **Pratinjau pindai QR** → **Simulasikan izin ditolak** to see [manual entry after a denied permission](screenshots/merchants/merchant-pickup-permission-denied.png). **Buka pengaturan** explains the simulation. No camera access or system setting changes occur.

### Merchant and customer walkthrough

| Preview | How to open it | What to try |
| --- | --- | --- |
| [Seller dashboard](screenshots/merchants/surplus-id.png) | Scroll to **Lihat pratinjau untuk toko** on Home. | Open **Pesanan** or the preparation alert to see [store orders](screenshots/orders/merchant-orders-id.png). Use **Surplus** to return or Android Back to leave the seller preview. This does not switch account permissions. |
| [Offer editor](screenshots/merchants/offer-editor.png) | On Surplus, tap **Tambah makanan**. | Edit prices and quantities, tap **Simpan draf**, then reopen **Tambah makanan**. The next button opens [Waktu & penyimpanan](screenshots/merchants/merchant-offer-timing.png) after valid details. No offer is published. |
| [Copy draft](screenshots/merchants/merchant-copy-draft-widget-render.png) | From **Kelola surplus**, select **Ditutup** then **Tawarkan lagi**. | Check the blank new example quantity and schedule, return to the same tab, and reopen any separately saved session copy. **Periksa draf contoh** never publishes an offer. |
| [Pickup verification](screenshots/merchants/merchant-pickup-verification.png) | Open **Pesanan** in the store preview and tap **Cek kode**. | Use six digits. Try `000001` for an uncertain status or `000000` for a match. After a match, tick both checks and tap **Simulasikan penyerahan**. The sample queue stays unchanged. |
| [Used pickup code](screenshots/merchants/merchant-pickup-verification-used.png) | After the simulated handoff, choose **Lihat rincian** → **Periksa kode lain** and submit `000000` again during the same visit. | **Kode sudah digunakan** shows the sample pickup time and customer. Tap the product for order details. **Bersihkan** clears the field and **Pindai QR** shows the camera fallback. Neither permits a second handoff. |
| [Store setup](screenshots/merchants/merchant-store-setup-preview.png) | Tap **Toko** from Surplus or Pesanan, or use the Surplus storefront action. | Edit example pickup hours and instructions. Save and reopen across tabs in the same merchant preview; no store account is changed. |
| [Hasil toko](screenshots/merchants/merchant-results-empty.png) | Open **Hasil** from Surplus or Pesanan. | **Kustom** selects a local date range. The default and custom results are unavailable. **Minggu** shows a labeled example; **Tinjau penawaran** returns to Surplus. |
| [Time and storage](screenshots/merchants/merchant-offer-timing-validation.png) | On the merchant Editor, tap **Lanjut ke waktu & penyimpanan**. | Pickup must end strictly before the store’s example limit. Choose the suggestion explicitly, then scroll to the [sample instruction chips](screenshots/merchants/merchant-offer-timing-instructions.png) to preview optional note text. **Simpan draf** keeps both steps in this preview session. Continue opens Step 3 without saving. |
| [Ingredients and allergens](screenshots/merchants/merchant-offer-ingredients-normal.png) | From valid **Waktu & penyimpanan**, tap **Lanjut ke bahan & alergen**. | Enter sample ingredients, select allergens or explicitly choose none, then check **Saya sudah memeriksa isian contoh ini.** Tap **Simpan draf** to save all three steps in this session or **Tinjau penawaran** to continue without saving. |
| [Final offer review](screenshots/merchants/merchant-offer-ingredients-review.png) | Tap **Tinjau penawaran** in Step 3. | Check the customer card. Expand the pickup time to see the preparation time and the store’s example limit. Use **Edit** to revisit any section. Back returns to Step 3 with your entries intact. **Simpan Draf** saves all three sections for this session and returns to Step 3. **Terbitkan Penawaran** is disabled. |
| [Food information](screenshots/products/food-unknown.png) | On a product, tap **Lihat informasi makanan**. | The menu shows a [separate example](screenshots/products/food-example.png), loading and offline states. The selected product has no verified allergen information. |
| [Report form](screenshots/orders/report-form.png) | Open an active order, then **Detail Pesanan** and **Laporkan masalah (contoh)**. | Use the menu to simulate sending or photo failure. The draft lasts until you leave the form. |
| [Report status](screenshots/orders/report-status.png) | Open **Bantuan Pesanan**, expand **Pesanan tidak sesuai** and tap **Lihat contoh status laporan**. | The menu shows requests for information and a closed report. This is a fixed illustration independent of the form. |





### Closed and published offers

- Open **Ditutup** on the seller dashboard to compare [sold-out and expired offers](screenshots/merchants/surplus-closed-offers.png). Check the store orders link and start a fresh copy for either item. The two sample drafts keep separate quantities and schedules.
- In **Aktif**, open the croissant menu and select **Kelola penawaran**. Choose **Simulasi penawaran terbit** to [preview a published offer](screenshots/merchants/merchant-offer-published.png). Try adjusting the local count or reviewing the customer view. The preview publishes nothing and sends no message.

### Manage sample merchant offer

**How to reach it:** From **Home → Lihat pratinjau untuk toko**, open the croissant example menu in **Aktif** and choose **Kelola penawaran**.

**What happens when you interact:** **Jeda penawaran contoh** opens a confirmation sheet. **Batal (tetap aktif)** or system back keeps it active; confirm to show the paused preview, then use **Aktifkan kembali contoh** to resume. Reopening keeps the paused status across merchant tabs until you leave the merchant preview. No stock, orders or listing changes are made.

### Preview a draft from Step 1

From **Home → Lihat pratinjau untuk toko → Tambah makanan**, fill the editor fields and tap **Tinjau draf contoh**. This [early preview](screenshots/merchants/merchant-offer-review-widget-render.png) is read-only. It shows the current offer and any matching timing, storage and ingredient entries. Missing values stay unavailable. **Kembali ke draf** returns to your form without saving. To reach Step 4, continue through timing and ingredients.

### Loading and offline offers

From the seller dashboard, open the preview menu.

- **Simulasi memuat penawaran** shows [three loading rows](screenshots/merchants/surplus-loading.png). Wait four seconds to return to **Aktif**, or use Back to return to the previous tab.
- **Simulasi offline** shows [sample listings with locked stock](screenshots/merchants/surplus-offline.png). **Coba lagi** simulates a retry. **Buat draf offline** opens an empty editor. Only an explicit save changes the in-memory draft.

### Simulate an empty Surplus list

**How to reach it:** Open **Home → Lihat pratinjau untuk toko → Kelola surplus**, then choose **Simulasi surplus kosong** from the preview options. **Tambah makanan** opens a blank Editor. A previously saved session draft stays available when you go back; only **Simpan draf** replaces it. Standard sample offers, stock, and orders do not change.

### Simulate Surplus load failure

**How to reach it:** Open **Home → Lihat pratinjau untuk toko → Kelola surplus**, then choose **Simulasi gagal memuat** from the preview options menu. **Coba lagi** returns to **Aktif** after a local retry. Back cancels the retry and restores the previous tab. **Buka draf tersimpan** only opens a draft previously saved in this app session; simulated support does not contact anyone.

## Onboarding & recovery

### Welcome

<img src="screenshots/onboarding/welcome-preview.png" alt="PanganKita Flutter demo: Welcome" width="270" />

**How to reach it:** Launch PanganKita and continue past the splash screen.

**What happens when you interact:** Choose **Daftar** for the local registration preview or **Login** for the sign-in form.

**Important limitation:** Forms and verification are local demonstrations; no real account is created.


### Password recovery

<img src="screenshots/onboarding/recovery-preview.png" alt="PanganKita Flutter demo: Password recovery" width="270" />

**How to reach it:** From Login, choose the password-recovery action.

**What happens when you interact:** Enter an example email and choose **Kirim Kode OTP** to proceed to the demonstration verification flow.

**Important limitation:** No email, SMS, or password-reset request is sent.


[Back to screen index](#screen-index)

---

## Home & food discovery

### Home feed

<img src="screenshots/home-page/homepage-widget-render.png" alt="PanganKita Flutter demo: Home feed" width="270" />

**How to reach it:** Continue through the local introductory flow to **Beranda**.

**What happens when you interact:** Use the search field for local listings, select a category, open product cards, use the cart and notification icons, or use the bottom navigation. The merchant discovery section opens nearby-store previews.

**Important limitation:** Inventory, pickup deadlines, ratings, and locations are illustrative.


### Search results

<img src="screenshots/search/search-results-preview.png" alt="PanganKita Flutter demo: Search results" width="270" />

**How to reach it:** From Home, submit a food search such as **Roti**.

**What happens when you interact:** Select a result to open its product detail; change the query or open **Filter pencarian** to refine local examples.

**Important limitation:** Search runs against bundled fixtures, not a live listing service.


### Search filters

<img src="screenshots/search/search-filter-preview.png" alt="PanganKita Flutter demo: Search filters" width="270" />

**How to reach it:** On Search, select the **Filter pencarian** control.

**What happens when you interact:** Adjust supported category/price and sort options, then select **Tampilkan Hasil**; **Reset** clears local filters.

**Important limitation:** Actual distance and merchant opening-hours filters are unavailable.


### No search results

<img src="screenshots/search/search-empty-preview.png" alt="PanganKita Flutter demo: No search results" width="270" />

**How to reach it:** Search for a term with no matching sample foods, such as **Sushi**.

**What happens when you interact:** Use **Ubah Pencarian**, **Reset Filter**, or a sample recommendation to recover.

**Important limitation:** An empty result reflects only the local demonstration catalog.


### Product details

<img src="screenshots/products/product-detail-widget-render.png" alt="PanganKita Flutter demo: Product details" width="270" />

**How to reach it:** Tap a food card in Home, Search, or a store listing.

**What happens when you interact:** View the illustrative merchant and food information; choose optional add-ons and quantity, then use **Tambah ke Keranjang (Demo)** to open the session cart.

**Important limitation:** Favorites, stock, ratings and prices are illustrative; adding to cart does not reserve inventory.


[Back to screen index](#screen-index)

---

## Merchants & locations

### Nearby merchant list

<img src="screenshots/merchants/nearby-stores-preview.png" alt="PanganKita Flutter demo: Nearby merchant list" width="270" />

**How to reach it:** Tap **Lihat daftar** on the **Peta** tab or open nearby stores from Home.

**What happens when you interact:** Search example merchants, select a store card to view its details, or press **Lihat Peta**.

**Important limitation:** The list is not ranked using live geolocation or live merchant data.


### Illustrative merchant map

<img src="screenshots/merchants/nearby-map-preview.png" alt="PanganKita Flutter demo: Illustrative merchant map" width="270" />

**How to reach it:** Tap **Peta**, the fourth bottom tab, or choose **Lihat Peta** from nearby stores.

**What happens when you interact:** Select a sample map marker to inspect a merchant; from the detail sheet choose **Lihat Toko** or **Petunjuk Arah**.

**Important limitation:** Markers and distances are illustrative rather than live map coordinates.


### Directions preview

<img src="screenshots/merchants/directions-preview.png" alt="PanganKita Flutter demo: Directions preview" width="270" />

**How to reach it:** From an illustrative merchant map sheet, choose **Petunjuk Arah**.

**What happens when you interact:** Toggle **Jalan kaki**, **Motor**, or **Mobil**; **Lihat Toko** opens the example merchant.

**Important limitation:** No real route, ETA, or live external map launch is provided.


### Store detail: products

<img src="screenshots/merchants/store-detail-preview.png" alt="PanganKita Flutter demo: Store detail: products" width="270" />

**How to reach it:** Select a merchant from the nearby-store list or map.

**What happens when you interact:** Explore **Produk**, **Ulasan**, and **Tentang** tabs; product add controls affect only the demo cart.

**Important limitation:** Merchant information, pickup times and ratings are sample data.


### Store reviews tab

<img src="screenshots/merchants/store-tab-ulasan.png" alt="PanganKita Flutter demo: Store reviews tab" width="270" />

**How to reach it:** On Store Detail, select **Ulasan**.

**What happens when you interact:** View the sample rating and the empty local review state; switch tabs to continue browsing.

**Important limitation:** No real customer reviews are fetched.


### Store about tab

<img src="screenshots/merchants/store-tab-tentang.png" alt="PanganKita Flutter demo: Store about tab" width="270" />

**How to reach it:** On Store Detail, select **Tentang**.

**What happens when you interact:** Read example category, pickup address and timing; use another tab to return to products.

**Important limitation:** These details do not establish operational store hours or pickup availability.


### Location selection

<img src="screenshots/location/location-selection-preview.png" alt="PanganKita Flutter demo: Location selection" width="270" />

**How to reach it:** Tap the area label on Home, or open location selection from the example profile.

**What happens when you interact:** Choose one of the example Medan areas and confirm to change the Home area for the current session.

**Important limitation:** The app does not request or use live device location and the area is not persisted.


[Back to screen index](#screen-index)

---

## Cart, checkout & payment previews

### Cart

<img src="screenshots/cart-checkout/cart-widget-render.png" alt="PanganKita Flutter demo: Cart" width="270" />

**How to reach it:** From Product Details, select **Tambah ke Keranjang (Demo)**, or tap the Home cart button.

**What happens when you interact:** Modify quantities, remove items, clear the example cart, or continue to Checkout.

**Important limitation:** This is session-only state, not an order or reservation.


### Checkout

<img src="screenshots/cart-checkout/checkout-widget-render.png" alt="PanganKita Flutter demo: Checkout" width="270" />

**How to reach it:** Continue from a non-empty demo cart.

**What happens when you interact:** Review line items, amounts and sample pickup details; select **Ubah** to inspect the payment-method sheet. After acknowledging the demo terms, **Bayar Sekarang** opens the payment-status preview.

**Important limitation:** No charge, reservation, payment request or actual order is created.


### Payment-method sheet

<img src="screenshots/cart-checkout/payment-method-selection.png" alt="PanganKita Flutter demo: Payment-method sheet" width="270" />

**How to reach it:** On Checkout, select **Ubah** next to the illustrative QRIS method.

**What happens when you interact:** Inspect the QRIS-only example, then choose **Gunakan QRIS (contoh)** to dismiss the sheet.

**Important limitation:** No payment token, account, or scannable payment request is generated.


### Payment status

<img src="screenshots/cart-checkout/payment-status-widget-render.png" alt="PanganKita Flutter demo: Payment status" width="270" />

**How to reach it:** Acknowledge demo pickup terms on Checkout, then select **Bayar Sekarang**.

**What happens when you interact:** Use the explicit preview actions to view sample successful or unsuccessful payment layouts; navigate back to Checkout or Home.

**Important limitation:** The QR code, countdown, transaction ID and payment confirmation are unavailable.


### Success layout preview

<img src="screenshots/cart-checkout/payment-success-preview.png" alt="PanganKita Flutter demo: Success layout preview" width="270" />

**How to reach it:** On the payment-status page, choose **Lihat contoh pembayaran berhasil**.

**What happens when you interact:** Review the example success layout and return to Home or view illustrative orders.

**Important limitation:** This is a sample state; a real payment has not succeeded.


### Unsuccessful payment layout preview

<img src="screenshots/cart-checkout/payment-failed-preview.png" alt="PanganKita Flutter demo: Unsuccessful payment layout preview" width="270" />

**How to reach it:** On the payment-status page, choose **Lihat contoh pembayaran belum berhasil**.

**What happens when you interact:** Review example next steps or the payment-method preview.

**Important limitation:** No failed transaction has actually been recorded.


[Back to screen index](#screen-index)

---

## Orders, pickup & reviews

### Active order examples

<img src="screenshots/orders/active-orders-widget-render.png" alt="PanganKita Flutter demo: Active order examples" width="270" />

**How to reach it:** Select **Pesanan** in the bottom navigation.

**What happens when you interact:** Use **Aktif**, **Selesai**, and **Dibatalkan** to switch examples. On an active example, **Detail Pesanan** opens order details and **Chat Toko** opens a sample conversation.

**Important limitation:** These cards are demonstrations and are not connected to checkout.


### Completed order examples

<img src="screenshots/orders/completed-orders-widget-render.png" alt="PanganKita Flutter demo: Completed order examples" width="270" />

**How to reach it:** On Orders, select **Selesai**.

**What happens when you interact:** Explore the example completed cards and their **Lihat Detail** / **Beri Ulasan** actions when visible.

**Important limitation:** Completion and pickup times are illustrative; the snapshot may be scrolled below the page title.


### Canceled order examples

<img src="screenshots/orders/canceled-orders-widget-render.png" alt="PanganKita Flutter demo: Canceled order examples" width="270" />

**How to reach it:** On Orders, select **Dibatalkan**.

**What happens when you interact:** Review the cancellation example and use **Cari Menu Lain** to return to discovery.

**Important limitation:** No cancellation or inventory restoration occurred.


### Search order examples

<img src="screenshots/orders/order-search-preview.png" alt="PanganKita Flutter demo: Search order examples" width="270" />

**How to reach it:** On Orders, tap the search icon labelled **Cari pesanan**.

**What happens when you interact:** Type a sample merchant or product name to filter the local cards across tabs.

**Important limitation:** Search does not query real order history.


### Order detail

<img src="screenshots/orders/order-detail-preview.png" alt="PanganKita Flutter demo: Order detail" width="270" />

**How to reach it:** From an active example, select **Detail Pesanan**.

**What happens when you interact:** Review the sample product, merchant and timeline and select **Bantuan Pesanan** for offline guidance.

**Important limitation:** Real order IDs, payments, codes and pickup confirmations are unavailable.


### Order help sheet

<img src="screenshots/orders/order-help-preview.png" alt="PanganKita Flutter demo: Order help sheet" width="270" />

**How to reach it:** From Order Detail, select **Bantuan Pesanan** or the help icon.

**What happens when you interact:** Expand the offline question-and-answer rows; close the sheet to return.

**Important limitation:** This is not a live support channel.


### Pickup preview

<img src="screenshots/orders/pickup-preview.png" alt="PanganKita Flutter demo: Pickup preview" width="270" />

**How to reach it:** On completed-order examples, select **Lihat Detail** to open a pickup illustration.

**What happens when you interact:** Inspect the placeholder pickup details and use **Beri Ulasan** to open the review form.

**Important limitation:** No usable pickup code or confirmed pickup exists.


### Review form preview

<img src="screenshots/orders/review-preview.png" alt="PanganKita Flutter demo: Review form preview" width="270" />

**How to reach it:** From an example completed order or pickup page, choose **Beri Ulasan**.

**What happens when you interact:** Adjust rating, tags and draft text; inspect the photo and submission controls.

**Important limitation:** The review is not uploaded or saved.


[Back to screen index](#screen-index)

---

## Chat & notifications

### Chat list

<img src="screenshots/messaging/chat-widget-render.png" alt="PanganKita Flutter demo: Chat list" width="270" />

**How to reach it:** Select **Chat** from bottom navigation.

**What happens when you interact:** Search sample conversations and tap a merchant row to enter the example thread.

**Important limitation:** Conversations, unread counts and timestamps are static examples.


### Merchant chat example

<img src="screenshots/messaging/merchant-chat-preview.png" alt="PanganKita Flutter demo: Merchant chat example" width="270" />

**How to reach it:** Select a chat row or choose **Chat Toko** from an active order example.

**What happens when you interact:** Type messages into the temporary local conversation preview.

**Important limitation:** Messages are not delivered to a merchant, synced or persisted.


### Notifications

<img src="screenshots/notifications/notifications-widget-render.png" alt="PanganKita Flutter demo: Notifications" width="270" />

**How to reach it:** Tap the **Notifikasi** bell in the Home header.

**What happens when you interact:** Filter example notices, open a card or change its read state locally.

**Important limitation:** There is no push delivery or persisted notification history.


[Back to screen index](#screen-index)

---

## Profile, settings & support

### Example profile

<img src="screenshots/profile/profile-preview.png" alt="PanganKita Flutter demo: Example profile" width="270" />

**How to reach it:** Tap the Home avatar.

**What happens when you interact:** Choose **Edit Profil**, **Favorit Saya**, **Pengaturan**, **Pusat Bantuan**, or the example area selector.

**Important limitation:** Displayed identity and account information are placeholders, not a signed-in user.


### Edit profile form

<img src="screenshots/profile/edit-profile-preview.png" alt="PanganKita Flutter demo: Edit profile form" width="270" />

**How to reach it:** From Profile, choose **Edit Profil**.

**What happens when you interact:** Inspect and edit the illustrative fields.

**Important limitation:** Profile changes are not saved to an account.


### Favorites preview

<img src="screenshots/profile/favorites-preview.png" alt="PanganKita Flutter demo: Favorites preview" width="270" />

**How to reach it:** From Profile, choose **Favorit Saya**.

**What happens when you interact:** Switch between sample food and store favorites; remove local examples if offered.

**Important limitation:** These are not persisted account favorites.


### Settings

<img src="screenshots/profile/settings-preview.png" alt="PanganKita Flutter demo: Settings" width="270" />

**How to reach it:** From Profile, choose **Pengaturan**.

**What happens when you interact:** Open **Syarat & Ketentuan**, **Kebijakan Privasi**, **Pusat Bantuan**, or example password recovery; notification switches are display-only.

**Important limitation:** Preferences and notification switches are not saved to an account.


### Terms status

<img src="screenshots/profile/settings-terms-preview.png" alt="PanganKita Flutter demo: Terms status" width="270" />

**How to reach it:** From Settings, select **Syarat & Ketentuan**.

**What happens when you interact:** Read the status of the currently unpublished formal terms and navigate back.

**Important limitation:** This is not a published legal agreement or a production policy.


### Support conversation preview

<img src="screenshots/profile/support-preview.png" alt="PanganKita Flutter demo: Support conversation preview" width="270" />

**How to reach it:** From Profile or Settings, choose **Pusat Bantuan**.

**What happens when you interact:** Select sample help prompts or compose text in the local support UI.

**Important limitation:** No message, attachment, or support request is submitted.


[Back to screen index](#screen-index)

---

## Notes for contributors

- These screenshots document current app-output examples, not third-party approved design references.
- When a screen changes, recapture it using the standardized automated runner and update the relevant screenshot and this walkthrough.
- Preserve the distinction between a visible interactive demo and a real server-backed operation.
- For the raw organized inventory, see the [screenshot catalog](screenshots/README.md).
- For setup and quality checks, see the [repository README](../README.md) and [Flutter app guide](../app/README.md).
