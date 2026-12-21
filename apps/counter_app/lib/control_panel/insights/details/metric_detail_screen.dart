import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/insight/observation_series_helpers.dart';
import 'package:counter_app/control_panel/insights/business_period_row.dart';
import 'package:counter_app/control_panel/insights/dashboard_formatter.dart';
import 'package:counter_app/control_panel/insights/primary_metric.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:liquid_glass_widgets/widgets/feedback/glass_progress_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

import '../../business_period_util.dart';
import '../../utils/dashboard_utils.dart';
import '../../utils/format_compact_duration.dart';
import '../metric_detail_period_dropdown.dart';
import 'breakdown_row.dart';
import 'equation.dart';
import 'observation_tile.dart';

class MetricDetailScreen extends ConsumerStatefulWidget {
  const MetricDetailScreen({required this.areaId, required this.metric, super.key});

  final int areaId;
  final core_domain.DashboardMetric metric;

  @override
  ConsumerState<MetricDetailScreen> createState() => _MetricDetailScreenState();
}

class _MetricDetailScreenState extends ConsumerState<MetricDetailScreen> {
  core_domain.TrafficPeriod _trafficPeriod = core_domain.TrafficPeriod.today;
  DateTime _customDate = DateUtils.dateOnly(DateTime.now());
  final Map<int, bool> _expandedHours = {};
  final Map<int, bool> _expandedBusinessPeriods = {};
  late Future<core_domain.ObservationSeries?> _observationsFuture;
  (core_domain.TrafficPeriod, DateTime)? _loadedKey;

  @override
  void initState() {
    super.initState();
    _observationsFuture = _loadObservations(_trafficPeriod, _customDate);
  }

  Future<core_domain.ObservationSeries?> _loadObservations(
    core_domain.TrafficPeriod period,
    DateTime customDate,
  ) async {
    final insight = ref.read(core_domain.insightServiceProvider);
    core_domain.ObservationSeries? observations;
    switch (period) {
      case core_domain.TrafficPeriod.liveToday:
      case core_domain.TrafficPeriod.today:
        // don't include real-time observations here
        observations = await insight.getObservationsFromToday();
        break;
      case core_domain.TrafficPeriod.yesterday:
        observations = await insight.getObservationsFromYesterday();
        break;
      case core_domain.TrafficPeriod.sameDayLastWeek:
        observations = await insight.getObservationsFromSameDayLastWeek();
        break;
      case core_domain.TrafficPeriod.customDay:
        final date = DateUtils.dateOnly(customDate);
        observations = DateUtils.isSameDay(date, DateTime.now())
            ? await insight.getObservationsFromToday()
            : await insight.getObservationsByDate(date);
        break;
      case core_domain.TrafficPeriod.lastMonthAverage:
        observations = await insight.getObservationsFromLastMonth();
        break;
      case core_domain.TrafficPeriod.lastYearAverage:
        observations = await insight.getObservationsFromLastYear();
        break;
    }
    if (observations == null) {
      return null;
    }
    return observations;
  }

  Future<void> _selectPeriod(core_domain.TrafficPeriod period) async {
    var customDate = _customDate;
    if (period == core_domain.TrafficPeriod.customDay) {
      final today = DateUtils.dateOnly(DateTime.now());
      final selectedDate = await showDatePicker(
        context: context,
        initialDate: customDate.isAfter(today) ? today : customDate,
        firstDate: DateTime(2000),
        lastDate: today,
      );
      if (selectedDate == null || !mounted) return;
      customDate = DateUtils.dateOnly(selectedDate);
    }
    setState(() {
      _trafficPeriod = period;
      _customDate = customDate;
      _expandedHours.clear();
      _expandedBusinessPeriods.clear();
      _observationsFuture = _loadObservations(period, customDate);
    });
  }

  List<ObservationTile> buildHourlyObservations(
    core_domain.ObservationSeries? observations,
    core_domain.Target detectionType,
    DateFormat timeFormat,
  ) {
    if (observations == null || observations.isEmpty) return [];
    final now = DateTime.now();
    final filledObservations = fillSeriesHours(observations, now: now, target: detectionType);

    final byHour = <int, List<core_domain.Observation>>{};
    for (final observation in filledObservations) {
      byHour.putIfAbsent(observation.hour, () => []).add(observation);
    }
    final sortedHours = byHour.keys.toList()..sort();
    final result = <ObservationTile>[];
    final observationDateTime = filledObservations.first.dateTime;

    for (final hour in sortedHours) {
      final hourStart = DateTime(observationDateTime.year, observationDateTime.month, observationDateTime.day, hour);
      final showInProgress = !now.isBefore(hourStart) && now.isBefore(hourStart.add(const Duration(hours: 1)));

      result.add(
        ObservationTile(
          initiallyExpanded: showInProgress,
          isExpanded: _expandedHours[hour],
          onExpansionChanged: (expanded) {
            setState(() => _expandedHours[hour] = expanded);
          },
          observations: byHour[hour]!,
          areaId: widget.areaId,
          metric: widget.metric,
          timeFormat: timeFormat,
          detectionType: detectionType,
          showInProgress: showInProgress,
        ),
      );
    }

    return result;
  }

  List<ObservationTile> buildBusinessPeriodObservations(
    core_domain.ObservationSeries? observations,
    List<core_domain.BusinessPeriod> businessPeriods,
    core_domain.Target detectionType,
    DateFormat timeFormat,
  ) {
    final now = DateTime.now();
    final filledObservations = fillBusinessPeriods(
      observations ?? core_domain.ObservationSeries.empty,
      now: now,
      businessPeriods: businessPeriods,
      target: detectionType,
      dateWhenEmpty: _dateForEmptyObservations(now),
    );
    final groups = groupDashboardObservationsByBusinessPeriod(filledObservations, businessPeriods);
    final isCurrentDateSelection =
        _trafficPeriod == core_domain.TrafficPeriod.today ||
        (_trafficPeriod == core_domain.TrafficPeriod.customDay && DateUtils.isSameDay(_customDate, now));

    return [
      for (final group in groups)
        _buildBusinessPeriodTile(
          group,
          detectionType,
          timeFormat,
          isCurrentDateSelection && group.period.isInProgress(now),
        ),
    ];
  }

  DateTime _dateForEmptyObservations(DateTime now) {
    switch (_trafficPeriod) {
      case core_domain.TrafficPeriod.liveToday:
      case core_domain.TrafficPeriod.today:
        return now;
      case core_domain.TrafficPeriod.yesterday:
        return DateTime(now.year, now.month, now.day - 1);
      case core_domain.TrafficPeriod.sameDayLastWeek:
        return DateTime(now.year, now.month, now.day - 7);
      case core_domain.TrafficPeriod.customDay:
        return _customDate;
      case core_domain.TrafficPeriod.lastMonthAverage:
      case core_domain.TrafficPeriod.lastYearAverage:
        return now;
    }
  }

  ObservationTile _buildBusinessPeriodTile(
    DashboardBusinessPeriodGroup group,
    core_domain.Target detectionType,
    DateFormat timeFormat,
    bool showInProgress,
  ) {
    final period = group.period;
    return ObservationTile(
      initiallyExpanded: showInProgress,
      isExpanded: _expandedBusinessPeriods[period.id],
      onExpansionChanged: (expanded) => setState(() => _expandedBusinessPeriods[period.id] = expanded),
      observations: group.observations,
      areaId: widget.areaId,
      metric: widget.metric,
      timeFormat: timeFormat,
      detectionType: detectionType,
      showInProgress: showInProgress,
      titleBuilder: (_) => Wrap(
        children: [
          Text(period.name, style: observationTileTitleStyle),
          const SizedBox(width: 6),
          Text(formatBusinessPeriod(context, period), style: businessPeriodTimeStyle),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = ref.watch(core_domain.appProvider).asData?.value;
    if (appState == null) return const SizedBox.shrink();

    ref.listen(core_domain.insightStateProvider, (previous, next) {
      if (_trafficPeriod != core_domain.TrafficPeriod.today) return;
      if (previous?.businessDate == next.businessDate && previous?.todaySeries == next.todaySeries) {
        return;
      }
      setState(() {
        _observationsFuture = _loadObservations(_trafficPeriod, _customDate);
      });
    });

    final locale = Localizations.localeOf(context).toString();
    final timeFormat = DateFormat.Hm(locale);
    final metricLabel = formatMetricLabel(context, widget.metric);
    final metricHelp = formatMetricHelp(context, widget.metric);

    return feature_pip.PipScaffold(
      title: metricLabel,
      builder: (scrollController) => FutureBuilder<core_domain.ObservationSeries?>(
        key: ValueKey((_trafficPeriod, _customDate)),
        future: _observationsFuture,
        builder: (context, snapshot) {
          final loadKey = (_trafficPeriod, _customDate);
          if (snapshot.connectionState == ConnectionState.done) {
            _loadedKey = loadKey;
          }
          // Null results are valid, so `hasData` can't tell a refresh from the first load.
          if (snapshot.connectionState == ConnectionState.waiting && _loadedKey != loadKey) {
            return const Center(child: GlassProgressIndicator.circular(strokeWidth: 2.5, color: Colors.white));
          }
          if (snapshot.hasError) {
            return Center(child: Text(context.l.insight_error));
          }
          final observations = snapshot.data;
          final now = DateTime.now();
          final isCurrentDateSelection =
              _trafficPeriod == core_domain.TrafficPeriod.today ||
              _trafficPeriod == core_domain.TrafficPeriod.liveToday ||
              (_trafficPeriod == core_domain.TrafficPeriod.customDay && DateUtils.isSameDay(_customDate, now));

          final items = observations?.items ?? const <core_domain.Observation>[];
          final total = getDashboardMetricAggregateValue(items, widget.areaId, widget.metric) ?? 0;
          final totalCoveredSeconds = getDashboardCoveredSeconds(items);

          return SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(vertical: feature_pip.kScrollContentAppbarPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Text(metricHelp, style: Theme.of(context).textTheme.bodySmall),
                ),
                // select the period for the observations
                MetricDetailPeriodDropdown(value: _trafficPeriod, customDate: _customDate, onChanged: _selectPeriod),
                _PrimaryMetricDetail(
                  areaId: widget.areaId,
                  metric: widget.metric,
                  observations: observations,
                  useRealtime: isCurrentDateSelection,
                ),
                ...buildBusinessPeriodObservations(observations, appState.businessPeriods, appState.target, timeFormat),
                //                if (businessPeriodTiles.isNotEmpty)
                //                const Padding(padding: EdgeInsets.fromLTRB(16, 8, 16, 16), child: Divider(height: 1)),
                ...buildHourlyObservations(observations, appState.target, timeFormat),
                if (observations != null && observations.isNotEmpty)
                  feature_pip.PipPanel(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      children: [
                        BreakdownRow(
                          label: context.l.observation_screen_total,
                          value: formatDashboardMetricValue(context, widget.metric, total),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        BreakdownRow(
                          label: context.l.observation_screen_observed_time,
                          value: totalCoveredSeconds > 0 ? formatCompactSeconds(context, totalCoveredSeconds) : '-',
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                      ],
                    ),
                  ),
                if (observations != null && observations.isNotEmpty)
                  Equation(
                    amount: total,
                    coveredSeconds: totalCoveredSeconds,
                    metric: widget.metric,
                    detectionType: appState.target,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PrimaryMetricDetail extends ConsumerStatefulWidget {
  const _PrimaryMetricDetail({
    required this.areaId,
    required this.metric,
    required this.observations,
    required this.useRealtime,
  });

  final int areaId;
  final core_domain.DashboardMetric metric;
  final core_domain.ObservationSeries? observations;
  final bool useRealtime;

  @override
  ConsumerState<_PrimaryMetricDetail> createState() => _PrimaryMetricDetailState();
}

class _PrimaryMetricDetailState extends ConsumerState<_PrimaryMetricDetail> {
  bool _isRecentHourExpanded = true;

  @override
  Widget build(BuildContext context) {
    final appState = ref.watch(core_domain.appProvider).asData?.value;
    final detectionType = appState?.target;
    final core_domain.ObservationSeries? recentHourObservations;
    if (widget.useRealtime) {
      ref.watch(core_domain.dashboardStateProvider);
      recentHourObservations = ref
          .read(core_domain.dashboardServiceProvider)
          .findCard(widget.areaId, widget.metric)
          ?.recentHourObservations;
    } else {
      final observations = widget.observations;
      if (observations == null || observations.isEmpty) {
        recentHourObservations = null;
      } else {
        final now = DateTime.now();
        final windowEnd = now.hour * 60 + (now.minute ~/ 5 + 1) * 5;
        final windowStart = (windowEnd - 60).clamp(0, 1440).toInt();
        recentHourObservations = fillSlots(
          observations,
          observations.first.dateTime,
          windowStart,
          windowEnd,
          target: observations.first.target,
        );
      }
    }
    if (recentHourObservations == null || recentHourObservations.isEmpty) {
      return const SizedBox.shrink();
    }

    return ObservationTile(
      colorOngoing: widget.useRealtime ? Colors.green : null,
      initiallyExpanded: true,
      isExpanded: _isRecentHourExpanded,
      onExpansionChanged: (expanded) => setState(() => _isRecentHourExpanded = expanded),
      observations: recentHourObservations.items,
      areaId: widget.areaId,
      metric: widget.metric,
      timeFormat: DateFormat.Hm(Localizations.localeOf(context).toString()),
      detectionType: detectionType,
      minTileHeight: 32,
      titleBuilder: (_) => Text(context.l.insight_past_hour_label, style: observationTileTitleStyle),
      trailingBuilder: (timeText) => Text(timeText, style: primaryMetricStyleSmall),
    );
  }
}
