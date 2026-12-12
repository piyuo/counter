import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/insights/business_period_row.dart';
import 'package:counter_app/control_panel/insights/dashboard_formatter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'insight_chart.dart';
import 'primary_metric.dart';

class DashboardCard extends ConsumerStatefulWidget {
  const DashboardCard({
    super.key,
    required this.areaId,
    required this.data,
    required this.comparisonPeriod,
    required this.onComparisonChanged,
    required this.observationStatus,
    required this.detectionType,
  });

  final int areaId;
  final core_domain.DashboardCardData data;
  final core_domain.TrafficPeriod comparisonPeriod;
  final ValueChanged<core_domain.TrafficPeriod> onComparisonChanged;
  final core_domain.ObservationStatus observationStatus;
  final core_domain.DetectionType? detectionType;

  @override
  ConsumerState<DashboardCard> createState() => _DashboardCardState();
}

class _DashboardCardState extends ConsumerState<DashboardCard> {
  bool showPercentOrLabel = true;

  void onComparisonIndicatorClick() {
    setState(() {
      showPercentOrLabel = !showPercentOrLabel;
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final areaId = widget.areaId;
    final comparisonPeriod = widget.comparisonPeriod;
    final onComparisonChanged = widget.onComparisonChanged;
    final observationStatus = widget.observationStatus;
    final detectionType = widget.detectionType;
    final theme = Theme.of(context);
    final title = formatMetricLabel(context, data.metric);
    final comparisonLabel = formatTrafficPeriodLabel(context, comparisonPeriod);
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final chartHeight = 150 + (scale - 1).clamp(0, 1.5) * 38;

    String primaryCaption() {
      if (observationStatus != core_domain.ObservationStatus.started) {
        return context.l.insight_counting_paused_last_recorded;
      }
      if (data.primaryValue == null) {
        return '';
      }
      return formatCoverSeconds(context, data.primaryCoveredSeconds);
    }

    return Card(
      color: Colors.black12,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(9, 2, 9, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              subtitle: Text(
                primaryCaption(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
              ),
              trailing: Padding(padding: const EdgeInsets.only(right: 8.0), child: Icon(Icons.arrow_forward_ios)),
              onTap: () {
                ref.push(core_domain.OpenMetricDetail(areaId: areaId, metric: data.metric));
              },
            ),
            PrimaryMetric(
              data: data,
              comparisonPeriod: comparisonPeriod,
              onComparisonChanged: onComparisonChanged,
              observationStatus: observationStatus,
              showPercentOrLabel: showPercentOrLabel,
              onComparisonIndicatorClick: onComparisonIndicatorClick,
            ),
            const SizedBox(height: 6),
            Divider(height: 1, color: theme.dividerColor.withValues(alpha: 0.45)),
            const SizedBox(height: 4),
            for (final period in data.periods)
              BusinessPeriodRow(
                periodData: period,
                metric: data.metric,
                comparisonPeriod: comparisonPeriod,
                onComparisonChanged: onComparisonChanged,
                detectionType: detectionType,
                showPercentOrLabel: showPercentOrLabel,
                onComparisonIndicatorClick: onComparisonIndicatorClick,
              ),
            const SizedBox(height: 8),
            InsightChart(
              data: data,
              metricLabel: title,
              comparisonLabel: comparisonLabel,
              height: chartHeight.toDouble(),
              showLiveMarker: observationStatus == core_domain.ObservationStatus.started,
              detectionType: detectionType,
            ),
          ],
        ),
      ),
    );
  }
}
