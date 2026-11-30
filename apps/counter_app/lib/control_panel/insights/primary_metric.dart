import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'dashboard_chip.dart';
import 'dashboard_formatter.dart';
import 'insight_comparison_indicator.dart';
import 'insight_comparison_period_dropdown.dart';

const primaryMetricStyle = TextStyle(
  fontSize: 28,
  fontWeight: FontWeight.w700,
  fontFeatures: [FontFeature.tabularFigures()],
);

class PrimaryMetric extends ConsumerWidget {
  const PrimaryMetric({
    super.key,
    required this.data,
    required this.comparisonPeriod,
    required this.onComparisonChanged,
    required this.observationStatus,
  });

  final core_domain.DashboardCardData data;
  final core_domain.TrafficPeriod comparisonPeriod;
  final ValueChanged<core_domain.TrafficPeriod> onComparisonChanged;
  final core_domain.ObservationStatus observationStatus;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final metricColor = formatObservationStatusColor(context, observationStatus);
    final primaryMeasure = data.primary;
    final appState = ref.watch(core_domain.appProvider).asData?.value;
    final detectionType = appState?.detectionType;
    final unit = formatDashboardMeasurementUnit(context, primaryMeasure, detectionType);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DashboardChip.colored(
              label: formatObservationStatusLabel(context, observationStatus),
              tooltip: formatObservationStatusTooltip(context, observationStatus),
              color: metricColor,
            ),
            const SizedBox(width: 8),
            if (observationStatus == core_domain.ObservationStatus.started)
              DashboardChip.colored(
                label: context.l.insight_past_hour_label,
                tooltip: context.l.insight_past_hour_label,
                color: metricColor,
              ),
            const SizedBox(width: 8),

            Expanded(
              child: Text.rich(
                textAlign: TextAlign.end,
                TextSpan(
                  children: [
                    TextSpan(
                      text: formatDashboardMeasurement(context, primaryMeasure),
                      style: primaryMetricStyle.copyWith(color: metricColor),
                    ),
                    if (unit.isNotEmpty)
                      TextSpan(
                        text: ' $unit',
                        style: theme.textTheme.titleSmall?.copyWith(color: metricColor, fontWeight: FontWeight.w600),
                      ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Flexible(
              child: InsightComparisonPeriodDropdown(value: comparisonPeriod, onChanged: onComparisonChanged),
            ),
            const SizedBox(width: 6),
            InsightComparisonIndicator(
              current: primaryMeasure?.amount,
              baseline: data.comparisonValue,
              comparisonLabel: formatTrafficPeriodLabel(context, comparisonPeriod),
            ),
          ],
        ),
      ],
    );
  }
}
