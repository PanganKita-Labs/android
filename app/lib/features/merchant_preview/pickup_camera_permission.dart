part of 'merchant_pickup_verification_page.dart';

AppLocalizations _cameraStrings(BuildContext context) =>
    context.i18n ?? lookupAppLocalizations(const Locale('id'));

/// A simulated refusal. The parent owns the code, validation and confirmation.
class _PickupCameraPermission extends StatelessWidget {
  const new({required this.form});

  final _CodeInput form;

  void _previewSettings(BuildContext context) {
    FocusScope.of(context).unfocus();
    final copy = _cameraStrings(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        title: Text(copy.pickupPermissionDemoTitle),
        content: Text(copy.pickupPermissionDemoBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(copy.uiClose),
          ),
        ],
      ),
    ).ignore();
  }

  @override
  Widget build(BuildContext context) {
    final copy = _cameraStrings(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: _sectionSpacing),
        const _PermissionNotice(),
        const SizedBox(height: _sectionSpacing),
        Semantics(
          hint: copy.pickupPermissionDemoTitle,
          child: OutlinedButton.icon(
            onPressed: () => _previewSettings(context),
            style: OutlinedButton.styleFrom(
              textStyle: Theme.of(context).textTheme.titleMedium,
            ),
            icon: const Icon(Icons.settings_outlined),
            label: Text(
              copy.pickupPermissionSettings,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: _pageGutter * 2),
          child: _ManualEntryDivider(),
        ),
        form,
        const SizedBox(height: _sectionSpacing),
        Row(
          children: [
            const Icon(
              Icons.info_outline,
              size: 18,
              color: PanganKitaColors.textSecondaryCool,
            ),
            const SizedBox(width: _itemSpacing),
            Expanded(
              child: Text(
                copy.pickupPermissionHint,
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: PanganKitaColors.textSecondaryCool),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PermissionNotice extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final copy = _cameraStrings(context);
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        const Icon(
          Icons.no_photography_outlined,
          size: 76,
          color: PanganKitaColors.textSecondaryCool,
        ),
        const SizedBox(height: _pageGutter),
        Semantics(
          liveRegion: true,
          header: true,
          child: Text(
            copy.pickupPermissionTitle,
            textAlign: TextAlign.center,
            style: text.headlineMedium?.copyWith(
              color: PanganKitaColors.inkDeep,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: _itemSpacing),
        Text(
          copy.pickupPermissionPrompt,
          textAlign: TextAlign.center,
          style: text.bodyLarge?.copyWith(
            color: PanganKitaColors.textSecondaryCool,
          ),
        ),
      ],
    );
  }
}

class _ManualEntryDivider extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Expanded(child: Divider(color: PanganKitaColors.borderNeutral)),
      const SizedBox(width: _itemSpacing),
      Expanded(
        flex: 2,
        child: Text(
          _cameraStrings(context).pickupPermissionOrCode,
          textAlign: TextAlign.center,
          style: const TextStyle(color: PanganKitaColors.textSecondaryCool),
        ),
      ),
      const SizedBox(width: _itemSpacing),
      const Expanded(child: Divider(color: PanganKitaColors.borderNeutral)),
    ],
  );
}
