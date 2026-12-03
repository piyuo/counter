// Contents: BusinessPeriodRow and private business-period formatting helpers.

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/insights/dashboard_formatter.dart';
import 'package:counter_app/control_panel/insights/insight_comparison_indicator.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_l10n/shared_l10n.dart';

import '../utils/format_compact_duration.dart';
import 'dashboard_chip.dart';
import 'insight_comparison_period_dropdown.dart';

const businessPeriodTimeStyle = TextStyle(
  fontSize: 13,
  fontFeatures: [FontFeature.tabularFigures()],
  color: Colors.grey,
);

const _textIndicatorStyle = TextStyle(
  fontSize: 13,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
  color: Colors.grey,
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
    final timeRange = '${_formatMinute(context, period.startMinute)} - ${_formatMinute(context, period.endMinute)}';
    final primaryValue = periodData.primaryValue;
    final title = period.name;
    final comparisonValue = periodData.comparisonValue;
    final hasComparison = periodData.comparisonValue != null;
    final comparisonLabel = formatDashboardMetricValueUnit(context, metric, comparisonValue, detectionType);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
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
              Text(
                primaryValue == null ? '—' : _formatPeriodMetricValue(context, metric, primaryValue),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          // Row 2: time range (left), comparison (right)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: 94, child: Text(timeRange, style: businessPeriodTimeStyle)),
              if (!hasComparison)
                Expanded(
                  child: Text('-', textAlign: TextAlign.end, style: theme.textTheme.bodySmall),
                ),
              if (hasComparison) ...[
                SizedBox(
                  width: 104,
                  child: InsightComparisonPeriodDropdown(
                    value: comparisonPeriod,
                    onChanged: onComparisonChanged,
                    fontSize: 12,
                  ),
                ),

                Expanded(
                  child: InsightComparisonIndicator(
                    primaryValue: primaryValue,
                    comparisonValue: periodData.comparisonValue,
                    comparisonLabel: comparisonLabel,
                    showPercentOrLabel: showPercentOrLabel,
                    onClick: onComparisonIndicatorClick,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

String _formatPeriodMetricValue(BuildContext context, core_domain.DashboardMetric metric, double value) {
  final parts = _formatPeriodMetricParts(context, metric, value);
  return parts.unit.isEmpty ? parts.number : '${parts.number} ${parts.unit}';
}

({String number, String unit}) _formatPeriodMetricParts(
  BuildContext context,
  core_domain.DashboardMetric metric,
  double value,
) {
  final locale = Localizations.localeOf(context).toString();
  return switch (metric) {
    core_domain.DashboardMetric.passBy ||
    core_domain.DashboardMetric.stagnant ||
    core_domain.DashboardMetric.entry ||
    core_domain.DashboardMetric.exit ||
    core_domain.DashboardMetric.appear ||
    core_domain.DashboardMetric.disappear => (
      number: NumberFormat(value >= 10 ? '#,##0' : '0.#', locale).format(value),
      unit: context.l.insight_per_hour,
    ),
    core_domain.DashboardMetric.occupancyMean => (
      number: _formatNumber(context, value),
      unit: '${context.l.insight_objects_unit} ${context.l.insight_average_short}',
    ),
    core_domain.DashboardMetric.occupancyMax => (
      number: _formatNumber(context, value),
      unit: context.l.insight_objects_unit,
    ),
    core_domain.DashboardMetric.dwellTimeMean => (
      number: formatCompactDuration(context, value.round()),
      unit: context.l.insight_average_short,
    ),
    core_domain.DashboardMetric.dwellTimeMax => (number: formatCompactDuration(context, value.round()), unit: ''),
  };
}

String _formatNumber(BuildContext context, double value) =>
    NumberFormat('0.#', Localizations.localeOf(context).toString()).format(value);

String _formatMinute(BuildContext context, int minute) {
  if (minute == 1440) return '24:00';
  final time = TimeOfDay(hour: minute ~/ 60, minute: minute % 60);
  return MaterialLocalizations.of(context).formatTimeOfDay(time, alwaysUse24HourFormat: true);
}
