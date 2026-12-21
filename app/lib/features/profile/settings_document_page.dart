import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/account_app_bar.dart';

const Color _ink = PanganKitaColors.inkCool;
const _body = TextStyle(
  color: PanganKitaColors.textSecondaryCool,
  fontSize: 15,
  height: 1.4,
);

/// Concise account and service information opened from Settings.
class SettingsDocumentPage extends StatelessWidget {
  /// Shows which data the profile and device settings control.
  const new privacy({super.key}) : _privacy = true;

  /// Shows the three ordering and account reminders.
  const new terms({super.key}) : _privacy = false;

  final bool _privacy;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AccountAppBar(_privacy ? 'Privasi' : 'Ketentuan penggunaan'),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 53, 20, 32),
        children: [
          I18nText(
            _privacy ? 'Data di aplikasi' : 'Tentang layanan',
            style: Theme.of(context).textTheme.headlineLarge
                ?.copyWith(color: _ink, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          I18nText(
            _privacy ? 'Ringkasan penggunaan data' : 'Ringkasan untuk pengguna',
            style: _body,
          ),
          const SizedBox(height: 28),
          Card(
            color: Colors.white,
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _DocumentSections(privacy: _privacy),
            ),
          ),
        ],
      ),
    ),
  );
}

class _DocumentSections extends StatelessWidget {
  const new({required this.privacy});
  final bool privacy;

  static const _account = <({String title, String body})>[
    (
      title: 'Informasi akun',
      body: 'Kelola nama, foto, dan nomor telepon melalui Edit Profil.',
    ),
    (
      title: 'Di perangkat',
      body: 'Bahasa dan pilihan peran dapat diingat di perangkat ini.',
    ),
    (
      title: 'Keamanan akun',
      body: 'Jaga kerahasiaan kata sandi dan kode verifikasi akunmu.',
    ),
  ];

  static const _service = <({String title, String body})>[
    (title: 'Akun', body: 'Pilih Pembeli atau Mitra Toko sesuai kebutuhanmu.'),
    (
      title: 'Pesanan dan pembayaran',
      body:
          'Periksa jumlah, total, metode pembayaran, dan batas '
          'pengambilan sebelum memesan.',
    ),
    (
      title: 'Informasi makanan',
      body:
          'Periksa bahan, alergen, dan petunjuk penyimpanan dari '
          'toko sebelum memesan.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sections = privacy ? _account : _service;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, section) in sections.indexed) ...[
          if (index > 0)
            const Divider(height: 28, color: PanganKitaColors.borderNeutral),
          I18nText(
            section.title,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: _ink, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 11),
          I18nText(section.body, style: _body),
        ],
      ],
    );
  }
}
