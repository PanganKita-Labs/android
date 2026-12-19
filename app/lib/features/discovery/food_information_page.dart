import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/preview_thumbnail.dart';

const double _gutter = PanganKitaSpacing.md;
const double _gap = PanganKitaSpacing.sm;
const Color _green = PanganKitaColors.brandPrimaryStrong;
const Color _muted = PanganKitaColors.textSecondaryCool;
const _radius = BorderRadius.all(Radius.circular(PanganKitaRadii.control));
const _exampleDelay = Duration(seconds: 3);
const _tagIconSize = 16.0;
const _placeholderHeight = 14.0;
const _iconSize = 20.0;
const _photoSize = 94.0;
const Color _ink = PanganKitaColors.inkDeep;
const _ice = Color(0xFFE2F3FC);
const _iceText = Color(0xFF185877);
const _amber = Color(0xFF854409);
const _cream = Color(0xFFFFF0C9);

enum _View { product, example, loading, offline }

AppLocalizations _labels(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// Opens on the actual selected fixture with unknown merchant information.
///
/// The menu shows a separate fictional bakery example. Its values must never
/// be presented as ingredients, storage advice or a deadline for [food].
class FoodInformationPage extends StatefulWidget {
  /// Creates a local preview for [food] without network or disk storage.
  const new({required this.food, super.key});

  /// Product used only for the default view and its example chat.
  final DemoFood food;

  @override
  State<FoodInformationPage> createState() => _FoodInformationPageState();
}

class _FoodInformationPageState extends State<FoodInformationPage> {
  _View _view = _View.product;
  Timer? _attempt;

  void _select(_View view) {
    _attempt?.cancel();
    setState(() => _view = view);
    if (view == _View.loading) {
      _attempt = Timer(_exampleDelay, () => _select(_View.offline));
    }
  }

  @override
  void dispose() {
    _attempt?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final product = _view == _View.product ? widget.food : null;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _Header(view: _view, onSelected: _select),
            const Divider(height: 1, color: PanganKitaColors.borderNeutral),
            Expanded(
              child: SingleChildScrollView(
                key: ValueKey(_view),
                padding: const EdgeInsets.symmetric(
                  horizontal: _gutter,
                  vertical: _gap,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: _gap,
                  children: [
                    if (_view == _View.offline)
                      _Notice(
                        text: labels.foodPreviewCached,
                        warning: true,
                        icon: Icons.wifi_off,
                      ),
                    _Identity(product: product),
                    switch (_view) {
                      _View.offline => const _SavedInformation(),
                      _View.loading => const _LoadingExample(),
                      _ => _Information(product: product),
                    },
                    if (_view != _View.loading)
                      _Action(
                        view: _view,
                        food: product,
                        onRetry: () => _select(_View.loading),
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

class _Header extends StatelessWidget {
  const new({required this.view, required this.onSelected});

  final _View view;
  final ValueChanged<_View> onSelected;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final options = {
      _View.product: labels.foodPreviewMissing,
      _View.example: labels.foodPreviewLoaded,
      _View.loading: labels.foodPreviewLoading,
      _View.offline: labels.foodPreviewOffline,
    };
    return Padding(
      padding: const EdgeInsets.all(_gap),
      child: Row(
        children: [
          const BackButton(),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Heading(labels.uiFoodInformationTitle, title: true),
                Text(
                  view == _View.product
                      ? labels.uiFoodInformationSubtitle
                      : labels.foodPreviewDemo,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: _muted),
                ),
              ],
            ),
          ),
          PopupMenuButton<_View>(
            tooltip: labels.foodPreviewMenu,
            initialValue: view,
            onSelected: onSelected,
            itemBuilder: (_) => [
              for (final entry in options.entries)
                PopupMenuItem(value: entry.key, child: Text(entry.value)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Identity extends StatelessWidget {
  const new({required this.product});
  final DemoFood? product;

  @override
  Widget build(BuildContext context) {
    final food = product;
    final labels = _labels(context);
    return Row(
      children: [
        PreviewThumbnail(
          food == null
              ? PreviewPhoto.croissant
              : PreviewPhoto.forProduct(food.id),
          size: _photoSize,
        ),
        const SizedBox(width: _gutter),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              I18nText(
                food?.title ?? labels.merchantOfferCroissant,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: PanganKitaSpacing.xs),
              I18nText(
                food?.merchant ?? labels.foodDemoBakery,
                style: const TextStyle(color: _muted),
              ),
              if (food == null)
                const _BakeryLocation()
              else
                const I18nText(
                  'Produk contoh',
                  style: TextStyle(color: _green),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BakeryLocation extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(Icons.location_on_outlined, size: _tagIconSize, color: _muted),
      const SizedBox(width: PanganKitaSpacing.xs),
      Flexible(
        child: Text(
          _labels(context).foodDemoCity,
          style: const TextStyle(color: _muted),
        ),
      ),
    ],
  );
}

class _Information extends StatelessWidget {
  const new({required this.product});
  final DemoFood? product;

  String _source(AppLocalizations labels) {
    return product == null
        ? labels.foodPreviewUpdated
        : labels.uiFoodInformationOffline;
  }

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    final sample = product == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _gap,
      children: [
        _ConsumptionLimit(sample: sample),
        _Fact(
          Icons.bakery_dining_outlined,
          labels.uiFoodInformationPrepared,
          sample ? labels.foodPreviewMade : labels.uiUnavailable,
        ),
        _Fact(
          Icons.shopping_bag_outlined,
          sample ? labels.uiPickup : labels.uiFoodInformationExamplePickup,
          product?.pickupTime ?? labels.foodPreviewWindow,
        ),
        _Heading(labels.uiFoodInformationStorage),
        _Panel(
          children: [
            _Fact(
              Icons.storefront_outlined,
              labels.uiFoodInformationAtStore,
              sample ? labels.foodPreviewChilled : labels.uiUnavailable,
            ),
            const Divider(height: 1, color: PanganKitaColors.borderNeutral),
            _Fact(
              Icons.ac_unit,
              labels.uiFoodInformationAfterPickup,
              sample ? labels.foodPreviewCarry : labels.uiUnavailable,
            ),
            if (sample) _Notice(text: labels.foodPreviewCream),
          ],
        ),
        _Heading(labels.uiFoodInformationIngredients),
        _Ingredients(sample: sample),
        Text(_source(labels), style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _ConsumptionLimit extends StatelessWidget {
  const new({required this.sample});
  final bool sample;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Container(
      padding: const EdgeInsets.all(_gap),
      decoration: BoxDecoration(
        color: PanganKitaColors.positiveSurface,
        border: Border.all(color: _green),
        borderRadius: _radius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labels.uiFoodInformationUseBy,
            style: const TextStyle(color: _green),
          ),
          Text(
            sample ? labels.foodPreviewLimit : labels.uiUnavailable,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(color: _green),
          ),
          Text(
            sample
                ? labels.foodPreviewCondition
                : labels.uiFoodInformationNoLimit,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: _green),
          ),
        ],
      ),
    );
  }
}

class _Ingredients extends StatelessWidget {
  const new({required this.sample});
  final bool sample;
  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return _Panel(
      children: [
        Text(
          labels.uiFoodInformationMainIngredients,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        Text(sample ? labels.foodPreviewIngredients : labels.uiUnavailable),
        _Notice(
          text: sample
              ? labels.foodPreviewAllergens
              : labels.uiFoodInformationAllergenUnknown,
          detail: sample
              ? labels.foodPreviewContact
              : labels.uiFoodInformationNoAssumption,
          warning: true,
        ),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const new(this.icon, this.label, this.value);
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: _green, size: _iconSize),
      const SizedBox(width: _gap),
      Expanded(
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: _gap,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(color: _ink),
            ),
            Text(
              value,
              style: const TextStyle(color: _ink, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    ],
  );
}

class _Heading extends StatelessWidget {
  const new(this.label, {this.title = false});
  final String label;
  final bool title;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      label,
      style:
          (title
                  ? Theme.of(context).textTheme.headlineMedium
                  : Theme.of(context).textTheme.headlineSmall)
              ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
    ),
  );
}

class _Panel extends StatelessWidget {
  const new({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(_gap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _gap,
        children: children,
      ),
    ),
  );
}

class _Notice extends StatelessWidget {
  const new({required this.text, this.detail, this.warning = false, this.icon});
  final String text;
  final String? detail;
  final bool warning;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final color = warning ? _amber : _iceText;
    return Container(
      padding: const EdgeInsets.all(_gap),
      decoration: BoxDecoration(
        borderRadius: _radius,
        color: warning ? _cream : _ice,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon ?? (warning ? Icons.warning_amber_rounded : Icons.ac_unit),
            color: color,
            size: _iconSize,
          ),
          const SizedBox(width: _gap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: TextStyle(color: color, fontWeight: FontWeight.w700),
                ),
                if (detail case final note?)
                  Text(
                    note,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: color),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SavedInformation extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _gap,
      children: [
        const _SavedFacts(),
        const _SavedAllergens(),
        Text(
          labels.foodPreviewStale,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _SavedFacts extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return _Panel(
      children: [
        _Heading(labels.foodPreviewSaved),
        _Fact(
          Icons.schedule,
          labels.uiFoodInformationUseBy,
          labels.foodPreviewLimit,
        ),
        Text(
          labels.foodPreviewCondition,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        _Fact(
          Icons.bakery_dining_outlined,
          labels.uiFoodInformationPrepared,
          labels.foodPreviewMade,
        ),
        _Fact(
          Icons.shopping_bag_outlined,
          labels.uiPickup,
          labels.foodPreviewWindow,
        ),
        const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        _Fact(
          Icons.ac_unit,
          labels.uiFoodInformationStorage,
          labels.foodPreviewChilled,
        ),
        Text(labels.foodPreviewCarry),
        const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        _Fact(
          Icons.thermostat,
          labels.foodDemoHandling,
          labels.foodPreviewCream,
        ),
      ],
    );
  }
}

class _SavedAllergens extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return _Panel(
      children: [
        Text(
          labels.foodDemoAllergyHeading,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(color: _ink),
        ),
        Wrap(
          spacing: _gap,
          runSpacing: PanganKitaSpacing.xs,
          children: [
            _AllergenTag(Icons.grass, labels.foodDemoWheat),
            _AllergenTag(Icons.local_drink_outlined, labels.foodDemoMilk),
            _AllergenTag(Icons.egg_outlined, labels.foodDemoEggs),
          ],
        ),
        Text(labels.foodPreviewContact),
      ],
    );
  }
}

class _AllergenTag extends StatelessWidget {
  const new(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(color: _cream, borderRadius: _radius),
    padding: const EdgeInsets.symmetric(
      horizontal: _gap,
      vertical: PanganKitaSpacing.xs,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: _amber, size: _tagIconSize),
        const SizedBox(width: PanganKitaSpacing.xs),
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(color: _amber),
          ),
        ),
      ],
    ),
  );
}

class _LoadingExample extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _gutter,
      children: [
        const _LoadingBanner(),
        _PlaceholderRow(
          Icons.calendar_today_outlined,
          labels.uiFoodInformationUseBy,
        ),
        _PlaceholderRow(
          Icons.bakery_dining_outlined,
          labels.uiFoodInformationPrepared,
          inline: true,
        ),
        _PlaceholderRow(
          Icons.shopping_bag_outlined,
          labels.uiPickup,
          inline: true,
        ),
        const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        _Heading(labels.uiFoodInformationStorage),
        const _SkeletonLines(Icons.thermostat),
        const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        _Heading(labels.foodDemoIngredientsHeading),
        const _SkeletonLines(Icons.rice_bowl_outlined),
        const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        _PlaceholderRow(
          Icons.warning_amber,
          labels.foodDemoAllergensHeading,
          inline: true,
        ),
        Text(
          labels.foodDemoLoadingHint,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: _muted),
        ),
      ],
    );
  }
}

class _LoadingBanner extends StatelessWidget {
  const new();

  static const _stillProgress = 0.5;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: _gutter, vertical: _gap),
    decoration: const BoxDecoration(
      color: PanganKitaColors.positiveSurface,
      borderRadius: _radius,
    ),
    child: Row(
      children: [
        CircularProgressIndicator(
          value: MediaQuery.disableAnimationsOf(context)
              ? _stillProgress
              : null,
          color: _green,
        ),
        const SizedBox(width: _gutter),
        Expanded(
          child: Semantics(
            liveRegion: true,
            child: Text(
              _labels(context).foodPreviewFetching,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: _green),
            ),
          ),
        ),
      ],
    ),
  );
}

class _PlaceholderRow extends StatelessWidget {
  const new(this.icon, this.label, {this.inline = false});

  final IconData icon;
  final String label;
  final bool inline;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: _ink),
    );
    return Row(
      crossAxisAlignment: inline
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Icon(icon, color: _ink),
        const SizedBox(width: _gutter),
        Expanded(
          child: inline
              ? Row(
                  spacing: _gap,
                  children: [
                    Expanded(child: text),
                    const Expanded(child: _PlaceholderBar()),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: _gap,
                  children: [text, const _PlaceholderBar()],
                ),
        ),
      ],
    );
  }
}

class _SkeletonLines extends StatelessWidget {
  const new(this.icon);
  final IconData icon;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, color: _ink),
      const SizedBox(width: _gutter),
      const Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: _gap,
          children: [
            _PlaceholderBar(),
            FractionallySizedBox(widthFactor: 0.72, child: _PlaceholderBar()),
          ],
        ),
      ),
    ],
  );
}

class _PlaceholderBar extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      height: _placeholderHeight,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE1E5EA), Color(0xFFF1F2F4)],
        ),
        borderRadius: _radius,
      ),
    ),
  );
}

class _Action extends StatelessWidget {
  const new({required this.view, required this.food, required this.onRetry});
  final _View view;
  final DemoFood? food;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final labels = _labels(context);
    if (view == _View.offline) {
      return FilledButton.icon(
        style: FilledButton.styleFrom(
          textStyle: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
          padding: const EdgeInsets.symmetric(horizontal: _gap, vertical: 12),
        ),
        onPressed: onRetry,
        icon: const Icon(Icons.refresh),
        label: Text(labels.foodPreviewRetry, textAlign: TextAlign.center),
      );
    }
    return OutlinedButton.icon(
      onPressed: () => _ask(context),
      icon: const Icon(Icons.chat_bubble_outline),
      label: Text(labels.uiFoodInformationAsk, textAlign: TextAlign.center),
    );
  }

  void _ask(BuildContext context) {
    final selected = food;
    if (selected == null) {
      DemoNotice.show(context, _labels(context).foodPreviewAsk);
      return;
    }
    Navigator.pushNamed<void>(
      context,
      AppRoutes.merchantChat,
      arguments: (food: selected, message: null),
    ).ignore();
  }
}
