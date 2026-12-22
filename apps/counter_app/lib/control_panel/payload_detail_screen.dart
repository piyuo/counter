// TOC:
// - PayloadDetailScreen: compact, receipt-style report for one observation.

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/utils/format_compact_duration.dart';
import 'package:counter_app/control_panel/utils/format_percent.dart';
import 'package:counter_app/control_panel/widgets/metrics_utils.dart';
import 'package:counter_app/control_panel/widgets/payloads_screen_helper.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:liquid_glass_widgets/widgets/feedback/glass_progress_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

const _reportInk = Color(0xFF20262D);
const _reportSecondaryInk = Color(0xFF606A73);
const _reportDivider = Color(0xFFE1E5E8);
const _coverageColor = Color(0xFF397867);

class PayloadDetailScreen extends ConsumerStatefulWidget {
  const PayloadDetailScreen({required this.payloadId, super.key});

  final String payloadId;

  @override
  ConsumerState<PayloadDetailScreen> createState() => _PayloadDetailScreenState();
}

class _PayloadDetailScreenState extends ConsumerState<PayloadDetailScreen> {
  bool _isResending = false;

  Future<void> _resend(core_domain.QueuedObservation pendingPayload) async {
    setState(() => _isResending = true);
    try {
      await resendQueuedObservations(
        context: context,
        telemetryService: ref.read(core_domain.telemetryServiceProvider),
        observations: [pendingPayload],
      );
    } finally {
      if (mounted) setState(() => _isResending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final payloadsAsync = ref.watch(payloadsProvider);
    final appState = ref.watch(core_domain.appProvider).asData?.value;
    if (appState == null) return const SizedBox.shrink();

    return feature_pip.PipScaffold(
      action: appState.isLocalDeviceOnly
          ? null
          : feature_pip.PipActionButton(
              label: context.l.payloads_screen_resend,
              onPressed: _isResending
                  ? null
                  : () async {
                      final payloads = await ref.read(payloadsProvider.future);
                      if (!context.mounted) return;
                      final pendingPayload = core_domain.findPendingPayloadById(payloads, widget.payloadId);
                      if (pendingPayload == null) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(context.l.payloads_screen_payload_not_exists)));
                        return;
                      }
                      await _resend(pendingPayload);
                    },
            ),
      builder: (scrollController) => payloadsAsync.when(
        loading: () => const Center(child: GlassProgressIndicator.circular(strokeWidth: 2.5, color: Colors.white)),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('${context.l.payloads_screen_failed_load} $error', textAlign: TextAlign.center),
          ),
        ),
        data: (payloads) {
          final pendingPayload = core_domain.findPendingPayloadById(payloads, widget.payloadId);
          if (pendingPayload == null) {
            return Center(child: Text(context.l.payloads_screen_payload_not_exists));
          }

          final observation = pendingPayload.observation;
          final start = observation.dateTime;
          final locale = Localizations.localeOf(context).toString();
          final dayFmt = DateFormat.yMMMMd(locale);
          final hourFmt = DateFormat('HH:mm', locale);
          final coveragePercent = (observation.coverageRatio * 100.0).clamp(0.0, 100.0);
          final missingSeconds = observation.missingSeconds;
          final showDeliveryStatus =
              pendingPayload.isUploaded || (appState.hasDataServerSelectionMade && appState.hasDataServer);

          return ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(12, feature_pip.kScrollContentAppbarPadding, 12, 16),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: Material(
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _ReportHeader(
                            date: dayFmt.format(start),
                            timeRange:
                                '${hourFmt.format(start)}–${hourFmt.format(start.add(core_domain.kWindowDuration))}',
                            deliveryStatus: showDeliveryStatus
                                ? payloadDeliveryStatusDescription(context, pendingPayload, hourFmt)
                                : null,
                            observationId: '${observation.id}',
                          ),
                          const _ReportDivider(),
                          _ReportRow(
                            label: context.l.main_screen_target,
                            value: switch (observation.target) {
                              core_domain.Target.people => context.l.detection_type_people,
                              core_domain.Target.vehicle => context.l.detection_type_vehicle,
                            },
                          ),
                          _ReportSectionHeading(context.l.payloads_screen_observation_quality),
                          _ReportRow(
                            label: context.l.payloads_screen_coverage,
                            value: formatPercent(context, coveragePercent),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: LinearProgressIndicator(
                                value: coveragePercent / 100.0,
                                minHeight: 5,
                                backgroundColor: const Color(0xFFE5ECE9),
                                color: _coverageColor,
                              ),
                            ),
                          ),
                          _ReportRow(
                            label: context.l.payloads_screen_missing_time,
                            value: formatCompactDuration(context, missingSeconds),
                          ),
                          _ReportRow(
                            label: context.l.payloads_screen_confidence,
                            value: formatPercent(context, observation.confidenceRatio * 100),
                          ),
                          _ReportRow(
                            label: context.l.payloads_screen_process_fps,
                            value: (observation.frameCount / core_domain.kWindowDuration.inSeconds).toStringAsFixed(2),
                          ),
                          _ReportRow(
                            label: context.l.payloads_screen_frame_processed,
                            value: '${observation.frameCount}',
                          ),
                          for (final area in observation.areas) ...[const _ReportDivider(), _AreaReport(area: area)],
                          const _ReportDivider(),
                          const SizedBox(height: 5),
                          const Text(
                            'Piyuo Counter',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: _reportSecondaryInk, fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            context.l.payloads_screen_footer_period,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: _reportSecondaryInk, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ReportHeader extends StatelessWidget {
  const _ReportHeader({
    required this.date,
    required this.timeRange,
    required this.deliveryStatus,
    required this.observationId,
  });

  final String date;
  final String timeRange;
  final String? deliveryStatus;
  final String observationId;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.bar_chart, size: 20, color: _reportInk),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                context.l.payloads_screen_report_title,
                style: const TextStyle(color: _reportInk, fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          date,
          style: const TextStyle(color: _reportInk, fontSize: 15, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 2),
        Text(
          timeRange,
          style: const TextStyle(color: _reportInk, fontSize: 16, fontFeatures: [FontFeature.tabularFigures()]),
        ),
        if (deliveryStatus case final status?) ...[
          const SizedBox(height: 6),
          Text(status, style: const TextStyle(color: _reportSecondaryInk, fontSize: 13)),
        ],
        const SizedBox(height: 2),
        Text(
          'ID $observationId',
          style: const TextStyle(
            color: _reportSecondaryInk,
            fontSize: 12,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

class _ReportSectionHeading extends StatelessWidget {
  const _ReportSectionHeading(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 3),
      child: Text(
        label,
        style: const TextStyle(color: _reportInk, fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _ReportRow extends StatelessWidget {
  const _ReportRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: _reportSecondaryInk, fontSize: 14)),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: _reportInk,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportDivider extends StatelessWidget {
  const _ReportDivider();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 8),
    child: Divider(height: 1, color: _reportDivider),
  );
}

class _AreaReport extends StatelessWidget {
  const _AreaReport({required this.area});

  final core_domain.AreaActivity area;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (area.areaId != 0)
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 4),
            child: Text(
              '${context.l.payloads_screen_area} ${area.areaId}',
              style: const TextStyle(color: _reportInk, fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        _ReportSectionHeading(context.l.payloads_screen_traffic_group),
        _ReportRow(label: context.l.pass_by, value: formatMetricCount(area.passBy)),
        _ReportRow(label: context.l.stagnant, value: formatMetricCount(area.stagnant)),
        _ReportRow(label: context.l.entry, value: formatMetricCount(area.entry)),
        _ReportRow(label: context.l.exit, value: formatMetricCount(area.exit)),
        _ReportRow(label: context.l.appear, value: formatMetricCount(area.appear)),
        _ReportRow(label: context.l.disappear, value: formatMetricCount(area.disappear)),
        const _ReportDivider(),
        _ReportSectionHeading(context.l.payloads_screen_occupancy_group),
        _ReportRow(label: context.l.occupancy_mean, value: area.occupancyMean.toStringAsFixed(2)),
        _ReportRow(label: context.l.occupancy_max, value: '${area.occupancyMax}'),
        const _ReportDivider(),
        _ReportSectionHeading(context.l.payloads_screen_dwell_time_group),
        _ReportRow(
          label: context.l.dwell_time_mean,
          value: formatCompactDuration(context, area.dwellMeanSeconds.round()),
        ),
        _ReportRow(label: context.l.dwell_time_max, value: formatCompactDuration(context, area.dwellMaxSeconds)),
      ],
    );
  }
}
