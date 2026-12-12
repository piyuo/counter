import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:material_ui/material_ui.dart';

String businessPeriodTimeRange(BuildContext context, core_domain.BusinessPeriod period) =>
    '${formatBusinessPeriodMinute(context, period.startMinute)} – ${formatBusinessPeriodMinute(context, period.endMinute)}';

String formatBusinessPeriodMinute(BuildContext context, int minute) {
  if (minute == 1440) return '24:00';
  final time = TimeOfDay(hour: minute ~/ 60, minute: minute % 60);
  return MaterialLocalizations.of(
    context,
  ).formatTimeOfDay(time, alwaysUse24HourFormat: MediaQuery.maybeOf(context)?.alwaysUse24HourFormat ?? false);
}
