import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'dashboard_chip.dart';
import 'dashboard_formatter.dart';
import 'insight_comparison_indicator.dart';
import 'insight_comparison_period_dropdown.dart';

const primaryMetricStyleBig = TextStyle(
  fontSize: 26,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
);

const primaryMetricStyleSmall = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
);

const primaryMetricUnitStyle = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
);

class PrimaryMetric extends ConsumerWidget {
  const PrimaryMetric({
    super.key,
    required this.data,
    required this.comparisonPeriod,
    required this.onComparisonChanged,
    required this.observationStatus,
    required this.showPercentOrLabel,
    this.onComparisonIndicatorClick,
  });

  final core_domain.DashboardCardData data;
  final core_domain.TrafficPeriod comparisonPeriod;
  final ValueChanged<core_domain.TrafficPeriod> onComparisonChanged;
  final core_domain.ObservationStatus observationStatus;
  final bool showPercentOrLabel;
  final VoidCallback? onComparisonIndicatorClick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricColor = formatObservationStatusColor(context, observationStatus);
    final primary = data.primaryValue;
    final appState = ref.watch(core_domain.appProvider).asData?.value;
    final detectionType = appState?.detectionType;
    final unit = primary == null ? '' : formatDashboardMetricUnit(context, data.metric, detectionType, primary);
    TextStyle primaryMetricStyle = core_domain.isHourlyRate(data.metric)
        ? primaryMetricStyleBig
        : primaryMetricStyleSmall;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // live and past hour status chips
            DashboardChip.colored(
              label: formatObservationStatusLabel(context, observationStatus),
              tooltip: formatObservationStatusTooltip(context, observationStatus),
              color: metricColor,
            ),
            const SizedBox(width: 4),
            if (observationStatus == core_domain.ObservationStatus.started)
              DashboardChip.colored(
                label: context.l.insight_past_hour_label,
                tooltip: context.l.insight_past_hour_label,
                color: metricColor,
              ),

            // metric value and unit
            Expanded(
              child: Text.rich(
                textAlign: TextAlign.end,
                TextSpan(
                  children: [
                    TextSpan(
                      text: primary == null ? '—' : formatDashboardMetricValue(context, data.metric, primary),
                      style: primaryMetricStyle.copyWith(color: metricColor),
                    ),
                    if (unit.isNotEmpty)
                      TextSpan(
                        text: ' $unit',
                        style: primaryMetricUnitStyle.copyWith(color: metricColor),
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
              primaryValue: primary,
              comparisonValue: data.comparisonValue,
              comparisonLabel: formatDashboardMetricValueUnit(
                context,
                data.metric,
                data.comparisonValue,
                detectionType,
              ),
              showPercentOrLabel: showPercentOrLabel,
              onClick: onComparisonIndicatorClick,
            ),
          ],
        ),
      ],
    );
  }
}
