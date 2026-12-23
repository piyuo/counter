import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/utils/dashboard_utils.dart';
import 'package:counter_app/control_panel/utils/format_compact_duration.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

import '../dashboard_formatter.dart';

class Equation extends StatelessWidget {
  const Equation({required this.breakdown, required this.metric, required this.detectionType, super.key});

  final DashboardMetricBreakdown breakdown;
  final core_domain.DashboardMetric metric;
  final core_domain.Target? detectionType;

  @override
  Widget build(BuildContext context) {
    final isRate = core_domain.isHourlyRate(metric);
    final amount = breakdown.amount;
    final average = breakdown.average;
    final String text;
    if (amount == null) {
      text = breakdown.coveredSeconds == 0
          ? context.l.observation_screen_no_observations
          : context.l.observation_screen_no_data;
    } else if (isRate) {
      final count = formatDashboardValue(context, amount);
      final observed = formatCompactSeconds(context, breakdown.coveredSeconds);
      final hour = formatCompactSeconds(context, 3600);
      final rate = hourlyRate(amount, breakdown.coveredSeconds);
      final result = formatDashboardMetricValueUnit(context, metric, rate, detectionType);
      text = '$count ÷ $observed × $hour = $result';
    } else {
      final result = formatDashboardMetricValueUnit(context, metric, amount, detectionType);
      if (average == null) {
        text = result;
      } else {
        final sum = metric == core_domain.DashboardMetric.dwellTimeMean
            ? formatCompactSeconds(context, average.sum)
            : formatDashboardValue(context, average.sum.toDouble());
        final samples = formatDashboardValue(context, average.sampleCount.toDouble());
        text = '$sum ÷ $samples = $result';
      }
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            isRate ? context.l.observation_screen_rate_calculation : formatMetricLabel(context, metric),
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
