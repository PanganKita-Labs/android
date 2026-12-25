# PanganKita screenshot catalog

Android emulator screenshots and Flutter widget captures use different insets.
Standard widget captures use the app theme and bundled fonts at 390 logical
pixels wide. The revised walkthrough screens use 390 × 844 logical pixels
rendered at 3×. Some older screens use 390 × 814 at 2×.
For `-large-text.png` captures, the test starts at 320 × 740 pixels with 1.6×
text scaling. Some captures use an expanded height to show the entire page. Others show a scrolled viewport.
On a phone, scroll to reach the lower controls.

Screenshots captured from the Flutter demonstration are grouped by user-facing flow.
They document the appearance of example screens, **not** live merchant data,
actual reservations, payments, authentication, location, or messages.

Images here are **app output / review evidence**, not the external design
reference screenshots or HTML that contributors may receive for individual tasks.
Keep those design references outside the repository unless explicitly approved.

[Read the full app walkthrough](../APP_WALKTHROUGH.md) for screen-by-screen navigation and demo boundaries.

## Browse by flow

- [Bottom navigation](#bottom-navigation)
- [Home page](#home-page)
- [Welcome and account recovery](#welcome-and-account-recovery)
- [Search and filters](#search-and-filters)
- [Product details](#product-details)
- [Merchants and stores](#merchants-and-stores)
- [Cart, checkout and payment previews](#cart-checkout-and-payment-previews)
- [Order previews, pickup and review](#order-previews-pickup-and-review)
- [Messaging previews](#messaging-previews)
- [Notifications](#notifications)
- [Profile, settings and support](#profile-settings-and-support)
- [Location selection](#location-selection)

## Screenshot inventory

### Bottom navigation

These Flutter captures show each selected tab at 360 logical pixels wide and
3× resolution. The buyer and Mitra bars are stacked for comparison.

- [Before alignment](navigation/navigation-before.png)
- [Matching outlines and bar heights](navigation/navigation-after.png)

### Home page

- [homepage-widget-render.png](home-page/homepage-widget-render.png)

### Welcome and account recovery

- [welcome-preview.png](onboarding/welcome-preview.png)
- [Sign in](onboarding/sign-in-preview.png)
- [Register](onboarding/register-preview.png)
- [New password](onboarding/new-password-preview.png)
- [recovery-preview.png](onboarding/recovery-preview.png)

### Search and filters

- [search-empty-preview.png](search/search-empty-preview.png)
- [search-filter-preview.png](search/search-filter-preview.png)
- [search-results-preview.png](search/search-results-preview.png)

### Product details

- [product-detail-widget-render.png](products/product-detail-widget-render.png)
- [Per-package optional extras preview](products/per-package-addons.png)
- [food-example.png](products/food-example.png)
- [food-unknown.png](products/food-unknown.png)
- [food-loading.png](products/food-loading.png)
- [food-offline.png](products/food-offline.png)
- [food-offline-large-text.png](products/food-offline-large-text.png)

### Merchants and stores

- [nearby-stores-preview.png](merchants/nearby-stores-preview.png)
- [nearby-map-preview.png](merchants/nearby-map-preview.png)
- [directions-preview.png](merchants/directions-preview.png)
- [store-detail-preview.png](merchants/store-detail-preview.png)
- [Loading offers](merchants/surplus-loading.png)
- [Loading offers at 1.6× text](merchants/surplus-loading-large-text.png)
- [Offline offers](merchants/surplus-offline.png)
- [Offline offers at 1.6× text](merchants/surplus-offline-large-text.png)
- [surplus-load-failure-large-text.png](merchants/surplus-load-failure-large-text.png)
- [surplus-load-failure-widget-render.png](merchants/surplus-load-failure-widget-render.png)
- [surplus-empty-saved-large-text.png](merchants/surplus-empty-saved-large-text.png)
- [surplus-empty-widget-render.png](merchants/surplus-empty-widget-render.png)
- [merchant-copy-draft-large-text.png](merchants/merchant-copy-draft-large-text.png)
- [merchant-copy-draft-widget-render.png](merchants/merchant-copy-draft-widget-render.png)
- [Empty pickup queue](merchants/merchant-pickup-queue-empty.png)
- [Empty pickup queue at 1.6× text](merchants/merchant-pickup-queue-empty-large-text.png)
- [Camera permission denied](merchants/merchant-pickup-permission-denied.png)
- [Camera permission denied at 1.6× text](merchants/merchant-pickup-permission-denied-large-text.png)
- [Unavailable camera fallback](merchants/merchant-pickup-verification-camera.png)
- [Simulated handoff completed](merchants/merchant-pickup-verification-completion.png)
- [Pickup payment details at 1.6× text](merchants/merchant-pickup-verification-large-text.png)
- [Pickup correction hint](merchants/merchant-pickup-verification-mismatch.png)
- [Uncertain sample pickup status](merchants/merchant-pickup-verification-uncertain.png)
- [Used-code warning and sample pickup details](merchants/merchant-pickup-verification-used.png)
- [Used-code warning at 1.6× text](merchants/merchant-pickup-verification-used-large-text.png)
- [Pickup verification at standard text size](merchants/merchant-pickup-verification.png)
- [Step 1 draft preview controls](merchants/merchant-offer-review-actions.png)
- [Step 1 draft preview at 1.6× text](merchants/merchant-offer-review-large-text.png)
- [Step 1 read-only draft preview](merchants/merchant-offer-review-widget-render.png)
- [merchant-offer-management-active.png](merchants/merchant-offer-management-active.png)
- [Sold out and expired](merchants/surplus-closed-offers.png)
- [Sold out and expired at 1.6× text](merchants/surplus-closed-offers-large-text.png)
- [Published offer preview](merchants/merchant-offer-published.png)
- [Published offer preview at 1.6× text](merchants/merchant-offer-published-large-text.png)
- [merchant-offer-management-confirmation.png](merchants/merchant-offer-management-confirmation.png)
- [merchant-offer-management-large-text.png](merchants/merchant-offer-management-large-text.png)
- [merchant-offer-management-paused.png](merchants/merchant-offer-management-paused.png)
- [merchant-store-setup-large-text.png](merchants/merchant-store-setup-large-text.png)
- [merchant-store-setup-preview.png](merchants/merchant-store-setup-preview.png)
- [merchant-results-custom.png](merchants/merchant-results-custom.png)
- [merchant-results-empty.png](merchants/merchant-results-empty.png)
- [merchant-results-week-large-text.png](merchants/merchant-results-week-large-text.png)
- [merchant-results-week.png](merchants/merchant-results-week.png)
- [store-tab-tentang.png](merchants/store-tab-tentang.png)
- [store-tab-ulasan.png](merchants/store-tab-ulasan.png)
- [surplus-id.png](merchants/surplus-id.png)
- [surplus-id-large-text.png](merchants/surplus-id-large-text.png)
- [offer-editor.png](merchants/offer-editor.png)
- [offer-editor-large-text.png](merchants/offer-editor-large-text.png)
- [Ingredients and allergens, standard text](merchants/merchant-offer-ingredients-normal.png)
- [Cross-contact choices and clear action](merchants/merchant-offer-ingredients-declaration.png)
- [Step 4 compact offer review](merchants/merchant-offer-ingredients-review.png)
- [Step 4 expanded offer details](merchants/merchant-offer-review-expanded.png)
- [Step 4 final offer review at 1.6× text](merchants/merchant-offer-ingredients-review-large-text.png)
- [Ingredient declaration at 1.6× text](merchants/merchant-offer-ingredients-large-text.png)
- [merchant-offer-timing.png](merchants/merchant-offer-timing.png)
- [merchant-offer-timing-validation.png](merchants/merchant-offer-timing-validation.png)
- [merchant-offer-timing-instructions.png](merchants/merchant-offer-timing-instructions.png) (390 × 844, scrolled to the sample instruction chips)
- [merchant-offer-timing-large-text.png](merchants/merchant-offer-timing-large-text.png)

### Cart, checkout and payment previews

- [cart-widget-render.png](cart-checkout/cart-widget-render.png)
- [Cart with red item-delete icon](cart-checkout/cart-delete-icon-red.png)
- [checkout-widget-render.png](cart-checkout/checkout-widget-render.png)
- [payment-method-selection.png](cart-checkout/payment-method-selection.png)
- [Payment outcome picker](cart-checkout/payment-status-widget-render.png)
- [Sample receipt with fictional data](cart-checkout/payment-receipt-example.png)
- [Payment example with pickup deadlines](cart-checkout/payment-success-preview.png)
- [payment-failed-preview.png](cart-checkout/payment-failed-preview.png)

### Order previews, pickup and review

- [active-orders-widget-render.png](orders/active-orders-widget-render.png)
- [Active order card redesign](orders/active-orders-card-redesign.png)
- [completed-orders-widget-render.png](orders/completed-orders-widget-render.png)
- [canceled-orders-widget-render.png](orders/canceled-orders-widget-render.png)
- [Canceled order with neutral reason chip](orders/canceled-order-reason-neutral.png)
- [order-search-preview.png](orders/order-search-preview.png)
- [order-detail-preview.png](orders/order-detail-preview.png)
- [order-help-preview.png](orders/order-help-preview.png)
- [pickup-preview.png](orders/pickup-preview.png)
- [review-preview.png](orders/review-preview.png)
- [merchant-orders-id.png](orders/merchant-orders-id.png)
- [merchant-orders-en.png](orders/merchant-orders-en.png)
- [merchant-orders-id-large-text.png](orders/merchant-orders-id-large-text.png)
- [report-status.png](orders/report-status.png)
- [report-needs-information.png](orders/report-needs-information.png)
- [report-closed.png](orders/report-closed.png)
- [report-status-large-text.png](orders/report-status-large-text.png)
- [report-form.png](orders/report-form.png)
- [Report form with soft-red photo delete button](orders/report-photo-delete-soft-red.png)
- [report-form-large-text.png](orders/report-form-large-text.png)
- [report-sending.png](orders/report-sending.png)
- [report-failed.png](orders/report-failed.png)
- [report-photo-failed.png](orders/report-photo-failed.png)

### Messaging previews

- [chat-widget-render.png](messaging/chat-widget-render.png)
- [merchant-chat-preview.png](messaging/merchant-chat-preview.png)

### Notifications

- [notifications-widget-render.png](notifications/notifications-widget-render.png)

### Profile, settings and support

- [profile-preview.png](profile/profile-preview.png)
- [edit-profile-preview.png](profile/edit-profile-preview.png)
- [favorites-preview.png](profile/favorites-preview.png)
- [settings-preview.png](profile/settings-preview.png)
- [settings-terms-preview.png](profile/settings-terms-preview.png)
- [support-preview.png](profile/support-preview.png)

### Location selection

- [location-selection-preview.png](location/location-selection-preview.png)

## Maintenance

- Put each new Flutter UI capture in the folder for its screen or flow.
- Retain descriptive filenames; avoid meaningless numbering such as `final2.png`.
- Update links when moving a file and verify its actual image bytes did not change.
- Distinguish visual demo captures from approved external design references.
- The root `README.md` should link to selected captures, not duplicate this entire index.
