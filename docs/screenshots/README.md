# PanganKita screenshot catalog

These screenshots show the Flutter demo at 390 × 844 logical pixels, rendered at 3× with the app theme and bundled fonts. Large-text examples use 320 × 740 logical pixels at 1.6× text scaling. Some views are scrolled to show lower controls. The navigation comparison below has its own dimensions.

All accounts, orders, payments and store data are local examples. The images document the app UI. Keep external design references outside the repository unless explicitly approved.

[Read the full app walkthrough](../APP_WALKTHROUGH.md) for screen-by-screen navigation and demo boundaries.

## Browse by flow

- [Bottom navigation](#bottom-navigation)
- [Home page](#home-page)
- [One order across roles](#one-order-across-roles)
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
3× resolution. The buyer and Mitra bars are stacked for comparison. The before image is retained as historical evidence.

- [Before alignment](navigation/navigation-before.png)
- [Matching outlines and bar heights](navigation/navigation-after.png)

### Home page

- [Home with an empty cart](home-page/empty-cart-home.png)
- [Home with a cart count](home-page/homepage-widget-render.png)

### One order across roles

[Follow PK-029 in the walkthrough](../APP_WALKTHROUGH.md#follow-one-order-across-roles) from payment through collection.

- [Store preparation queue](merchants/checkout-in-queue.png)
- [Ready for collection](merchants/checkout-ready.png)
- [Buyer pickup ticket](orders/checkout-code.png)
- [Store verification](merchants/checkout-verify.png)
- [Handoff confirmation](merchants/checkout-collected.png)
- [Completed buyer order](orders/checkout-completed.png)

### Welcome and account recovery

- [Welcome](onboarding/welcome-preview.png)
- [Sign in](onboarding/sign-in-preview.png)
- [Demo account picker](onboarding/account-picker.png)
- [Choose a role during registration](onboarding/choose-role.png)
- [Switch roles in the same session](onboarding/switch-role.png)
- [Register](onboarding/register-preview.png)
- [New password](onboarding/new-password-preview.png)
- [recovery-preview.png](onboarding/recovery-preview.png)

### Search and filters

- [Search before typing](search/search-empty-preview.png)
- [Filters and sorting](search/search-filter-preview.png)
- [Search results](search/search-results-preview.png)

### Product details

- [Product details and optional extras](products/product-detail-widget-render.png)
- [Different extras for two packages](products/per-package-addons.png)
- [Ayam Pop and Rendang information](products/food-example.png)
- [Mawar Coconut Buns information](products/food-buns.png)
- [Mawar Coconut Buns information at 1.6× text](products/food-buns-large-text.png)

### Merchants and stores

- [Nearby stores](merchants/nearby-stores-preview.png)
- [Map](merchants/nearby-map-preview.png)
- [Directions](merchants/directions-preview.png)
- [Store products](merchants/store-detail-preview.png)
- [Loading offers](merchants/surplus-loading.png)
- [Loading offers at 1.6× text](merchants/surplus-loading-large-text.png)
- [Offline offers](merchants/surplus-offline.png)
- [Offline offers at 1.6× text](merchants/surplus-offline-large-text.png)
- [Load failure at 1.6× text](merchants/surplus-load-failure-large-text.png)
- [Load failure](merchants/surplus-load-failure-widget-render.png)
- [Empty list with a saved draft at 1.6× text](merchants/surplus-empty-saved-large-text.png)
- [Empty surplus list](merchants/surplus-empty-widget-render.png)
- [Copied draft at 1.6× text](merchants/merchant-copy-draft-large-text.png)
- [Copied draft](merchants/merchant-copy-draft-widget-render.png)
- [Empty pickup queue](merchants/merchant-pickup-queue-empty.png)
- [Empty pickup queue at 1.6× text](merchants/merchant-pickup-queue-empty-large-text.png)
- [Camera help](merchants/merchant-pickup-permission-denied.png)
- [Camera help at 1.6× text](merchants/merchant-pickup-permission-denied-large-text.png)
- [Unavailable camera fallback](merchants/merchant-pickup-verification-camera.png)
- [Simulated handoff completed](merchants/merchant-pickup-verification-completion.png)
- [Pickup payment details at 1.6× text](merchants/merchant-pickup-verification-large-text.png)
- [Pickup correction hint](merchants/merchant-pickup-verification-mismatch.png)
- [Uncertain sample pickup status](merchants/merchant-pickup-verification-uncertain.png)
- [Used-code warning and sample pickup details](merchants/merchant-pickup-verification-used.png)
- [Used-code warning at 1.6× text](merchants/merchant-pickup-verification-used-large-text.png)
- [Manual code entry](merchants/pickup-entry.png)
- [Pickup verification at standard text size](merchants/merchant-pickup-verification.png)
- [Step 1 draft preview controls](merchants/merchant-offer-review-actions.png)
- [Step 1 draft preview at 1.6× text](merchants/merchant-offer-review-large-text.png)
- [Step 1 read-only draft preview](merchants/merchant-offer-review-widget-render.png)
- [Active offer controls](merchants/merchant-offer-management-active.png)
- [Sold out and expired](merchants/surplus-closed-offers.png)
- [Sold out and expired at 1.6× text](merchants/surplus-closed-offers-large-text.png)
- [Published offer](merchants/merchant-offer-published.png)
- [Published offer at 1.6× text](merchants/merchant-offer-published-large-text.png)
- [Pause confirmation](merchants/merchant-offer-management-confirmation.png)
- [Offer controls at 1.6× text](merchants/merchant-offer-management-large-text.png)
- [Paused offer](merchants/merchant-offer-management-paused.png)
- [Store setup at 1.6× text](merchants/merchant-store-setup-large-text.png)
- [Store setup](merchants/merchant-store-setup-preview.png)
- [Custom date range](merchants/merchant-results-custom.png)
- [Empty results](merchants/merchant-results-empty.png)
- [Weekly figures at 1.6× text](merchants/merchant-results-week-large-text.png)
- [Weekly figures](merchants/merchant-results-week.png)
- [About the store](merchants/store-tab-tentang.png)
- [Store reviews](merchants/store-tab-ulasan.png)
- [Surplus dashboard](merchants/surplus-id.png)
- [Surplus dashboard at 1.6× text](merchants/surplus-id-large-text.png)
- [Offer editor](merchants/offer-editor.png)
- [Offer editor at 1.6× text](merchants/offer-editor-large-text.png)
- [Ingredients and allergens, standard text](merchants/merchant-offer-ingredients-normal.png)
- [Cross-contact choices and clear action](merchants/merchant-offer-ingredients-declaration.png)
- [Step 4 compact offer review](merchants/merchant-offer-ingredients-review.png)
- [Step 4 expanded offer details](merchants/merchant-offer-review-expanded.png)
- [Step 4 final offer review at 1.6× text](merchants/merchant-offer-ingredients-review-large-text.png)
- [Ingredient declaration at 1.6× text](merchants/merchant-offer-ingredients-large-text.png)
- [Pickup and storage](merchants/merchant-offer-timing.png)
- [Pickup validation](merchants/merchant-offer-timing-validation.png)
- [Pickup instructions](merchants/merchant-offer-timing-instructions.png) (390 × 844, scrolled to the sample instruction chips)
- [Pickup and storage at 1.6× text](merchants/merchant-offer-timing-large-text.png)

### Cart, checkout and payment previews

- [Shopping cart](cart-checkout/cart-widget-render.png)
- [Cart with red item-delete icon](cart-checkout/cart-delete-icon-red.png)
- [Checkout summary](cart-checkout/checkout-widget-render.png)
- [Checkout confirmation](cart-checkout/checkout-confirm.png)
- [Payment methods](cart-checkout/payment-method-selection.png)
- [Pending payment and status check](cart-checkout/payment-status-widget-render.png)
- [QRIS receipt](cart-checkout/payment-receipt-example.png)
- [Successful payment](cart-checkout/payment-success-preview.png)
- [Unsuccessful payment](cart-checkout/payment-failed-preview.png)

### Order previews, pickup and review

- [Active orders](orders/active-orders-widget-render.png)
- [Pickup ticket and copy action](orders/active-orders-card-redesign.png)
- [Completed orders](orders/completed-orders-widget-render.png)
- [Canceled orders](orders/canceled-orders-widget-render.png)
- [Canceled order with neutral reason chip](orders/canceled-order-reason-neutral.png)
- [Order search](orders/order-search-preview.png)
- [Order details](orders/order-detail-preview.png)
- [Order help](orders/order-help-preview.png)
- [Pickup details](orders/pickup-preview.png)
- [Review form](orders/review-preview.png)
- [Store orders in Indonesian](orders/merchant-orders-id.png)
- [Store orders in English](orders/merchant-orders-en.png)
- [Store orders at 1.6× text](orders/merchant-orders-id-large-text.png)
- [Report status](orders/report-status.png)
- [Request for more information](orders/report-needs-information.png)
- [Closed report](orders/report-closed.png)
- [Report status at 1.6× text](orders/report-status-large-text.png)
- [Report form](orders/report-form.png)
- [Report form with soft-red photo delete button](orders/report-photo-delete-soft-red.png)
- [Report form at 1.6× text](orders/report-form-large-text.png)
- [Sending a report](orders/report-sending.png)
- [Submission failure](orders/report-failed.png)
- [Photo attachment failure](orders/report-photo-failed.png)

### Messaging previews

- [Conversations](messaging/chat-widget-render.png)
- [Store conversation](messaging/merchant-chat-preview.png)

### Notifications

- [Notification list](notifications/notifications-widget-render.png)

### Profile, settings and support

- [Profile](profile/profile-preview.png)
- [Edit profile](profile/edit-profile-preview.png)
- [Favorites](profile/favorites-preview.png)
- [Settings](profile/settings-preview.png)
- [Terms](profile/settings-terms-preview.png)
- [Support conversation](profile/support-preview.png)

### Location selection

- [Choose a location](location/location-selection-preview.png)

## Maintenance

- Put each new Flutter UI capture in the folder for its screen or flow.
- Use descriptive filenames and keep existing links stable.
- Update links when moving a file and verify its actual image bytes did not change.
- Distinguish visual demo captures from approved external design references.
- The root `README.md` should link to selected captures, not duplicate this entire index.
