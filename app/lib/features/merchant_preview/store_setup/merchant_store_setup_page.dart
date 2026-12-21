import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/features/merchant_preview/merchant_preview_session.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_notice.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/paired_actions.dart';

const Color _green = PanganKitaColors.brandPrimary;
const Color _ink = PanganKitaColors.inkDeep;
const Color _muted = PanganKitaColors.textSecondaryCool;
const double _space = PanganKitaSpacing.md;
const double _small = PanganKitaSpacing.sm;
const double _tiny = PanganKitaSpacing.xs;
const _radius = BorderRadius.all(Radius.circular(PanganKitaRadii.control));
const _sampleStart = TimeOfDay(hour: 18, minute: 0);
const _sampleEnd = TimeOfDay(hour: 20, minute: 0);
const _totalSteps = 3;
const _profileFieldGap = 18.0;
const _hoursWidth = 300.0;
const _largeScale = 1.25;
const _minimumTapTarget = 48.0;
const _instructionMaxLines = 4;
const _fieldBorder = Color(0xFF82888B);

enum _PickupBoundary { start, end }

extension _SetupLocale on BuildContext {
  AppLocalizations get setupStrings =>
      i18n ?? lookupAppLocalizations(const Locale('id'));
}

/// Store setup preview. It does not update an account or a real pickup window.
class MerchantStoreSetupPage extends StatefulWidget {
  /// Creates the setup preview with an optional caller-owned session draft.
  const new({this.session, super.key});

  /// The saved settings for this merchant preview route, never persisted.
  final MerchantPreviewSession? session;

  @override
  State<MerchantStoreSetupPage> createState() => _MerchantStoreSetupPageState();
}

class _MerchantStoreSetupPageState extends State<MerchantStoreSetupPage> {
  final _instructions = TextEditingController();
  final _scroll = ScrollController();
  TimeOfDay _start = _sampleStart;
  TimeOfDay _end = _sampleEnd;
  String _name = '';
  String _location = '';
  String _contact = '';
  var _initialized = false;
  var _saved = false;
  var _invalidRange = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _name = widget.session?.storeName ?? merchantName(context);
    _location =
        widget.session?.location ??
        context.setupStrings.merchantSetupPickupLocationHelp;
    _contact =
        widget.session?.contact ??
        DemoSession.read(context)?.account.phone ??
        '';
    final draft = widget.session?.setup;
    _start = draft?.start ?? _sampleStart;
    _end = draft?.end ?? _sampleEnd;
    _instructions.text =
        draft?.instructions ??
        context.setupStrings.merchantSetupExampleDirections;
    _saved = draft != null;
  }

  @override
  void dispose() {
    _scroll.dispose();
    _instructions.dispose();
    super.dispose();
  }

  bool get _hasProfile => _name.trim().isNotEmpty;
  bool get _hasLocation => _location.trim().isNotEmpty;
  int get _completed =>
      [_hasProfile, _hasLocation, _saved].where((done) => done).length;

  Future<void> _pickTime(_PickupBoundary boundary) async {
    final selected = await showTimePicker(
      context: context,
      initialTime: boundary == _PickupBoundary.start ? _start : _end,
      initialEntryMode: TimePickerEntryMode.input,
      builder: (context, child) => _ClockDialog(child: child),
    );
    if (!mounted || selected == null) return;
    setState(() {
      if (boundary == _PickupBoundary.start) {
        _start = selected;
      } else {
        _end = selected;
      }
      _saved = false;
      _invalidRange = false;
    });
  }

  void _save({bool returnToTab = false}) {
    FocusScope.of(context).unfocus();
    final strings = context.setupStrings;
    final session = widget.session;
    if (session == null) {
      DemoNotice.show(context, strings.merchantSetupSaveUnavailable);
      return;
    }
    if (!_hasProfile || !_hasLocation) {
      DemoNotice.show(
        context,
        _hasProfile
            ? strings.merchantSetupLocationPrompt
            : strings.merchantSetupProfilePrompt,
      );
      return;
    }
    if (_end.compareTo(_start) <= 0) {
      setState(() => _invalidRange = true);
      DemoNotice.show(context, strings.merchantSetupRangeError);
      return;
    }
    session
      ..storeName = _name
      ..location = _location
      ..contact = _contact;
    DemoSession.read(context)?.account.storeName = _name;
    session.setup = (
      start: _start,
      end: _end,
      instructions: _instructions.text.trim(),
    );
    setState(() => _saved = true);
    if (!returnToTab && _scroll.hasClients) {
      _scroll.jumpTo(0);
    }
    DemoNotice.show(context, strings.merchantSetupSaved);
    if (returnToTab) _finish();
  }

  void _finish() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
      return;
    }
    Navigator.pushReplacementNamed<void, void>(
      context,
      AppRoutes.merchantSurplusPreview,
      arguments: widget.session,
    ).ignore();
  }

  Future<({String value, String contact})?> _storeDialog(bool profile) {
    final title = profile
        ? context.setupStrings.merchantSetupProfile
        : context.setupStrings.merchantSetupPickupLocation;
    final label = profile ? translateDisplayText(context, 'Nama toko') : title;
    var value = profile ? _name : _location;
    var contact = _contact;
    return showDialog<({String value, String contact})>(
      context: context,
      builder: (dialog) => StatefulBuilder(
        builder: (context, update) => AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: _profileFieldGap,
              children: [
                TextFormField(
                  initialValue: value,
                  onChanged: (text) => update(() => value = text.trim()),
                  decoration: InputDecoration(labelText: label),
                ),
                if (profile)
                  _StoreContact(
                    value: contact,
                    onChanged: (text) => contact = text.trim(),
                  ),
              ],
            ),
          ),
          actions: [
            _DialogActions(
              onCancel: () => Navigator.pop(dialog),
              onSave: value.isEmpty
                  ? null
                  : () =>
                        Navigator.pop(dialog, (value: value, contact: contact)),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editStore(bool profile) async {
    final result = await _storeDialog(profile);
    if (!mounted || result == null) return;
    final (:value, :contact) = result;

    setState(() {
      if (profile) {
        _name = value;
        _contact = contact;
      } else {
        _location = value;
      }
      _saved = false;
    });
  }

  void _editInstructions(String _) {
    if (_saved) setState(() => _saved = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _SetupHeader(onSave: _save),
            Expanded(
              child: ListView(
                controller: _scroll,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.all(_space),
                children: [
                  _StoreSummary(_name),
                  _SetupProgress(completed: _completed),
                  _StoreDetails(
                    hasProfile: _hasProfile,
                    location: _location.trim(),
                    onEdit: (profile) => _editStore(profile).ignore(),
                  ),
                  _PickupHours(
                    hours: (start: _start, end: _end, saved: _saved),
                    onPick: (boundary) => _pickTime(boundary).ignore(),
                    invalid: _invalidRange,
                    instructions: _PickupInstructions(
                      controller: _instructions,
                      onChanged: _editInstructions,
                    ),
                  ),
                  _SetupActions(
                    onLater: _finish,
                    onContinue: () => _save(returnToTab: true),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogActions extends StatelessWidget {
  const new({required this.onCancel, required this.onSave});

  final VoidCallback onCancel;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) => PairedActions(
    child: Row(
      spacing: _small,
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onCancel,
            style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
            child: Text(
              MaterialLocalizations.of(context).cancelButtonLabel,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Expanded(
          child: FilledButton(
            onPressed: onSave,
            style: FilledButton.styleFrom(padding: EdgeInsets.zero),
            child: Text(
              context.setupStrings.merchantSetupSave,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    ),
  );
}

class _ClockDialog extends StatelessWidget {
  const new({required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) => MediaQuery(
    data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
    child: TimePickerTheme(
      data: TimePickerTheme.of(context).copyWith(
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: _radius,
            borderSide: BorderSide(color: _fieldBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: _radius,
            borderSide: BorderSide(color: _green, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: _radius,
            borderSide: BorderSide(color: PanganKitaColors.danger),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: _radius,
            borderSide: BorderSide(color: PanganKitaColors.danger, width: 2),
          ),
        ),
      ),
      child: child ?? const SizedBox.shrink(),
    ),
  );
}

class _SetupHeader extends StatelessWidget {
  const new({required this.onSave});

  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final strings = context.setupStrings;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: _small),
      child: Row(
        children: [
          const BackButton(),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                strings.merchantSetupTitle,
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(color: _ink),
              ),
            ),
          ),
          TextButton(
            onPressed: onSave,
            child: Text(strings.merchantSetupSave, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

class _StoreSummary extends StatelessWidget {
  const new(this.name);
  final String name;

  @override
  Widget build(BuildContext context) {
    final strings = context.setupStrings;
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: const SizedBox.square(
          dimension: 48,
          child: CustomPaint(painter: _StorefrontPainter()),
        ),
        title: Text(name, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(strings.merchantSetupRegion),
      ),
    );
  }
}

class _SetupProgress extends StatelessWidget {
  const new({required this.completed});

  final int completed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: _space),
      child: Row(
        spacing: _small,
        children: [
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                context.setupStrings.merchantSetupProgress(completed),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ),
          Expanded(
            child: ExcludeSemantics(
              child: LinearProgressIndicator(
                value: completed / _totalSteps,
                color: _green,
                backgroundColor: PanganKitaColors.borderNeutral,
                borderRadius: _radius,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreDetails extends StatelessWidget {
  const new({
    required this.location,
    required this.hasProfile,
    required this.onEdit,
  });
  final bool hasProfile;
  final String location;
  final ValueChanged<bool> onEdit;

  @override
  Widget build(BuildContext context) {
    final strings = context.setupStrings;
    final steps = [
      (
        name: strings.merchantSetupProfile,
        detail: hasProfile
            ? strings.merchantSetupProfileHelp
            : strings.merchantSetupProfilePrompt,
        completed: hasProfile,
      ),
      (
        name: strings.merchantSetupPickupLocation,
        detail: location.trim().isEmpty
            ? strings.merchantSetupLocationPrompt
            : location,
        completed: location.trim().isNotEmpty,
      ),
    ];
    return Column(
      children: [
        const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        for (final (index, step) in steps.indexed) ...[
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: PanganKitaColors.savingsSurface,
              foregroundColor: _green,
              child: step.completed
                  ? const Icon(Icons.check_circle_outline)
                  : Text('${index + 1}'),
            ),
            title: Text(
              '${index + 1}. ${step.name}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            subtitle: Text(step.detail),
            trailing: TextButton(
              onPressed: () => onEdit(index == 0),
              child: Text(
                step.completed ? strings.uiChange : strings.merchantSetupFill,
              ),
            ),
          ),
          const Divider(height: 1, color: PanganKitaColors.borderNeutral),
        ],
      ],
    );
  }
}

class _PickupHours extends StatelessWidget {
  const new({
    required this.hours,
    required this.onPick,
    required this.invalid,
    required this.instructions,
  });
  final _PickupInstructions instructions;

  final ({TimeOfDay start, TimeOfDay end, bool saved}) hours;
  final ValueChanged<_PickupBoundary> onPick;
  final bool invalid;

  @override
  Widget build(BuildContext context) {
    final strings = context.setupStrings;
    return Padding(
      padding: const EdgeInsets.only(top: _small),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: _small,
        children: [
          Row(
            spacing: _small,
            children: [
              CircleAvatar(
                backgroundColor: PanganKitaColors.savingsSurface,
                foregroundColor: _green,
                child: hours.saved
                    ? const Icon(Icons.check_circle_outline)
                    : const Text('$_totalSteps'),
              ),
              Expanded(
                child: Text(
                  '$_totalSteps. ${strings.merchantSetupHours}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          _TimeFields(
            hours: (start: hours.start, end: hours.end),
            onPick: onPick,
          ),
          Text(
            strings.merchantSetupZone,
            style: const TextStyle(color: _muted),
          ),
          if (invalid)
            Semantics(
              liveRegion: true,
              child: Text(
                strings.merchantSetupRangeError,
                style: const TextStyle(color: PanganKitaColors.danger),
              ),
            ),
          const SizedBox(height: _tiny),
          instructions,
        ],
      ),
    );
  }
}

class _TimeFields extends StatelessWidget {
  const new({required this.hours, required this.onPick});

  final ({TimeOfDay start, TimeOfDay end}) hours;
  final ValueChanged<_PickupBoundary> onPick;

  @override
  Widget build(BuildContext context) {
    final strings = context.setupStrings;
    final start = _TimeButton(
      label: strings.merchantSetupStart,
      time: hours.start,
      onPressed: () => onPick(_PickupBoundary.start),
    );
    final end = _TimeButton(
      label: strings.merchantSetupEnd,
      time: hours.end,
      onPressed: () => onPick(_PickupBoundary.end),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(1);
        if (constraints.maxWidth < _hoursWidth || scale > _largeScale) {
          return Column(spacing: _small, children: [start, end]);
        }
        return Row(
          spacing: _small,
          children: [
            Expanded(child: start),
            Expanded(child: end),
          ],
        );
      },
    );
  }
}

class _TimeButton extends StatelessWidget {
  const new({required this.label, required this.time, required this.onPressed});

  final String label;
  final TimeOfDay time;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final formatted = MaterialLocalizations.of(context)
        .formatTimeOfDay(time, alwaysUse24HourFormat: true);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _tiny,
      children: [
        ExcludeSemantics(
          child: Text(label, style: Theme.of(context).textTheme.labelLarge),
        ),
        OutlinedButton.icon(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            alignment: AlignmentDirectional.centerStart,
            minimumSize: const Size(0, _minimumTapTarget),
            backgroundColor: Colors.white,
            foregroundColor: _ink,
            side: const BorderSide(color: _fieldBorder),
          ),
          icon: const Icon(Icons.access_time),
          label: Text(formatted, semanticsLabel: [label, formatted].join(', ')),
        ),
      ],
    );
  }
}

class _PickupInstructions extends StatelessWidget {
  const new({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final strings = context.setupStrings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _small,
      children: [
        ExcludeSemantics(
          child: Text(
            strings.merchantSetupDirections,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        Semantics(
          label: strings.merchantSetupDirections,
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            minLines: 2,
            maxLines: _instructionMaxLines,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: _fieldBorder),
                borderRadius: _radius,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SetupActions extends StatelessWidget {
  const new({required this.onContinue, required this.onLater});
  final VoidCallback onLater;

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final strings = context.setupStrings;
    return Padding(
      padding: const EdgeInsets.only(top: _space),
      child: PairedActions(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton(
              onPressed: onContinue,
              child: Text(
                strings.merchantSetupSaveContinue,
                textAlign: TextAlign.center,
              ),
            ),
            TextButton(
              onPressed: onLater,
              child: Text(
                strings.merchantSetupLater,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StorefrontPainter extends CustomPainter {
  const new();
  @override
  void paint(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = _green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = PanganKitaColors.savingsSurface;
    const shop = Rect.fromLTRB(6, 16, 42, 43);
    const door = Rect.fromLTRB(11, 25, 22, 43);
    const window = Rect.fromLTRB(26, 25, 38, 35);
    final awning = Path()
      ..addPolygon(const [
        Offset(3, 17),
        Offset(9, 5),
        Offset(39, 5),
        Offset(45, 17),
      ], true);
    final stripes = Path()
      ..addPolygon(const [
        Offset(12, 17),
        Offset(16, 5),
        Offset(21, 5),
        Offset(20, 17),
      ], true)
      ..addPolygon(const [
        Offset(28, 17),
        Offset(27, 5),
        Offset(32, 5),
        Offset(36, 17),
      ], true);
    canvas
      ..drawRect(shop, fill)
      ..drawRect(shop, outline)
      ..drawRect(door, outline)
      ..drawRect(window, outline)
      ..drawPath(awning, Paint()..color = const Color(0xFFF7B853))
      ..drawPath(stripes, Paint()..color = _green)
      ..drawPath(awning, outline)
      ..drawLine(const Offset(3, 43), const Offset(45, 43), outline);
  }

  @override
  bool shouldRepaint(_StorefrontPainter oldDelegate) => false;
}

class _StoreContact extends StatelessWidget {
  const new({required this.value, required this.onChanged});
  final String value;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: value,
    onChanged: onChanged,
    keyboardType: TextInputType.phone,
    decoration: InputDecoration(
      labelText: translateDisplayText(context, 'Kontak toko'),
    ),
  );
}
