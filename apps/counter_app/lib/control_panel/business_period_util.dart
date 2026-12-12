import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

String formatBusinessPeriod(BuildContext context, core_domain.BusinessPeriod period) {
  final locale = Localizations.localeOf(context).toString();
  final timeFormat = DateFormat.Hm(locale);
  return formatBusinessPeriodWithFormat(period, timeFormat);
}

String formatBusinessPeriodWithFormat(core_domain.BusinessPeriod period, DateFormat timeFormat) {
  String formatMinute(int minute) {
    final clamped = minute.clamp(0, 1440);
    if (clamped == 1440) return '24:00';
    return timeFormat.format(DateTime(2000, 1, 1, clamped ~/ 60, clamped % 60));
  }

  return '${formatMinute(period.startMinute)} – ${formatMinute(period.endMinute)}';
}
