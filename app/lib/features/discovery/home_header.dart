import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/discovery/home_cart_badge_scope.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/reference_icon.dart';

const _dotSize = 8.0;
const _avatarSize = 22.0;

/// Reference greeting and selected example area; no geolocation is collected.
class HomeHeader extends StatelessWidget {
  /// Shows [location] as an illustrative area in the home header.
  ///
  /// [onLocationTap] runs when the area affordance is activated; the caller
  /// owns navigation and any resulting application-state update.
  const new({required this.location, required this.onLocationTap, super.key});

  /// Area selected in the local preview.
  final String location;

  /// Invoked on an area tap; navigation is delegated to the caller.
  final VoidCallback onLocationTap;

  @override
  Widget build(BuildContext context) => Row(
    spacing: PanganKitaSpacing.sm,
    children: [
      const _HomeAvatarLink(),
      Expanded(
        child: _HomeLocationSummary(
          location: location,
          onLocationTap: onLocationTap,
        ),
      ),
      IconButton.filledTonal(
        tooltip: translateDisplayText(context, 'Keranjang'),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(7)),
          ),
        ),
        onPressed: () => Navigator.pushNamed<void>(context, AppRoutes.cart),
        icon: Badge.count(
          count: HomeCartBadgeScope.countOf(context),
          isLabelVisible: HomeCartBadgeScope.countOf(context) > 0,
          backgroundColor: const Color(0xFFAF0014),
          child: const ReferenceIcon('cart', size: 23),
        ),
      ),
      IconButton.filledTonal(
        tooltip: translateDisplayText(context, 'Notifikasi'),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(7)),
          ),
        ),
        onPressed: () =>
            Navigator.pushNamed<void>(context, AppRoutes.notifications),
        icon: Badge(
          isLabelVisible:
              DemoSession.maybeOf(context)?.account.hasUnreadNotices ?? true,
          smallSize: _dotSize,
          backgroundColor: const Color(0xFFAF0014),
          child: const ReferenceIcon('bell', size: 23),
        ),
      ),
    ],
  );
}

/// Opens the local profile preview from the home screen.
class _HomeAvatarLink extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => Navigator.pushNamed(context, AppRoutes.profile).ignore(),
    customBorder: const CircleBorder(),
    child: Tooltip(
      message: translateDisplayText(context, 'Buka profil'),
      child: CircleAvatar(
        radius: _avatarSize,
        backgroundImage: AssetImage(
          DemoSession.maybeOf(context)?.account.avatar ??
              'assets/prototype/avatar.webp',
        ),
      ),
    ),
  );
}

/// Displays the current example area and forwards location taps.
class _HomeLocationSummary extends StatelessWidget {
  const new({required this.location, required this.onLocationTap});

  final String location;
  final VoidCallback onLocationTap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 6),
      Text.rich(
        TextSpan(
          text: translateDisplayText(context, 'Selamat Pagi, '),
          children: [
            TextSpan(
              text: DemoSession.maybeOf(context)?.account.name ?? 'Vincent',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        style: const TextStyle(
          fontFamily: PanganKitaTheme.emphasisFontFamily,
          fontSize: 13,
          height: 1.26,
          letterSpacing: -.2,
          fontWeight: FontWeight.w600,
        ),
      ),
      const SizedBox(height: 1),
      Tooltip(
        message: translateDisplayText(context, 'Pilih lokasi'),
        child: InkWell(
          onTap: onLocationTap,
          child: Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 8),
            child: Row(
              spacing: PanganKitaSpacing.xs,
              children: [
                const ReferenceIcon('pin', size: 13),
                Expanded(
                  child: I18nText(
                    location,
                    style: const TextStyle(fontSize: 11, height: 1.3),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
