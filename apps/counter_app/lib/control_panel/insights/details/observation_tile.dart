import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/insights/dashboard_formatter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:shared_l10n/shared_l10n.dart';

import '../../utils/dashboard_utils.dart';
import '../../utils/format_compact_duration.dart';
import 'breakdown_row.dart';
import 'equation.dart';

typedef ObservationHeaderBuilder = Widget Function(String value);

const _timeColumnWidth = 112.0;
const _observedColumnWidth = 68.0;
const _columnSpacing = 6.0;

const observationTileTitleStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w700,
  fontFeatures: [FontFeature.tabularFigures()],
);

const observationTileTimeStyle = TextStyle(fontSize: 14, fontFeatures: [FontFeature.tabularFigures()]);

class ObservationTile extends StatelessWidget {
  const ObservationTile({
    this.initiallyExpanded = false,
    required this.isExpanded,
    required this.observations,
    required this.areaId,
    required this.metric,
    required this.timeFormat,
    super.key,
    this.onExpansionChanged,
    this.detectionType,
    this.titleBuilder,
    this.trailingBuilder,
    this.minTileHeight = 16,
    this.showInProgress = false,
    this.colorOngoing,
  });

  final bool initiallyExpanded;
  final bool? isExpanded;
  final ValueChanged<bool>? onExpansionChanged;
  final List<core_domain.Observation> observations;
  final int areaId;
  final core_domain.DashboardMetric metric;
  final DateFormat timeFormat;
  final core_domain.DetectionType? detectionType;
  final ObservationHeaderBuilder? titleBuilder;
  final ObservationHeaderBuilder? trailingBuilder;
  final double minTileHeight;
  final bool showInProgress;
  final Color? colorOngoing;

  @override
  Widget build(BuildContext context) {
    double? observedSubtotal = core_domain.aggregateObservationSubtotal(
      observations: observations,
      areaId: areaId,
      metric: metric,
    );
    int coveredSeconds = core_domain.getCoveredSeconds(observations);
    final timeText = observations.isEmpty ? '' : _formatHourRange(observations.first.hour, timeFormat);
    String trailingText = observedSubtotal == null
        ? '-'
        : formatDashboardMetricHourlyTotal(context, metric, observedSubtotal, coveredSeconds, detectionType);
    final subtotalText = formatDashboardMetricValue(context, metric, observedSubtotal);
    final columnHeadingStyle = Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600);

    return ExpansionTile(
      initiallyExpanded: initiallyExpanded,
      onExpansionChanged: onExpansionChanged,
      dense: true,
      minTileHeight: minTileHeight,
      tilePadding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      leading: Icon((isExpanded ?? initiallyExpanded) ? Icons.expand_less : Icons.expand_more),
      title: titleBuilder != null
          ? titleBuilder!('')
          : Wrap(
              children: [
                Text(timeText, style: observationTileTitleStyle),
                const SizedBox(width: 4),
              ],
            ),
      trailing: trailingBuilder != null ? trailingBuilder!(trailingText) : Text(trailingText),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(52, 0, 16, 0),
          child: Row(
            children: [
              SizedBox(
                width: _timeColumnWidth,
                child: Text(context.l.observation_screen_time, style: columnHeadingStyle, maxLines: 1),
              ),
              const SizedBox(width: _columnSpacing),
              SizedBox(
                width: _observedColumnWidth,
                child: Text(
                  context.l.observation_screen_observed,
                  maxLines: 1,
                  textAlign: TextAlign.right,
                  style: columnHeadingStyle,
                ),
              ),
              const SizedBox(width: _columnSpacing),
              Expanded(
                child: Text(
                  context.l.observation_screen_count,
                  textAlign: TextAlign.right,
                  style: columnHeadingStyle,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        for (final observation in observations)
          Padding(
            padding: const EdgeInsets.fromLTRB(52, 0, 16, 0),
            child: Row(
              children: [
                SizedBox(
                  width: _timeColumnWidth,
                  child: Text(
                    '${timeFormat.format(observation.dateTime)} - ${timeFormat.format(observation.dateTime.add(const Duration(minutes: 5)))}',
                    style: observationTileTimeStyle.copyWith(
                      color: colorOngoing != null
                          ? observation.isOngoing
                                ? colorOngoing
                                : null
                          : null,
                    ),
                  ),
                ),
                const SizedBox(width: _columnSpacing),
                SizedBox(
                  width: _observedColumnWidth,
                  child: Text(
                    observation.isMissing ? '-' : formatCompactSeconds(context, observation.coveredSeconds),
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: colorOngoing != null
                          ? observation.isOngoing
                                ? colorOngoing
                                : null
                          : null,
                    ),
                  ),
                ),
                const SizedBox(width: _columnSpacing),
                Expanded(
                  child: Text(
                    textAlign: TextAlign.right,
                    formatDashboardMetricValue(context, metric, getDashboardMetricValue(observation, areaId, metric)),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: colorOngoing != null
                          ? observation.isOngoing
                                ? colorOngoing
                                : null
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (showInProgress)
          Padding(
            padding: const EdgeInsets.fromLTRB(52, 8, 16, 8),
            child: Text(context.l.insight_period_in_progress, style: TextStyle(color: Colors.green)),
          ),
        const SizedBox(height: 8),
        Padding(padding: const EdgeInsets.fromLTRB(52, 0, 16, 0), child: const Divider(height: 1)),
        const SizedBox(height: 8),
        BreakdownRow(label: context.l.observation_screen_subtotal, value: subtotalText),
        BreakdownRow(
          label: context.l.observation_screen_observed_time,
          value: coveredSeconds > 0 ? formatCompactSeconds(context, coveredSeconds) : '-',
        ),
        const SizedBox(height: 8),
        // Equation showing the hourly rate calculation
        Equation(
          amount: observedSubtotal,
          coveredSeconds: coveredSeconds,
          metric: metric,
          detectionType: detectionType,
        ),
      ],
    );
  }

  String _formatHourRange(int hour, DateFormat timeFormat) {
    final hourStart = DateTime(2000, 1, 1, hour);
    return '${timeFormat.format(hourStart)} – ${timeFormat.format(hourStart.add(const Duration(hours: 1)))}';
  }
}
