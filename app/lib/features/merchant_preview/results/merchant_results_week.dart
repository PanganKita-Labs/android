part of 'merchant_results_page.dart';

const _sampleWeek = [12, 10, 16, 8, 14, 15, 11];
const _sampleOffered = 112;
const _sampleValuePerPickup = 15000;
const _chartHeight = 78.0;
const _horizontalBarFlex = 5;
const _compactChartWidth = 310.0;
const _compactChartTextScale = 1.25;

final DateTime _sampleWeekStart = DateTime.utc(2026, 12, 7);
final int _sampleCollected = _sampleWeek.reduce((sum, value) => sum + value);
final int _samplePeak = _sampleWeek.reduce((a, b) => a > b ? a : b);
final double _sampleShare = _sampleCollected / _sampleOffered;

class _MerchantResultsWeek extends StatelessWidget {
  const new(this.session);
  final MerchantPreviewSession session;

  @override
  Widget build(BuildContext context) {
    final copy = _strings(context);
    final locale = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: PanganKitaSpacing.sm,
      children: [
        const _WeekProgress(),

        _WeekPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: PanganKitaSpacing.sm,
            children: [
              _WeekHeading(copy.merchantResultsWeekDaily),
              _WeekChart(locale: locale),
            ],
          ),
        ),
        _WeekUncollected(session),
        const _WeekSummary(),
      ],
    );
  }
}

class _WeekDataNotice extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Text(
    label,
    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: _muted),
  );
}

class _WeekHeading extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      label,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: _ink),
    ),
  );
}

class _WeekProgress extends StatelessWidget {
  const new();

  static const _countSize = 28.0;
  static const _countLineHeight = 1.1;

  TextStyle? _countStyle(BuildContext context) =>
      Theme.of(context).textTheme.displayMedium?.copyWith(
        color: Colors.white,
        fontSize: _countSize,
        height: _countLineHeight,
        fontWeight: FontWeight.w700,
      );

  @override
  Widget build(BuildContext context) {
    final copy = _strings(context);
    final locale = Localizations.localeOf(context).languageCode;
    final numbers = NumberFormat.decimalPattern(locale);
    final collected = numbers.format(_sampleCollected);
    final offered = numbers.format(_sampleOffered);
    final rate = NumberFormat.percentPattern(locale).format(_sampleShare);

    return _WeekPanel(
      background: _green,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PanganKitaSpacing.sm,
        children: [
          Semantics(
            header: true,
            child: Text(
              copy.merchantResultsWeekValue,
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Text(
            formatRupiah(_sampleCollected * _sampleValuePerPickup),
            style: _countStyle(context),
          ),
          _WeeklyRate(
            caption: copy.merchantResultsWeekOffered(collected, offered),
            rate: rate,
          ),
          LinearProgressIndicator(
            value: _sampleShare,
            minHeight: PanganKitaSpacing.sm,
            borderRadius: _cardRadius,
            color: PanganKitaColors.brandPrimary,
            backgroundColor: PanganKitaColors.borderNeutral,
            semanticsLabel: copy.merchantResultsWeekRate,
            semanticsValue: rate,
          ),
        ],
      ),
    );
  }
}

class _WeeklyRate extends StatelessWidget {
  const new({required this.caption, required this.rate});
  final String caption;
  final String rate;
  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    spacing: PanganKitaSpacing.sm,
    children: [
      Text(caption, style: const TextStyle(color: Colors.white)),
      Text(
        rate,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}

class _WeekUncollected extends StatelessWidget {
  const new(this.session);
  final MerchantPreviewSession session;

  void _openSurplus(BuildContext context) {
    Navigator.pushReplacementNamed<void, void>(
      context,
      AppRoutes.merchantSurplusPreview,
      arguments: session,
    ).ignore();
  }

  @override
  Widget build(BuildContext context) {
    final copy = _strings(context);
    final remaining = MaterialLocalizations.of(context)
        .formatDecimal(_sampleOffered - _sampleCollected);

    final label = Text(
      copy.merchantResultsWeekNotPicked(remaining),
      style: const TextStyle(color: _ink),
    );
    final action = TextButton.icon(
      onPressed: () => _openSurplus(context),
      style: TextButton.styleFrom(
        foregroundColor: _green,
        minimumSize: const Size(0, 48),
        alignment: AlignmentDirectional.centerStart,
      ),
      icon: const Icon(Icons.arrow_forward),
      iconAlignment: IconAlignment.end,
      label: Text(
        copy.merchantResultsWeekReviewOffers,
        textAlign: TextAlign.start,
      ),
    );
    return _WeekPanel(
      background: PanganKitaColors.urgencySurface,
      child: LayoutBuilder(
        builder: (context, bounds) {
          if (_needsRoomierWeekLayout(context, bounds)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [label, action],
            );
          }
          return Row(
            children: [
              Expanded(child: label),
              Flexible(child: action),
            ],
          );
        },
      ),
    );
  }
}

class _WeekChart extends StatelessWidget {
  const new({required this.locale});

  final String locale;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final compact = _needsRoomierWeekLayout(context, constraints);
      if (compact) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: PanganKitaSpacing.xs,
          children: [
            for (var day = 0; day < _sampleWeek.length; day++)
              _WeekBar(day: day, locale: locale, horizontal: true),
          ],
        );
      }

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var day = 0; day < _sampleWeek.length; day++)
            Expanded(
              child: _WeekBar(day: day, locale: locale),
            ),
        ],
      );
    },
  );
}

class _WeekBar extends StatelessWidget {
  const new({required this.day, required this.locale, this.horizontal = false});

  final int day;
  final String locale;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final date = _sampleWeekStart.add(Duration(days: day));
    final shortDay = DateFormat.E(locale).format(date);
    final fullDay = DateFormat.EEEE(locale).format(date);
    final count = _sampleWeek[day];
    final fraction = count / _samplePeak;
    final copy = _strings(context);
    final countText = MaterialLocalizations.of(context).formatDecimal(count);

    return Semantics(
      label: copy.merchantResultsWeekDayValue(fullDay, countText),
      excludeSemantics: true,
      child: horizontal
          ? _HorizontalWeekBar(
              label: shortDay,
              count: countText,
              fraction: fraction,
            )
          : _VerticalWeekBar(
              label: shortDay,
              count: countText,
              fraction: fraction,
            ),
    );
  }
}

class _HorizontalWeekBar extends StatelessWidget {
  const new({required this.label, required this.count, required this.fraction});

  final String label;
  final String count;
  final double fraction;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(flex: 2, child: Text(label)),
      Expanded(
        flex: _horizontalBarFlex,
        child: LinearProgressIndicator(
          value: fraction,
          minHeight: PanganKitaSpacing.sm,
          color: _green,
          backgroundColor: PanganKitaColors.borderNeutral,
          borderRadius: _cardRadius,
        ),
      ),
      const SizedBox(width: PanganKitaSpacing.sm),
      Text(count, textAlign: TextAlign.end),
    ],
  );
}

class _VerticalWeekBar extends StatelessWidget {
  const new({required this.label, required this.count, required this.fraction});

  final String label;
  final String count;
  final double fraction;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        height: _chartHeight,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(count, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: PanganKitaSpacing.xs),
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: PanganKitaSpacing.xs,
              ),
              height: (_chartHeight - PanganKitaSpacing.lg) * fraction,
              decoration: const BoxDecoration(
                color: _green,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(PanganKitaSpacing.xs),
                ),
              ),
            ),
          ],
        ),
      ),
      const Divider(height: 1, color: PanganKitaColors.borderNeutral),
      Text(label, style: Theme.of(context).textTheme.labelSmall),
    ],
  );
}

class _WeekSummary extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final copy = _strings(context);
    final locale = Localizations.localeOf(context).languageCode;

    return Column(
      spacing: PanganKitaSpacing.sm,
      children: [
        _WeekSummaryRow(
          label: copy.merchantResultsWeekRate,
          value: NumberFormat.percentPattern(locale).format(_sampleShare),
        ),

        _WeekSummaryRow(
          label: copy.merchantResultsWeekCarbon,
          value: copy.merchantResultsWeekNotCalculated,
        ),
        _WeekDataNotice(copy.merchantResultsWeekCarbonExplanation),
      ],
    );
  }
}

class _WeekSummaryRow extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final compact = _needsRoomierWeekLayout(context, constraints);
      final detail = Text(
        value,
        textAlign: compact ? TextAlign.start : TextAlign.end,
        style: const TextStyle(color: _green, fontWeight: FontWeight.w700),
      );

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: compact
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: PanganKitaSpacing.xs,
                    children: [Text(label), detail],
                  )
                : Text(label),
          ),
          if (!compact) ...[
            const SizedBox(width: PanganKitaSpacing.sm),
            Expanded(child: detail),
          ],
        ],
      );
    },
  );
}

class _WeekPanel extends StatelessWidget {
  const new({required this.child, this.background = Colors.white});

  final Widget child;
  final Color background;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: background,
      border: Border.all(color: _border),
      borderRadius: _cardRadius,
    ),
    padding: const EdgeInsets.all(PanganKitaSpacing.sm),
    child: child,
  );
}

String _sampleWeekRange(BuildContext context) {
  final locale = Localizations.localeOf(context).languageCode;
  final start = DateFormat.MMMd(locale).format(_sampleWeekStart);
  final end = DateFormat.yMMMd(locale)
      .format(_sampleWeekStart.add(Duration(days: _sampleWeek.length - 1)));
  return _strings(context).merchantResultsWeekRange(start, end);
}

bool _needsRoomierWeekLayout(
  BuildContext context,
  BoxConstraints constraints,
) =>
    constraints.maxWidth < _compactChartWidth ||
    MediaQuery.textScalerOf(context).scale(1) > _compactChartTextScale;
