// Contents: BusinessPeriodRow and private business-period formatting helpers.

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/insights/dashboard_formatter.dart';
import 'package:counter_app/control_panel/insights/insight_comparison_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'dashboard_chip.dart';
import 'insight_comparison_period_dropdown.dart';

const businessPeriodTimeStyle = TextStyle(
  fontSize: 11,
  fontFeatures: [FontFeature.tabularFigures()],
  color: Colors.grey,
);

const _valueStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFeatures: [FontFeature.tabularFigures()]);
const _emptyValueStyle = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w600,
  color: Colors.grey,
  fontFeatures: [FontFeature.tabularFigures()],
);

class BusinessPeriodRow extends StatelessWidget {
  const BusinessPeriodRow({
    super.key,
    required this.periodData,
    required this.metric,
    required this.comparisonPeriod,
    required this.onComparisonChanged,
    required this.detectionType,
    this.onComparisonIndicatorClick,
    required this.showPercentOrLabel,
  });

  final core_domain.DashboardPeriodData periodData;
  final core_domain.DashboardMetric metric;
  final core_domain.TrafficPeriod comparisonPeriod;
  final ValueChanged<core_domain.TrafficPeriod> onComparisonChanged;
  final core_domain.DetectionType? detectionType;
  final VoidCallback? onComparisonIndicatorClick;
  final bool showPercentOrLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final period = periodData.period;
    final timeRange = formatTimeRange(context, period.startMinute, period.endMinute);

    final primaryValue = periodData.primaryValue;
    final title = period.name;
    final comparisonValue = periodData.comparisonValue;
    final hasComparison = periodData.comparisonValue != null;
    final comparisonLabel = formatDashboardMetricValueUnit(context, metric, comparisonValue, detectionType);

    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Row 1: title + chips (left), metric value (right)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    if (periodData.period.isInProgress(DateTime.now()))
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: DashboardChip.green(label: context.l.insight_period_in_progress),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              primaryValue == null
                  ? Text(
                      '-',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: _emptyValueStyle,
                    )
                  : Text(
                      formatDashboardMetricValueUnit(context, metric, primaryValue, detectionType),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: _valueStyle,
                    ),
            ],
          ),
          // Row 2: time range (left), comparison (right)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: 92, child: Text(timeRange, style: businessPeriodTimeStyle, maxLines: 1)),
              if (!hasComparison)
                Expanded(
                  child: Text('-', textAlign: TextAlign.end, style: _emptyValueStyle),
                ),
              if (hasComparison) ...[
                SizedBox(
                  width: 102,
                  child: InsightComparisonPeriodDropdown(
                    value: comparisonPeriod,
                    onChanged: onComparisonChanged,
                    fontSize: 11,
                  ),
                ),
                const Spacer(),
                InsightComparisonIndicator(
                  primaryValue: primaryValue,
                  comparisonValue: periodData.comparisonValue,
                  comparisonLabel: comparisonLabel,
                  showPercentOrLabel: showPercentOrLabel,
                  onClick: onComparisonIndicatorClick,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
