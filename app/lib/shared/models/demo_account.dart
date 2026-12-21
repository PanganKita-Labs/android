import 'package:flutter/foundation.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Case-insensitive lookup key shared by sign-in and profile editing.
extension type AccountEmail._(String value) {
  /// Normalizes the address without changing the displayed profile.
  new(String input) : this._(input.trim().toLowerCase());
}

/// Session-only identities and saved items. No credentials are kept here.
/// Only the opt-in role and notification switches are device preferences.
class DemoAccount extends ChangeNotifier {
  /// Creates the two profiles offered in the social account picker.
  new() {
    _profiles.addAll([
      _current,
      _Profile(
        'nadia',
        providers.last,
        AccountRole.merchant,
        DemoFood.buns.merchant,
      ),
    ]);
  }

  /// Optional platform store. Credentials and contact inputs stay in memory.
  SharedPreferencesAsync? preferences;

  /// Initial photo used by the profile and editor.
  static const defaultAvatar = 'assets/prototype/avatar.webp';
  static const _roleKey = 'pangankita.role.vincent';

  final _profiles = <_Profile>[];
  _Profile _current = _Profile(
    'vincent',
    providers.first,
    null,
    'Toko Roti Sore',
  );
  int _serial = 0;
  AccountRole _active = AccountRole.buyer;
  AccountRole? _remembered;
  Future<void>? _loadingRole;

  /// Stable, non-personal key for this profile's orders and other session data.
  String get identity => _current.id;

  /// Display name.
  String get name => _current.details.name;

  /// Local contact address.
  String get email => _current.details.email;

  /// Optional phone number.
  String get phone => _current.details.phone;

  /// Asset path of the selected photo.
  String get avatar => _current.details.avatar;

  /// Current store name, including an unsubmitted registration name.
  String get storeName => _current.store;

  set storeName(String value) {
    if (_current.store == value) return;
    _current.store = value;
    notifyListeners();
  }

  set phone(String value) {
    updateProfile((name: name, email: email, phone: value, avatar: avatar));
  }

  /// Fixed labels prevent edited contact fields appearing after sign-out.
  static const providers = <ProfileDetails>[
    (
      name: 'Vincent',
      email: 'vincent@example.com',
      phone: '',
      avatar: defaultAvatar,
    ),
    (
      name: 'Nadia',
      email: 'mawar@example.com',
      phone: '',
      avatar: defaultAvatar,
    ),
  ];

  /// Detaches the active profile before returning to sign-in.
  void signOut() {
    _current =
        _Profile(
            '',
            (name: '', email: '', phone: '', avatar: defaultAvatar),
            AccountRole.buyer,
            '',
          )
          ..favorites.clear()
          ..stores.clear();
    _active = AccountRole.buyer;
    notifyListeners();
  }

  _Profile? _lookup(AccountEmail address) {
    final normalized = address.value;
    final index = providers.indexWhere((p) => p.email == normalized);
    if (index >= 0) return _profiles[index];
    return _profiles
        .where((p) => AccountEmail(p.details.email) == address)
        .firstOrNull;
  }

  /// Registration requires an address that is new to the session.
  bool registered(AccountEmail email) => _lookup(email) != null;

  /// Profile edits may retain the current account's own address.
  bool emailInUse(AccountEmail email) {
    final match = _lookup(email);
    return match != null && match != _current;
  }

  /// Updates the current identity without storing contact details on disk.
  void updateProfile(ProfileDetails details) {
    if (emailInUse(AccountEmail(details.email))) return;
    _current.details = details;
    notifyListeners();
  }

  /// Whether the selected profile is using the merchant tools.
  bool get isMerchant => _active == AccountRole.merchant;

  /// Only the dual-role profile has a choice of destination.
  bool get canSwitch => _current.role == null;

  /// Whether the current profile has opted into a remembered role.
  bool get remembersRole => canSwitch && _remembered != null;

  /// Activate a verified registration or a fixture entered by email.
  /// A new email without signup starts on the buyer side.
  void open(String address, {Registration? registration}) {
    final normalized = AccountEmail(address);
    final known = _lookup(normalized);
    if (known == null) {
      _current = _newProfile(normalized, registration);
      _profiles.add(_current);
    } else {
      _current = known;
      // Verified provider signup selects the requested side while retaining
      // prior profile state. Sign-in alone never changes eligibility.
      if (registration != null && known.role != null) {
        known.role = registration.role;
      }
    }
    _active =
        registration?.role ?? _current.role ?? _remembered ?? AccountRole.buyer;
    notifyListeners();
  }

  _Profile _newProfile(AccountEmail address, Registration? registration) {
    final normalized = address.value;
    final role = registration?.role ?? AccountRole.buyer;
    final shop = role == AccountRole.merchant;
    final title = registration?.name.trim() ?? '';
    final fallbackName = normalized.split('@').first;
    return _Profile(
      '${role.name}${++_serial}',
      (
        name: shop || title.isEmpty ? fallbackName : title,
        email: normalized,
        phone: '',
        avatar: defaultAvatar,
      ),
      role,
      shop && title.isNotEmpty ? title : DemoFood.buns.merchant,
    );
  }

  /// Restore the saved role before routing when storage is available.
  Future<void> restoreRole() => _loadingRole ??= _readRole();

  Future<void> _readRole() async {
    try {
      final data = await preferences?.getAll(allowList: {_roleKey});
      _remembered = AccountRole.values
          .where((role) => role.name == data?[_roleKey])
          .firstOrNull;
    } on Exception {
      debugPrint('Unable to read role preference.');
    }
  }

  /// Switches the active side without changing the device preference.
  void switchRole() {
    if (!canSwitch) return;
    _active = isMerchant ? AccountRole.buyer : AccountRole.merchant;
    notifyListeners();
  }

  /// Clears a previously remembered role when the box is unchecked.
  Future<void> choose(AccountRole role, {required bool remember}) async {
    if (!canSwitch) return;
    if (_active != role) switchRole();
    final choice = remember ? role : null;
    if (_loadingRole != null && choice == _remembered) return;
    _loadingRole = Future<void>.value();
    _remembered = choice;
    try {
      if (choice == null) {
        await preferences?.remove(_roleKey);
      } else {
        await preferences?.setString(_roleKey, choice.name);
      }
    } on Exception {
      debugPrint('Unable to persist role preference.');
    }
  }

  /// Saved food IDs for the current profile.
  Set<String> get favorites => Set.unmodifiable(_current.favorites);

  /// Whether the listing is saved by the active user.
  bool isFavorite(DemoFood food) => _current.favorites.contains(food.id);

  /// Toggles a listing and refreshes all observing screens.
  void toggleFavorite(DemoFood food) => _toggle(_current.favorites, food.id);

  /// Whether this store is saved, independent of its individual products.
  bool isFavoriteStore(StoreName store) => _current.stores.contains(store);

  /// Updates a store's saved state.
  void toggleFavoriteStore(StoreName store) => _toggle(_current.stores, store);

  void _toggle<T>(Set<T> set, T value) {
    if (!set.remove(value)) {
      final _ = set.add(value);
    }
    notifyListeners();
  }

  final _channels = <NoticeChannel, bool>{};
  Future<void>? _loadingChannels;

  /// Orders and messages start enabled. Promotions require opting in.
  bool enabled(NoticeChannel channel) =>
      _channels[channel] ?? channel != NoticeChannel.promotions;

  /// Loads only whitelisted preferences. A tap during loading wins.
  Future<void> restoreChannels() => _loadingChannels ??= _readChannels();

  Future<void> _readChannels() async {
    const channels = NoticeChannel.values;
    try {
      final saved = await preferences?.getAll(
        allowList: {for (final channel in channels) channel._key},
      );
      for (final channel in channels) {
        if (saved?[channel._key] case final bool enabled) {
          final _ = _channels.putIfAbsent(channel, () => enabled);
        }
      }
    } on Exception {
      debugPrint('Unable to read notification settings.');
    }
  }

  /// Saves the current choice locally without enabling any push service.
  Future<void> setEnabled(
    NoticeChannel channel, {
    required bool enabled,
  }) async {
    _channels[channel] = enabled;
    try {
      await preferences?.setBool(channel._key, enabled);
    } on Exception {
      debugPrint('Unable to persist notification setting.');
    }
  }

  /// The first two notices start unread for the profile with seeded orders.
  bool get hasUnreadNotices =>
      identity == 'vincent' &&
      !(_current.readNotices.contains(0) && _current.readNotices.contains(1));

  /// Notification IDs already opened by this profile.
  Set<int> get readNotices => Set.unmodifiable(_current.readNotices);

  /// Records a single tap or a mark-all action in memory.
  void markRead(Iterable<int> ids) {
    _current.readNotices.addAll(ids);
    notifyListeners();
  }
}

/// Role supported by a local profile, independent of server authentication.
enum AccountRole {
  /// Browse, save and order food.
  buyer,

  /// Manage a store and its offers.
  merchant,
}

/// Local delivery preferences. Existing notices remain available in the inbox.
enum NoticeChannel {
  /// Payment and pickup updates.
  orders,

  /// Store conversations.
  messages,

  /// Offers and promotions.
  promotions;

  String get _key => 'pangankita.notifications.$name';
}

/// Non-secret fields passed between the registration and verification forms.
typedef Registration = ({AccountRole role, String name, String email});

/// Editable fields retained only for this app session.
typedef ProfileDetails = ({
  String name,
  String email,
  String phone,
  String avatar,
});

class _Profile {
  new(this.id, this.details, this.role, this.store);

  final String id;
  ProfileDetails details;
  AccountRole? role;
  String store;
  final Set<String> favorites = {
    DemoFood.buns.id,
    DemoFood.garlicBread.id,
    DemoFood.roti.id,
  };
  final Set<StoreName> stores = {DemoFood.buns.store};
  final readNotices = <int>{};
}
