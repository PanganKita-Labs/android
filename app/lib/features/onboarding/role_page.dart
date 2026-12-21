import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/onboarding/account_flow.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_account.dart';

const Color _ink = PanganKitaColors.inkCool;
const _noteSize = 13.0;
const _titleSize = 30.0;
const _gap = 16.0;
const _cardTitleSize = 20.0;
const _cardSubtitleSize = 14.0;
const _illustrationSize = 74.0;
const _breadAngle = 0.45;
const _support = TextStyle(
  color: PanganKitaColors.textSecondaryCool,
  fontSize: 15,
);

/// Account type before signup, or a role choice for a dual-role identity.
class RolePage extends StatefulWidget {
  /// Creates the chooser with an optional signup destination.
  const new({this.registration = false, super.key});

  /// True when the next screen should collect details for a new account.
  final bool registration;

  @override
  State<RolePage> createState() => _RolePageState();
}

class _RolePageState extends State<RolePage> {
  bool? _remember;
  bool _busy = false;

  Future<void> _pick(AccountRole role) async {
    if (_busy) return;
    if (widget.registration) {
      await Navigator.pushNamed<void>(
        context,
        AppRoutes.registerDetails,
        arguments: role,
      );
      return;
    }
    final account = DemoSession.read(context)?.account;
    _busy = true;
    await account?.choose(role, remember: _remember ?? account.remembersRole);
    if (!mounted || !(ModalRoute.isCurrentOf(context) ?? false)) return;
    AccountFlow.home(
      context,
      merchant: account?.isMerchant ?? role == AccountRole.merchant,
    );
  }

  @override
  Widget build(BuildContext context) {
    final remember =
        _remember ??
        DemoSession.maybeOf(context)?.account.remembersRole ??
        false;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _RoleBack(),
                    const SizedBox(height: 16),
                    _RoleHeading(registration: widget.registration),
                    if (!widget.registration)
                      _RememberChoice(
                        value: remember,
                        onChanged: (value) => setState(() => _remember = value),
                      ),
                    for (final role in AccountRole.values)
                      _RoleCard(
                        role: role,
                        onPressed: () => _pick(role).ignore(),
                      ),
                    const Spacer(flex: 2),
                    I18nText(
                      widget.registration
                          ? 'Isi detail akun setelah memilih peran.'
                          : 'Kamu bisa berganti peran lewat Profil.',
                      textAlign: TextAlign.center,
                      style: _support.copyWith(fontSize: _noteSize),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleBack extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Align(
    alignment: Alignment.centerLeft,
    child: BackButton(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(Colors.white),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)),
          ),
        ),
      ),
    ),
  );
}

class _RoleHeading extends StatelessWidget {
  const new({required this.registration});

  final bool registration;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 18),
      I18nText(
        registration ? 'Daftar sebagai siapa?' : 'Masuk sebagai siapa?',
        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
          color: _ink,
          fontSize: _titleSize,
          fontWeight: FontWeight.bold,
          letterSpacing: -1,
        ),
      ),
      const SizedBox(height: 8),
      I18nText(
        registration
            ? 'Pilih jenis akun yang ingin kamu buat.'
            : 'Pilih peran yang ingin kamu gunakan.',
        style: _support,
      ),
      SizedBox(height: registration ? _gap * 2 : _gap),
    ],
  );
}

class _RememberChoice extends StatelessWidget {
  const new({required this.value, required this.onChanged});
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: InkWell(
      onTap: () => onChanged(!value),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: kMinInteractiveDimension),
        child: Row(
          children: [
            Checkbox(
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              value: value,
              onChanged: (_) => onChanged(!value),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
            ),
            const Expanded(
              child: I18nText(
                'Ingat pilihan saya di perangkat ini',
                style: TextStyle(color: _ink, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _RoleCard extends StatelessWidget {
  const new({required this.role, required this.onPressed});
  final AccountRole role;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final merchant = role == AccountRole.merchant;
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: PanganKitaColors.borderNeutral),
        borderRadius: BorderRadius.all(Radius.circular(22)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 26),
          child: Row(
            children: [
              _RoleArt(merchant: merchant),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    I18nText(
                      merchant ? 'Mitra Toko' : 'Pembeli',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: _ink,
                        fontSize: _cardTitleSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    I18nText(
                      merchant
                          ? 'Kelola stok dan pesanan.'
                          : 'Cari dan pesan makanan.',
                      style: _support.copyWith(fontSize: _cardSubtitleSize),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, size: 18, color: _ink),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleArt extends StatelessWidget {
  const new({required this.merchant});
  final bool merchant;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: _illustrationSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const CircleAvatar(
            radius: 36,
            backgroundColor: PanganKitaColors.savingsSurface,
          ),
          const Positioned(
            bottom: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFDDEADA),
                borderRadius: BorderRadius.all(Radius.elliptical(32, 4)),
              ),
              child: SizedBox(width: 70, height: 6),
            ),
          ),
          if (merchant) const _StoreArt() else const _BagArt(),
        ],
      ),
    ),
  );
}

class _Stripe extends StatelessWidget {
  const new({this.white = false});
  final bool white;

  @override
  Widget build(BuildContext context) => Expanded(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: white ? Colors.white : PanganKitaColors.brandPrimaryStrong,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(6)),
      ),
      child: const SizedBox.expand(),
    ),
  );
}

class _StoreArt extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Stack(
    alignment: Alignment.center,
    children: [
      Positioned(
        bottom: 6,
        child: ColoredBox(
          color: Color(0xFFFFC65E),
          child: SizedBox(
            width: 56,
            height: 41,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.window, size: 26, color: Colors.white),
                Icon(
                  Icons.door_front_door,
                  size: 26,
                  color: PanganKitaColors.brandPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
      _Awning(),
    ],
  );
}

class _BagArt extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Stack(
    alignment: Alignment.center,
    children: [
      Positioned(
        top: 0,
        left: 4,
        child: Icon(
          Icons.eco,
          size: 40,
          color: PanganKitaColors.highlightGreen,
        ),
      ),
      Positioned(top: 0, right: 14, child: _Bread()),
      Positioned(
        bottom: 6,
        child: ColoredBox(
          color: Color(0xFFFFD573),
          child: SizedBox(
            width: 55,
            height: 38,
            child: Icon(Icons.eco, color: PanganKitaColors.brandPrimary),
          ),
        ),
      ),
      Positioned(
        bottom: 6,
        right: 5,
        child: ColoredBox(
          color: Color(0xFFF69C25),
          child: SizedBox(height: 38, width: 10),
        ),
      ),
    ],
  );
}

class _Awning extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Stack(
    alignment: Alignment.center,
    children: [
      Positioned(
        top: 7,
        child: SizedBox(
          width: 66,
          height: 24,
          child: Row(
            children: [
              _Stripe(),
              _Stripe(white: true),
              _Stripe(),
              _Stripe(white: true),
              _Stripe(),
            ],
          ),
        ),
      ),
      Positioned(
        top: 3,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: PanganKitaColors.brandPrimaryStrong,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
          child: SizedBox(width: 61, height: 7),
        ),
      ),
    ],
  );
}

class _Bread extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Transform.rotate(
    angle: _breadAngle,
    child: const DecoratedBox(
      decoration: BoxDecoration(
        color: Color(0xFFFFAC3B),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: SizedBox(
        width: 18,
        height: 47,
        child: Icon(Icons.menu, size: 16, color: Color(0xFFEE8523)),
      ),
    ),
  );
}
