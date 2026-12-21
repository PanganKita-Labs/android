import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_bottom_navigation.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/format_rupiah.dart';

part 'merchant_results_week.dart';

const _ink = Color(0xFF142638);
const _muted = Color(0xFF657181);
const _green = Color(0xFF0D5D38);
const _border = Color(0xFFD8DDE1);
const _cream = Color(0xFFFAF6F0);
const _cardRadius = BorderRadius.all(Radius.circular(16));
const _selectedBorderWidth = 3.0;
const _unselectedBorderWidth = 1.0;
const _weekPeriod = 1;
const _customPeriod = 3;

AppLocalizations _strings(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Shows empty and synthetic weekly merchant results, never measured outcomes.
class MerchantResultsPage extends StatefulWidget {
  /// Creates the local merchant results preview.
  const new({super.key});

  @override
  State<MerchantResultsPage> createState() => _MerchantResultsPageState();
}

class _MerchantResultsPageState extends State<MerchantResultsPage> {
  int _period = 0;
  late final MerchantPreviewSession _session = MerchantPreviewSession.fromRoute(
    context,
  );
  DateTimeRange? _range;
  Future<void> _select(int index) async {
    if (index != _customPeriod) {
      setState(() => _period = index);
      return;
    }
    const yearWindow = 2;
    final year = DateTime.now().year;
    final value = await showDateRangePicker(
      context: context,
      firstDate: DateTime(year - yearWindow),
      lastDate: DateTime(year + yearWindow, DateTime.december, 31),
      initialDateRange: _range,
    );
    if (!mounted || value == null) return;
    setState(() {
      _range = value;
      _period = index;
    });
  }

  String _periodLabel() {
    if (_period == _weekPeriod) return _sampleWeekRange(context);
    final range = _range;
    if (_period != _customPeriod || range == null) {
      return _strings(context).merchantResultsPeriodExample;
    }
    final formatter = MaterialLocalizations.of(context);
    return [
      formatter.formatShortDate(range.start),
      formatter.formatShortDate(range.end),
    ].join(' – ');
  }

  Future<void> _choosePeriod() async {
    final strings = _strings(context);
    final labels = [
      strings.merchantResultsDay,
      strings.merchantResultsWeek,
      strings.merchantResultsMonth,
      strings.merchantResultsCustom,
    ];
    final selected = await showModalBottomSheet<int>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var index = 0; index < labels.length; index++)
                ListTile(
                  title: Text(labels[index]),
                  selected: _period == index,
                  onTap: () => Navigator.pop(sheetContext, index),
                ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || selected == null) return;
    await _select(selected);
  }

  @override
  Widget build(BuildContext context) {
    final showingWeek = _period == _weekPeriod;
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          children: [
            _ResultsHeader(session: _session),
            const SizedBox(height: 8),
            _PeriodTabs(
              selected: _period,
              onSelected: (index) => _select(index).ignore(),
            ),
            const SizedBox(height: 8),
            _ResultsPeriodButton(
              label: _periodLabel(),
              onPressed: () =>
                  (_period == _customPeriod
                          ? _select(_customPeriod)
                          : _choosePeriod())
                      .ignore(),
            ),
            const SizedBox(height: 8),
            if (showingWeek)
              const _MerchantResultsWeek()
            else ...[
              const _ResultsMetrics(),
              const SizedBox(height: 12),
              _EmptyResults(
                session: _session,
                onChoosePeriod: () => _choosePeriod().ignore(),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: MerchantBottomNavigation(
        session: _session,
        selectedIndex: 2,
      ),
    );
  }
}

class _ResultsPeriodButton extends StatelessWidget {
  const new({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: const Icon(Icons.calendar_today_outlined),
    label: Text(label),
    style: OutlinedButton.styleFrom(
      alignment: Alignment.centerLeft,
      foregroundColor: _ink,
      side: const BorderSide(color: _border),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
    ),
  );
}

class _ResultsHeader extends StatelessWidget {
  const new({required this.session});
  final MerchantPreviewSession session;

  @override
  Widget build(BuildContext context) {
    final strings = _strings(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.merchantResultsTitle,
                style: const TextStyle(
                  color: _ink,
                  fontFamily: PanganKitaTheme.emphasisFontFamily,
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                strings.merchantResultsStore,
                style: const TextStyle(color: _muted, fontSize: 15),
              ),
            ],
          ),
        ),
        IconButton.outlined(
          tooltip: strings.merchantResultsStoreButton,
          onPressed: () => Navigator.pushNamed<void>(
            context,
            AppRoutes.merchantStoreSetupPreview,
            arguments: session,
          ).ignore(),
          icon: const Icon(Icons.storefront_outlined),
        ),
      ],
    );
  }
}

class _ResultsMetrics extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final strings = _strings(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _ResultMetric(
              label: strings.merchantResultsRevenue,
              value: strings.merchantResultsUnavailable,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _ResultMetric(
              label: strings.merchantResultsPackages,
              value: strings.merchantResultsUnavailable,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _ResultMetric(
              label: strings.merchantResultsSaved,
              value: strings.merchantResultsUnavailable,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const new({required this.onChoosePeriod, required this.session});
  final MerchantPreviewSession session;

  final VoidCallback onChoosePeriod;

  @override
  Widget build(BuildContext context) {
    final strings = _strings(context);
    return Column(
      children: [
        const _ResultsIllustration(),
        const SizedBox(height: 8),
        Text(
          strings.merchantResultsEmptyTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _ink,
            fontFamily: PanganKitaTheme.emphasisFontFamily,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          strings.merchantResultsEmptyDescription,
          textAlign: TextAlign.center,
          style: const TextStyle(color: _muted, fontSize: 15),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              AppRoutes.merchantOrdersPreview,
              arguments: session,
            ),
            child: Text(strings.merchantResultsViewOrders),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: onChoosePeriod,
            child: Text(strings.merchantResultsChangePeriod),
          ),
        ),
        const SizedBox(height: 8),
        const _ResultsNotice(),
      ],
    );
  }
}

class _ResultsNotice extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: const BoxDecoration(
      color: Color(0xFFE8F4ED),
      borderRadius: _cardRadius,
    ),
    child: Row(
      children: [
        const Icon(Icons.info_outline, color: _green),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            _strings(context).merchantResultsDemoNotice,
            style: const TextStyle(color: _green),
          ),
        ),
      ],
    ),
  );
}

class _PeriodTabs extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final strings = _strings(context);
    final labels = [
      strings.merchantResultsDay,
      strings.merchantResultsWeek,
      strings.merchantResultsMonth,
      strings.merchantResultsCustom,
    ];
    return Row(
      children: [
        for (var index = 0; index < labels.length; index++)
          Expanded(
            child: Semantics(
              selected: selected == index,
              child: InkWell(
                onTap: () => onSelected(index),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: selected == index ? _green : _border,
                        width: selected == index
                            ? _selectedBorderWidth
                            : _unselectedBorderWidth,
                      ),
                    ),
                  ),
                  child: Text(
                    labels[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: selected == index ? _green : _muted,
                      fontWeight: selected == index
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ResultMetric extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minHeight: 86),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: _border),
      borderRadius: _cardRadius,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: _muted, fontSize: 12)),
        Text(
          value,
          style: const TextStyle(
            color: _ink,
            fontFamily: PanganKitaTheme.emphasisFontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _ResultsIllustration extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => const ExcludeSemantics(
    child: SizedBox(
      width: 94,
      height: 74,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Icon(Icons.schedule_outlined, size: 26, color: _muted),
          ),
          Positioned(
            left: 2,
            bottom: 0,
            child: CustomPaint(size: Size(64, 64), painter: _BarsPainter()),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Icon(
              Icons.shopping_bag_rounded,
              size: 48,
              color: Color(0xFFB5E3C5),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Icon(Icons.shopping_bag_outlined, size: 48, color: _green),
          ),
          Positioned(
            right: 14,
            bottom: 9,
            child: Icon(Icons.check, size: 18, color: _green),
          ),
        ],
      ),
    ),
  );
}

class _BarsPainter extends CustomPainter {
  const new();
  @override
  void paint(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = _green
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final fill = Paint()..color = const Color(0xFFC0E3CA);
    for (final bar in const [
      Rect.fromLTRB(5, 39, 17, 59),
      Rect.fromLTRB(25, 22, 37, 59),
      Rect.fromLTRB(45, 4, 57, 59),
    ]) {
      canvas
        ..drawRect(bar, fill)
        ..drawRect(bar, outline);
    }
    canvas.drawLine(const Offset(0, 60), const Offset(60, 60), outline);
  }

  @override
  bool shouldRepaint(_BarsPainter oldDelegate) => false;
}
