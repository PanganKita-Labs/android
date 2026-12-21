import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_account.dart';

const Color _ink = PanganKitaColors.inkDeep;
const _photoRadius = 92.0;
const _labelStyle = TextStyle(
  fontFamily: PanganKitaTheme.bodyFontFamily,
  fontSize: 14,
  fontWeight: FontWeight.w500,
  color: Color(0xFF53617B),
);
const _fieldBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(9)),
  borderSide: BorderSide(color: Color(0xFFD5DDE5)),
);
const _focusedFieldBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(9)),
  borderSide: BorderSide(color: PanganKitaColors.brandPrimaryStrong),
);
final _emailShape = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

/// Edits a profile in the current app session.
class EditProfilePage extends StatefulWidget {
  /// Creates the illustrative form.
  const new({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

/// Keeps a draft separate from the session until validation succeeds.
class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  String _avatar = DemoAccount.defaultAvatar;

  @override
  void initState() {
    super.initState();
    final account = DemoSession.read(context)?.account;
    _name.text = account?.name ?? 'Vincent';
    _email.text = account?.email ?? 'vincent@example.com';
    _phone.text = account?.phone ?? '';
    _avatar = account?.avatar ?? DemoAccount.defaultAvatar;
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    DemoSession.read(context)?.account.updateProfile((
      name: _name.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
      avatar: _avatar,
    ));
    Navigator.maybePop(context).ignore();
  }

  Future<void> _choosePhoto() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (final asset in [
                DemoAccount.defaultAvatar,
                'assets/prototype/welcome.webp',
                'assets/prototype/buns.webp',
              ])
                IconButton(
                  tooltip: translateDisplayText(sheet, 'Ubah Foto'),
                  onPressed: () => Navigator.pop(sheet, asset),
                  icon: CircleAvatar(
                    radius: 34,
                    backgroundImage: AssetImage(asset),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    if (mounted && choice != null) setState(() => _avatar = choice);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: PanganKitaColors.surfaceWarm,
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const _EditProfileHeader(),
          const SizedBox(height: 36),
          _EditPhotoControls(
            avatar: _avatar,
            onTap: () => _choosePhoto().ignore(),
          ),
          const SizedBox(height: 28),
          Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: const InputDecorationTheme(
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.all(16),
                enabledBorder: _fieldBorder,
                focusedBorder: _focusedFieldBorder,
              ),
            ),
            child: Form(
              key: _formKey,
              child: _ProfileFields(name: _name, email: _email, phone: _phone),
            ),
          ),
          const SizedBox(height: 26),
          I18nText('Keamanan', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          const _EditSecurityLink(),
          const SizedBox(height: 42),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: PanganKitaColors.brandPrimaryStrong,
              minimumSize: const Size.fromHeight(56),
              shape: const StadiumBorder(),
            ),
            onPressed: _save,
            child: const I18nText('Simpan Perubahan'),
          ),
        ],
      ),
    ),
  );
}

/// Shows the edit-profile title and return navigation.
class _EditProfileHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton.filledTonal(
        tooltip: translateDisplayText(context, 'Kembali ke Profil Saya'),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(11)),
          ),
        ),
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back, color: _ink),
      ),
      const SizedBox(width: 8),
      I18nText(
        'Edit Profil',
        style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: _ink),
      ),
    ],
  );
}

/// Shows the draft photo and opens the local picker.
class _EditPhotoControls extends StatelessWidget {
  const new({required this.avatar, required this.onTap});
  final String avatar;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Center(
        child: Stack(
          children: [
            CircleAvatar(
              radius: _photoRadius,
              backgroundImage: AssetImage(avatar),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: IconButton.filled(
                tooltip: translateDisplayText(context, 'Ubah Foto'),
                onPressed: onTap,
                icon: const Icon(Icons.camera_alt_outlined),
              ),
            ),
          ],
        ),
      ),
      Center(
        child: TextButton(
          onPressed: onTap,
          child: const I18nText(
            'Ubah Foto',
            style: TextStyle(decoration: TextDecoration.underline),
          ),
        ),
      ),
    ],
  );
}

/// Links the editor to the recovery flow.
class _EditSecurityLink extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    margin: EdgeInsets.zero,
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      leading: const Icon(Icons.lock_outline, color: _ink),
      title: I18nText(
        'Ubah Password',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () =>
          Navigator.pushNamed<void>(context, AppRoutes.recover).ignore(),
    ),
  );
}

/// Displays editable example profile fields without account persistence.
class _ProfileFields extends StatelessWidget {
  const new({required this.name, required this.email, required this.phone});
  final TextEditingController name;
  final TextEditingController email;
  final TextEditingController phone;

  String? _validateEmail(BuildContext context, String? value) {
    if (value == null || !_emailShape.hasMatch(value.trim())) {
      return translateDisplayText(context, 'Masukkan email yang valid.');
    }
    if (DemoSession.read(context)?.account.emailInUse(AccountEmail(value)) ??
        false) {
      return translateDisplayText(context, 'Email sudah digunakan.');
    }
    return null;
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const I18nText('Nama lengkap', style: _labelStyle),
      const SizedBox(height: 8),
      TextFormField(
        controller: name,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          hintText: translateDisplayText(context, 'Nama lengkap'),
        ),
        validator: (value) => value == null || value.trim().isEmpty
            ? translateDisplayText(context, 'Masukkan nama lengkap.')
            : null,
      ),
      const SizedBox(height: 24),
      const I18nText('Email', style: _labelStyle),
      const SizedBox(height: 8),
      TextFormField(
        controller: email,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: translateDisplayText(context, 'Email'),
        ),
        validator: (value) => _validateEmail(context, value),
      ),
      const SizedBox(height: 24),
      const I18nText('Nomor telepon', style: _labelStyle),
      const SizedBox(height: 8),
      TextFormField(
        controller: phone,
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
          hintText: translateDisplayText(context, 'Tambahkan nomor telepon'),
        ),
      ),
      const SizedBox(height: 6),
      I18nText(
        'Nomor telepon membantu toko menghubungimu.',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ],
  );
}
