import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_mode_header.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/format_rupiah.dart';
import 'package:pangankita/shared/models/mock_order.dart';
import 'package:pangankita/shared/paired_actions.dart';

part 'merchant_pickup_used.dart';
part 'pickup_camera_permission.dart';
part 'pickup_complete.dart';
part 'pickup_header.dart';
part 'pickup_matched.dart';

const double _pageGutter = PanganKitaSpacing.md;
const double _sectionSpacing = PanganKitaSpacing.lg;
const double _itemSpacing = PanganKitaSpacing.sm;
const _invalidCode = 'Masukkan 6 digit kode pengambilan.';
const _mismatchCode = 'Kode pengambilan tidak ditemukan.';
final _sixAsciiDigits = RegExp(r'^[0-9]{6}$');
const _uncertainCode = '000001';

class _PickupReceipt extends InheritedWidget {
  const new({required this.order, required super.child});

  final MockOrder order;

  @override
  bool updateShouldNotify(_PickupReceipt oldWidget) => order != oldWidget.order;
}

extension _PickupLocale on BuildContext {
  MockOrder get receipt {
    final scope = dependOnInheritedWidgetOfExactType<_PickupReceipt>();
    if (scope == null) throw StateError('Missing pickup receipt');
    return scope.order;
  }

  String get packages => pickupStrings.merchantFinalPackages(receipt.quantity);
  String get payment => switch (receipt.paymentMethod) {
    'QRIS' => 'Pembayaran QRIS',
    'Bayar di toko' => 'Pembayaran di toko',
    final method =>
      '${pickupStrings.uiPayment} · ${translateDisplayText(this, method)}',
  };
  String get itemSummary => receipt.lines
      .map(
        (line) =>
            '${pickupStrings.merchantFinalPackages(line.quantity)} · '
            '${line.food.title}',
      )
      .join('\n');
  String get shownCode {
    const half = _codeLength ~/ 2;
    return '${receipt.code.substring(0, half)} ${receipt.code.substring(half)}';
  }

  AppLocalizations get pickupStrings =>
      i18n ?? lookupAppLocalizations(const Locale('id'));
}

enum _PickupView { entry, camera, matched, complete, used, uncertain }

/// Matches the local buyer receipt and confirms a single handoff.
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
  DemoSession? _local;
  late final DemoSession _store =
      DemoSession.read(context) ?? (_local = DemoSession());
  late final Object? _requestedId = ModalRoute.settingsOf(context)?.arguments;
  late MockOrder? _selected = _selectedOrder();

  MockOrder? _selectedOrder() {
    if (_requestedId != null) {
      return _store.merchantOrders
          .where((o) => o.id == _requestedId)
          .firstOrNull;
    }
    return _store.merchantOrders
            .where((order) => order.status == OrderStage.ready)
            .firstOrNull ??
        _store.byCode('482631') ??
        _store.merchantOrders.firstOrNull;
  }

  @override
  void dispose() {
    _local?.dispose();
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

  MockOrder? _matchingOrder(String code) {
    final order = _store.byCode(code);
    if (_requestedId != null && order?.id != _requestedId) return null;
    if (order?.status == OrderStage.canceled) return null;
    return order;
  }

  void _check() {
    final code = _code.text;
    if (code.length != _codeLength || !_sixAsciiDigits.hasMatch(code)) {
      _showCodeError(_invalidCode);
      return;
    }
    if (_requestedId == null && code == _uncertainCode) {
      _show(_PickupView.uncertain);
      return;
    }
    final order = _matchingOrder(code);
    if (order == null) {
      _showCodeError(_mismatchCode);
      return;
    }
    if (order.status == OrderStage.preparing) {
      _showCodeError('Pesanan masih disiapkan.');
      return;
    }
    _selected = order;
    _show(
      order.status == OrderStage.collected
          ? _PickupView.used
          : _PickupView.matched,
    );
  }

  void _scan() {
    final selected = _selected;
    if (selected == null) return;
    final order = _matchingOrder(selected.code);
    if (order == null || order.status != OrderStage.ready) {
      _show(_PickupView.camera);
      return;
    }
    _code.text = order.code;
    _show(_PickupView.entry);
  }

  void _refreshStatus() {
    final order = _selected;
    if (order == null) return;
    _code.text = order.code;
    _check();
    if (_error != null) setState(() => _view = _PickupView.entry);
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
    final order = _selected;
    if (_view != _PickupView.matched || order == null) return;
    if (!_store.collect(order.code)) {
      _refreshStatus();
      return;
    }
    _show(_PickupView.complete);
  }

  void _returnToOrders() {
    Navigator.maybePop(context).ignore();
  }

  void _showSummary() {
    final order = _selected;
    if (order == null) return;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const I18nText('Rincian pesanan'),
        content: SingleChildScrollView(
          child: _PickupReceipt(
            order: order,
            child: _CompletionSummary(duplicate: _view == _PickupView.used),
          ),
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
    _PickupView.entry || _PickupView.camera => 'Verifikasi pengambilan',
    _PickupView.used => context.pickupStrings.merchantCheckTitle,
    _PickupView.matched => 'Verifikasi Pengambilan',
    _PickupView.complete || _PickupView.uncertain => 'Status pengambilan',
  };

  @override
  Widget build(BuildContext context) {
    final order = _selected;
    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: I18nText(_heading)),
        body: Center(
          child: Text(context.pickupStrings.merchantOrdersReadyEmpty),
        ),
      );
    }
    return _PickupReceipt(
      order: order,
      child: _VerificationLayout(
        scroll: _scroll,
        heading: _heading,
        onCheck: _check,
        invalid: _error != null,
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
            onToggleCamera: _scan,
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
          _PickupView.uncertain => _PickupUncertain(onRefresh: _refreshStatus),
        },
      ),
    );
  }
}

class _VerificationLayout extends StatelessWidget {
  const new({
    required this.scroll,
    required this.heading,
    required this.view,
    required this.content,
    required this.onCheck,
    required this.invalid,
  });

  final ScrollController scroll;
  final String heading;
  final _PickupView view;
  final Widget content;
  final VoidCallback onCheck;
  final bool invalid;
  String get _label => invalid ? 'Periksa lagi' : 'Periksa kode';

  @override
  Widget build(BuildContext context) => Scaffold(
    bottomNavigationBar: view == _PickupView.entry || view == _PickupView.camera
        ? Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.all(_pageGutter),
              child: FilledButton(
                style: FilledButton.styleFrom(shape: const StadiumBorder()),
                onPressed: onCheck,
                child: I18nText(_label),
              ),
            ),
          )
        : null,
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
