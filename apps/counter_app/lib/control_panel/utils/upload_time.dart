import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

String formatUploadTime(BuildContext context, DateTime time, {bool showDate = false}) {
  final locale = Localizations.localeOf(context).toString();
  final format = showDate ? DateFormat.MMMd(locale).add_Hm() : DateFormat.Hm(locale);
  return format.format(time.toLocal());
}

String nextUploadLabel(BuildContext context, DateTime? nextUpload) {
  if (nextUpload == null) return context.l.upload_screen_next;
  return '${context.l.upload_screen_next_upload_prefix}${formatUploadTime(context, nextUpload)}';
}
