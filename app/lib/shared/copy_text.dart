import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:pangankita/shared/demo_notice.dart';

/// Shows confirmation only after the platform has accepted the clipboard write.
Future<void> copyText(
  BuildContext context,
  String text,
  String confirmation,
) async {
  try {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) DemoNotice.show(context, confirmation);
  } on PlatformException {
    if (context.mounted) DemoNotice.show(context, 'Gagal menyalin. Coba lagi.');
  } on MissingPluginException {
    if (context.mounted) DemoNotice.show(context, 'Gagal menyalin. Coba lagi.');
  }
}
