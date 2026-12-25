// TOC:
// - resendQueuedObservations: shared resend flow for queued observations

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/utils/telemetry_error_code_helper.dart';
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

Future<bool> resendQueuedObservations({
  required BuildContext context,
  required core_domain.TelemetryService telemetryService,
  required List<core_domain.QueuedObservation> observations,
}) async {
  if (observations.isEmpty) {
    appkit.showMessage(message: context.l.payloads_screen_select_first);
    return false;
  }

  try {
    final resendObservations = observations.map((pending) => pending.observation).toList(growable: false);
    final success = await telemetryService.sendNow(resendObservations);

    if (!context.mounted) {
      return false;
    }

    if (!success) {
      final errorCode = telemetryService.lastErrorCode ?? core_domain.TelemetryErrorCode.transportException;
      final message = telemetryService.lastError == core_domain.kUploadTooLargeError
          ? core_domain.kUploadTooLargeError
          : errorCode.localizedMessage(context);
      appkit.showMessage(message: message, title: telemetryService.url);
      return false;
    }

    appkit.showMessage(message: 'Resent ${resendObservations.length} observation(s).');
    return true;
  } catch (_) {
    if (context.mounted) {
      appkit.showMessage(message: context.l.telemetry_error_transport_exception, title: telemetryService.url);
    }
    return false;
  }
}

String formatObservationWindow(core_domain.Observation observation, DateFormat formatter) {
  final start = observation.dateTime;
  final end = start.add(core_domain.kWindowDuration);
  return '${formatter.format(start)} - ${formatter.format(end)}';
}

String payloadDeliveryStatusDescription(
  BuildContext context,
  core_domain.QueuedObservation queued,
  DateFormat timeFmt,
) {
  if (queued.isUploaded) {
    return '${context.l.payloads_screen_delivered} ${timeFmt.format(queued.uploadedAtUtc!.toLocal())}';
  }
  return context.l.payloads_screen_pending;
}

String dayDeliveryStatusDescription(BuildContext context, core_domain.DeliveryDateGroup dateGroup) {
  final uploadedCount = dateGroup.deliveredCount;
  final pendingCount = dateGroup.totalCount - uploadedCount;
  final countFormat = NumberFormat.decimalPattern(Localizations.localeOf(context).toString());
  return [
    if (uploadedCount > 0) context.l.payloads_screen_uploaded_count(countFormat.format(uploadedCount)),
    if (pendingCount > 0) context.l.payloads_screen_pending_count(countFormat.format(pendingCount)),
  ].join(' · ');
}
