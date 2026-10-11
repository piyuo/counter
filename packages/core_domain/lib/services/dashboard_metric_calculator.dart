import 'package:core_domain/services/dashboard_service.dart';

import '../model/observation.dart';
import '../model/observation_series.dart';

double totalCount(Iterable<num> counts) => counts.fold<double>(0, (sum, count) => sum + count);

double hourlyRate(Iterable<num> counts, int coveredSeconds) {
  final total = counts.fold<double>(0, (sum, count) => sum + count);
  return total / coveredSeconds * 3600;
}

double? weightedMean(Iterable<num> sums, Iterable<int> sampleCounts) {
  final count = sampleCounts.fold<int>(0, (a, b) => a + b);
  if (count == 0) return null;

  final sum = sums.fold<double>(0, (a, b) => a + b);
  return sum / count;
}

double maximum(Iterable<num> values) {
  return values.reduce((a, b) => a > b ? a : b).toDouble();
}

double? aggregateObservationMetric({
  required Iterable<Observation> observations,
  required int areaId,
  required DashboardMetric metric,
}) {
  final coveredSeconds = getCoveredSeconds(observations);
  if (coveredSeconds == 0) return null;

  final activities = [
    for (final observation in observations)
      for (final activity in observation.areas)
        if (activity.areaId == areaId) activity,
  ];

  if (activities.isEmpty) return null;

  return switch (metric) {
    DashboardMetric.passBy => hourlyRate(activities.map((a) => a.passBy), coveredSeconds),

    DashboardMetric.stagnant => hourlyRate(activities.map((a) => a.stagnant), coveredSeconds),

    DashboardMetric.entry => hourlyRate(activities.map((a) => a.entry), coveredSeconds),

    DashboardMetric.exit => hourlyRate(activities.map((a) => a.exit), coveredSeconds),

    DashboardMetric.appear => hourlyRate(activities.map((a) => a.appear), coveredSeconds),

    DashboardMetric.disappear => hourlyRate(activities.map((a) => a.disappear), coveredSeconds),

    DashboardMetric.occupancyMean => weightedMean(
      activities.map((a) => a.occupancySum),
      activities.map((a) => a.occupancySampleCount),
    ),

    DashboardMetric.occupancyMax => maximum(activities.map((a) => a.occupancyMax)),

    DashboardMetric.dwellTimeMean => weightedMean(
      activities.map((a) => a.dwellSumSeconds),
      activities.map((a) => a.dwellSampleCount),
    ),

    DashboardMetric.dwellTimeMax => maximum(activities.map((a) => a.dwellMaxSeconds)),
  };
}

double? aggregateObservationMetricInRange({
  required ObservationSeries series,
  required int startMinute,
  required int endMinute,
  required int areaId,
  required DashboardMetric metric,
  required int expectedSeconds,
}) {
  final observationsInRange = series.where((observation) {
    final minute = observation.hour * 60 + observation.minute;
    return minute >= startMinute && minute < endMinute;
  });

  return aggregateObservationMetric(observations: observationsInRange, areaId: areaId, metric: metric);
}

double? aggregateObservationMetricInHour({
  required ObservationSeries series,
  required int areaId,
  required DashboardMetric metric,
  required int hour,
}) {
  final observationsInHour = series.where((observation) => observation.hour == hour);
  return aggregateObservationMetric(observations: observationsInHour, areaId: areaId, metric: metric);
}

double? aggregateObservationSubtotal({
  required Iterable<Observation> observations,
  required int areaId,
  required DashboardMetric metric,
}) {
  final coveredSeconds = getCoveredSeconds(observations);
  if (coveredSeconds == 0) return null;

  final activities = [
    for (final observation in observations)
      for (final activity in observation.areas)
        if (activity.areaId == areaId) activity,
  ];

  if (activities.isEmpty) return null;

  return switch (metric) {
    DashboardMetric.passBy => totalCount(activities.map((a) => a.passBy)),

    DashboardMetric.stagnant => totalCount(activities.map((a) => a.stagnant)),

    DashboardMetric.entry => totalCount(activities.map((a) => a.entry)),

    DashboardMetric.exit => totalCount(activities.map((a) => a.exit)),

    DashboardMetric.appear => totalCount(activities.map((a) => a.appear)),

    DashboardMetric.disappear => totalCount(activities.map((a) => a.disappear)),

    DashboardMetric.occupancyMean => weightedMean(
      activities.map((a) => a.occupancySum),
      activities.map((a) => a.occupancySampleCount),
    ),

    DashboardMetric.occupancyMax => maximum(activities.map((a) => a.occupancyMax)),

    DashboardMetric.dwellTimeMean => weightedMean(
      activities.map((a) => a.dwellSumSeconds),
      activities.map((a) => a.dwellSampleCount),
    ),

    DashboardMetric.dwellTimeMax => maximum(activities.map((a) => a.dwellMaxSeconds)),
  };
}

/// Sums observation-level coverage, which is not specific to an area or metric.
int getCoveredSeconds(Iterable<Observation> observations) =>
    observations.fold(0, (total, observation) => total + observation.coveredSeconds);
