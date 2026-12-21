import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/widgets/metric_activity.dart';
import 'package:counter_app/control_panel/widgets/metric_hero.dart';
import 'package:counter_app/control_panel/widgets/metric_statistics.dart';
import 'package:counter_app/control_panel/widgets/metrics_cards.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

String formatMetricCount(double value) => value == value.roundToDouble() ? value.toInt().toString() : value.toString();

List<MetricCardData> mapVisionMetricsToCardData(
  BuildContext context, {
  required core_domain.Observation observation,
  required core_domain.InterestAreaState areaState,
}) {
  final orderedAreas = [
    (id: core_domain.kGlobalAreaId, name: ''),
    for (final area in areaState.areas) (id: area.id, name: area.name),
  ];

  final areaColors = {for (final area in areaState.areas) area.id: area.color};
  final panels = <MetricCardData>[];

  for (final area in orderedAreas) {
    final metrics = observation.areas.where((e) => e.areaId == area.id).firstOrNull;
    if (metrics == null) {
      continue;
    }

    final valueColor = area.id == core_domain.kGlobalAreaId
        ? Colors.lightBlue
        : (areaColors[area.id] ?? Colors.lightBlue);

    panels.add(
      MetricCardData(
        title: area.id == core_domain.kGlobalAreaId ? null : area.name,
        valueColor: valueColor,

        hero: HeroMetricData(
          value: metrics.occupancySampleCount > 0 && metrics.occupancyLast >= 0 ? '${metrics.occupancyLast}' : '-',
          label: context.l.current_occupancy,
          valueColor: Colors.grey.shade900,
        ),

        activity: ActivityMetricData(
          passBy: formatMetricCount(metrics.passBy),
          stayed: formatMetricCount(metrics.stagnant),
          entered: formatMetricCount(metrics.entry),
          exited: formatMetricCount(metrics.exit),
        ),

        details: DetailMetricData(
          appeared: formatMetricCount(metrics.appear),
          disappeared: formatMetricCount(metrics.disappear),
        ),

        summary: SummaryMetricData(
          avgOccupancy: metrics.occupancyMean.toStringAsFixed(1),
          maxOccupancy: '${metrics.occupancyMax}',
          avgDwellSeconds: metrics.dwellMeanSeconds,
          maxDwellSeconds: metrics.dwellMaxSeconds,
        ),
      ),
    );
  }

  return panels;
}

List<MetricCardData> mapPayloadMetricsToCardData({required List<core_domain.AreaActivity> areas}) {
  final orderedAreas = [...areas]..sort((a, b) => a.areaId.compareTo(b.areaId));

  return [
    for (final area in orderedAreas)
      MetricCardData(
        title: area.areaId == core_domain.kGlobalAreaId ? null : 'Area ${area.areaId}',
        valueColor: Colors.white,

        hero: HeroMetricData(value: '-', label: 'Occupancy', valueColor: Colors.grey.shade900),

        activity: ActivityMetricData(
          passBy: formatMetricCount(area.passBy),
          stayed: formatMetricCount(area.stagnant),
          entered: formatMetricCount(area.entry),
          exited: formatMetricCount(area.exit),
        ),

        details: DetailMetricData(
          appeared: formatMetricCount(area.appear),
          disappeared: formatMetricCount(area.disappear),
        ),

        summary: SummaryMetricData(
          avgOccupancy: area.occupancyMean.toStringAsFixed(1),
          maxOccupancy: '${area.occupancyMax}',
          avgDwellSeconds: area.dwellMeanSeconds,
          maxDwellSeconds: area.dwellMaxSeconds,
        ),
      ),
  ];
}
