import 'package:core_domain/core_domain.dart' as core_domain;

class DashboardBusinessPeriodGroup {
  const DashboardBusinessPeriodGroup({required this.period, required this.observations});

  final core_domain.BusinessPeriod period;
  final List<core_domain.Observation> observations;
}

bool dashboardMetricUsesHourlyRate(core_domain.DashboardMetric metric) => core_domain.isHourlyRate(metric);

double? getDashboardMetricValue(core_domain.Observation observation, int areaId, core_domain.DashboardMetric metric) {
  final activity = observation.areas.where((area) => area.areaId == areaId).firstOrNull;
  return activity == null ? null : _getAreaMetricValue(activity, metric);
}

double? _getAreaMetricValue(core_domain.AreaActivity activity, core_domain.DashboardMetric metric) {
  return switch (metric) {
    core_domain.DashboardMetric.passBy => activity.passBy,
    core_domain.DashboardMetric.stagnant => activity.stagnant,
    core_domain.DashboardMetric.entry => activity.entry,
    core_domain.DashboardMetric.exit => activity.exit,
    core_domain.DashboardMetric.appear => activity.appear,
    core_domain.DashboardMetric.disappear => activity.disappear,
    core_domain.DashboardMetric.occupancyMean =>
      activity.occupancySampleCount == 0 ? null : activity.occupancySum / activity.occupancySampleCount,
    core_domain.DashboardMetric.occupancyMax =>
      activity.occupancySampleCount == 0 ? null : activity.occupancyMax.toDouble(),
    core_domain.DashboardMetric.dwellTimeMean =>
      activity.dwellSampleCount == 0 ? null : activity.dwellSumSeconds / activity.dwellSampleCount,
    core_domain.DashboardMetric.dwellTimeMax =>
      activity.dwellSampleCount == 0 ? null : activity.dwellMaxSeconds.toDouble(),
  };
}

typedef DashboardMetricBreakdown = ({double? amount, int coveredSeconds, ({int sum, int sampleCount})? average});

DashboardMetricBreakdown getDashboardMetricBreakdown(
  Iterable<core_domain.Observation> observations,
  int areaId,
  core_domain.DashboardMetric metric,
) {
  final coveredSeconds = getDashboardCoveredSeconds(observations);
  final activities = [
    for (final observation in observations)
      for (final activity in observation.areas)
        if (activity.areaId == areaId) activity,
  ];
  if (coveredSeconds == 0 || activities.isEmpty) {
    return (amount: null, coveredSeconds: coveredSeconds, average: null);
  }

  final average = switch (metric) {
    core_domain.DashboardMetric.occupancyMean => (
      sum: activities.fold(0, (sum, activity) => sum + activity.occupancySum),
      sampleCount: activities.fold(0, (sum, activity) => sum + activity.occupancySampleCount),
    ),
    core_domain.DashboardMetric.dwellTimeMean => (
      sum: activities.fold(0, (sum, activity) => sum + activity.dwellSumSeconds),
      sampleCount: activities.fold(0, (sum, activity) => sum + activity.dwellSampleCount),
    ),
    _ => null,
  };
  if (average != null) {
    return (
      amount: average.sampleCount == 0 ? null : average.sum / average.sampleCount,
      coveredSeconds: coveredSeconds,
      average: average,
    );
  }

  final values = activities.map((activity) => _getAreaMetricValue(activity, metric)).nonNulls;
  final amount = core_domain.isHourlyRate(metric)
      ? values.fold<double>(0, (sum, value) => sum + value)
      : values.fold<double?>(null, (maximum, value) => maximum == null || value > maximum ? value : maximum);
  return (amount: amount, coveredSeconds: coveredSeconds, average: null);
}

int getDashboardCoveredSeconds(Iterable<core_domain.Observation> observations) =>
    observations.fold(0, (total, observation) => total + observation.coveredSeconds);

List<DashboardBusinessPeriodGroup> groupDashboardObservationsByBusinessPeriod(
  Iterable<core_domain.Observation> observations,
  Iterable<core_domain.BusinessPeriod> businessPeriods,
) {
  final groups = <DashboardBusinessPeriodGroup>[];
  for (final period in businessPeriods) {
    final periodObservations = observations
        .where((observation) {
          final minuteOfDay = observation.hour * 60 + observation.minute;
          return minuteOfDay >= period.startMinute && minuteOfDay < period.endMinute;
        })
        .toList(growable: false);
    groups.add(DashboardBusinessPeriodGroup(period: period, observations: periodObservations));
  }
  return groups;
}
