import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_mode_header.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

part 'pickup_camera_permission.dart';
part 'pickup_header.dart';
part 'pickup_matched.dart';
part 'pickup_complete.dart';
part 'merchant_pickup_used.dart';

const double _pageGutter = PanganKitaSpacing.md;
const double _sectionSpacing = PanganKitaSpacing.lg;
const double _itemSpacing = PanganKitaSpacing.sm;
const _fixtureNumber = '#DEMO-VER-1042';
const _matchingCode = '000000';
const _invalidCode = 'Masukkan 6 digit kode contoh.';
const _mismatchCode = 'Kode tidak ditemukan dalam contoh toko ini.';
final _sixAsciiDigits = RegExp(r'^[0-9]{6}$');
const _uncertainCode = '000001';
const _shownMatchingCode = '000 000';
const _previewPrice = 'Rp30.000';
const _demoNotice = 'Pratinjau offline · hanya pesanan dan kode contoh';

extension _PickupLocale on BuildContext {
  AppLocalizations get pickupStrings =>
      i18n ?? lookupAppLocalizations(const Locale('id'));
}

enum _PickupView { entry, camera, matched, complete, used, uncertain }

/// Illustrates merchant pickup checks with synthetic, route-local examples.
///
/// No customer code is validated and no order, payment or stock is updated.
class MerchantPickupVerificationPage extends StatefulWidget {
  /// Creates the manual-entry demonstration without accessing device services.
  const new({super.key});

  @override
  State<MerchantPickupVerificationPage> createState() =>
      _MerchantPickupVerificationPageState();
}

class _MerchantPickupVerificationPageState
    extends State<MerchantPickupVerificationPage> {
  final _code = TextEditingController();
  final _scroll = ScrollController();
  _PickupView _view = _PickupView.entry;
  String? _error;
  var _sampleUsed = false;

  @override
  void dispose() {
    _code.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _show(_PickupView view) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _view = view;
      _error = null;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _check() {
    final code = _code.text;
    if (code.length != _codeLength || !_sixAsciiDigits.hasMatch(code)) {
      _showCodeError(_invalidCode);
      return;
    }
    if (code == _matchingCode) {
      _show(_sampleUsed ? _PickupView.used : _PickupView.matched);
      return;
    }
    if (code == _uncertainCode) {
      _show(_PickupView.uncertain);
      return;
    }

    _showCodeError(_mismatchCode);
  }

  void _showCodeError(String message) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _error = message);
  }

  void _clearError() {
    if (_error != null) setState(() => _error = null);
  }

  void _changeCode() {
    _code.clear();
    _show(_PickupView.entry);
  }

  void _retryCamera() {
    _code.clear();
    _show(_PickupView.camera);
  }

  void _confirm() {
    if (_sampleUsed || _view != _PickupView.matched) return;
    _sampleUsed = true;
    _show(_PickupView.complete);
  }

  void _returnToOrders() {
    Navigator.maybePop(context).ignore();
  }

  void _showSummary() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const I18nText('Rincian pesanan contoh'),
        content: SingleChildScrollView(
          child: _CompletionSummary(duplicate: _view == _PickupView.used),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _changeCode();
            },
            child: const I18nText('Periksa kode lain'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const I18nText('Tutup'),
          ),
        ],
      ),
    ).ignore();
  }

  String get _heading => switch (_view) {
    _PickupView.entry || _PickupView.camera => 'Cek kode pengambilan',
    _PickupView.used => context.pickupStrings.merchantCheckTitle,
    _PickupView.matched => 'Verifikasi Pengambilan',
    _PickupView.complete || _PickupView.uncertain => 'Status pengambilan',
  };

  @override
  Widget build(BuildContext context) => _VerificationLayout(
    scroll: _scroll,
    heading: _heading,
    view: _view,
    content: switch (_view) {
      _PickupView.entry || _PickupView.camera => _PickupCodeEntry(
        form: _CodeInput(
          controller: _code,
          error: _error,
          onChanged: _clearError,
          onCheck: _check,
        ),
        cameraUnavailable: _view == _PickupView.camera,
        onToggleCamera: () => _show(
          _view == _PickupView.camera ? _PickupView.entry : _PickupView.camera,
        ),
      ),
      _PickupView.matched => _PickupMatched(
        onChangeCode: _changeCode,
        onConfirm: _confirm,
      ),
      _PickupView.complete => _PickupComplete(
        onReturn: _returnToOrders,
        onDetails: _showSummary,
      ),
      _PickupView.used => _MerchantPickupUsed(
        controller: _code,
        onChangeCode: _changeCode,
        onScan: _retryCamera,
        onDetails: _showSummary,
      ),
      _PickupView.uncertain => const _PickupUncertain(),
    },
  );
}

class _VerificationLayout extends StatelessWidget {
  const new({
    required this.scroll,
    required this.heading,
    required this.view,
    required this.content,
  });

  final ScrollController scroll;
  final String heading;
  final _PickupView view;
  final Widget content;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        controller: scroll,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.only(bottom: _sectionSpacing),
        children: [
          if (view == _PickupView.used) ...[
            MerchantModeHeader(title: heading),
            const Divider(height: 1, color: PanganKitaColors.borderNeutral),
          ] else
            _PickupHeader(title: heading, matched: view == _PickupView.matched),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: _pageGutter),
            child: content,
          ),
        ],
      ),
    ),
  );
}
