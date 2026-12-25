# Changelog

Noteworthy changes to PanganKita Android are recorded here. Entries follow
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) conventions;
versions use [Semantic Versioning](https://semver.org/).

## [Unreleased]

### [0.1.2-beta.1](docs/releases/0.1.2-beta.1.md) · Android build 4

#### Added

- Choose different optional extras for each package of the same meal.
- See the package count on the Home cart icon when the cart has items.

#### Changed

- Updated the welcome illustration and navigation. Buyer and merchant
  tabs now use matching outlined icons and bar heights.
- Refined the pickup code ticket, payment method marks, pickup details,
  cancellation reasons and delete actions. Removed the duplicate settings
  shortcut from the profile.
- Refreshed the walkthrough and screenshot catalog, including one checkout
  followed through merchant handoff and buyer order history.

## [0.1.1-beta.1](https://github.com/PanganKita-Labs/android/releases/tag/v0.1.1-beta.1) · 2026-12-22

Android build 3 · [Tester notes](docs/releases/0.1.1-beta.1.md)

#### Added

- Seller previews for store setup, results, creating and copying offers,
  ingredient and allergen entry, final review and pickup verification.
- Empty, offline, loading and retry states for surplus listings.

#### Changed

- Moved the nearby map to the bottom navigation and notifications to the
  Home bell. Connected promotions to pickup details and clarified checkout,
  account forms and settings.
- Unified offer scheduling checks and tightened draft handoffs between screens.
- Compressed native libraries in the universal APK, switched two images to
  lossless WebP, excluded superseded artwork and reduced offer editor rebuilds.
- Made localization generation reproducible and verified test identities
  across six Flutter shards.

## [0.1.0-beta.1](https://github.com/PanganKita-Labs/android/releases/tag/v0.1.0-beta.1) · 2026-11-11

### Added

- Prepared the Android `v0.1.0-beta.1` testing prerelease workflow with
  manual approval, signed APK preparation, checksums and draft publication.
- Documented Apache-2.0 code licensing, contributor and maintainer attribution,
  third-party asset review, and responsible AI-assisted contributions.
- Welcomed documentation, accessibility, research and internationalization
  contributions for the Indonesia-first Flutter demonstration.

### Notes

- The app remains a local, fixture-backed educational and research prototype.
  It does not support live authentication, merchant listings, inventory
  reservations, payments or pickup confirmations.
- See the [tester notes](docs/releases/0.1.0-beta.1.md).
