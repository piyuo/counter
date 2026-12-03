import 'package:core_domain/model/observation_series.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/business_period.dart';

part 'dashboard_service.freezed.dart';
part 'dashboard_service.g.dart';

enum DashboardMetric {
  passBy,
  stagnant,
  entry,
  exit,
  appear,
  disappear,
  occupancyMean,
  occupancyMax,
  dwellTimeMean,
  dwellTimeMax,
}

bool isHourlyRate(DashboardMetric metric) => switch (metric) {
  DashboardMetric.passBy ||
  DashboardMetric.stagnant ||
  DashboardMetric.entry ||
  DashboardMetric.exit ||
  DashboardMetric.appear ||
  DashboardMetric.disappear => true,
  DashboardMetric.occupancyMean ||
  DashboardMetric.occupancyMax ||
  DashboardMetric.dwellTimeMean ||
  DashboardMetric.dwellTimeMax => false,
};

abstract class DashboardKpi {
  const DashboardKpi({required this.metric});

  final DashboardMetric metric;

  double get value;
}

// passBy, stagnant, entry, exit,appear,disappear
class DashboardKpiHourly extends DashboardKpi {
  const DashboardKpiHourly({required super.metric, required this.eventCount, required this.coveredSeconds});

  final int eventCount;
  final int coveredSeconds;

  @override
  double get value => eventCount / coveredSeconds * 3600; // count per second then scaled to per hour
}

// occupancyMean, dwellTimeMean
class DashboardKpiMean extends DashboardKpi {
  const DashboardKpiMean({required super.metric, required this.sum, required this.sampleCount});

  final int sum;
  final int sampleCount;

  @override
  double get value => sum / sampleCount;
}

class DashboardMeasurement {
  const DashboardMeasurement({
    required this.amount,
    required this.metric,
    required this.expectedSeconds,
    required this.coveredSeconds,
  });

  final double amount;
  final DashboardMetric metric;
  final int expectedSeconds;
  final int coveredSeconds;
  //  double get coverage => expectedSeconds == 0 ? 0 : coveredSeconds / expectedSeconds;
}

class DashboardChartPoint {
  const DashboardChartPoint({required this.minuteOfDay, this.todayValue, this.comparisonValue});

  final int minuteOfDay;
  final double? todayValue;
  final double? comparisonValue;
}

class DashboardAreaData {
  const DashboardAreaData({required this.areaId, required this.name, required this.isGlobal, required this.cards});

  final int areaId;
  final String? name;
  final bool isGlobal;
  final List<DashboardCardData> cards;

  DashboardCardData card(DashboardMetric metric) => cards.firstWhere((card) => card.metric == metric);
}

class DashboardPeriodData {
  const DashboardPeriodData({required this.period, required this.primaryValue, required this.comparisonValue});
  final BusinessPeriod period;
  final double? primaryValue;
  final double? comparisonValue;
}

/// check aggregateObservationMetric() to see how value is calculated for this metric.
/// all value should share same unit, for example , pass-by use hourly rate, so primaryValue/comparisonValue/ periods/chartPoints should all use hourly rate so user can compare with them
class DashboardCardData {
  const DashboardCardData({
    required this.metric,
    required this.primaryValue,
    required this.primaryCoveredSeconds,
    required this.comparisonValue,
    required this.periods,
    required this.chartPoints,
    required this.recentHourObservations,
  });

  /// The metric associated with this card.
  final DashboardMetric metric;

  /// The primary value for this metric.
  final double? primaryValue;

  /// The number of seconds covered for the primary value.
  final int primaryCoveredSeconds;

  /// The comparison value for this metric.
  final double? comparisonValue;

  /// let user double check the recent hour observations.
  final ObservationSeries? recentHourObservations;

  /// The list of period data for this card.
  final List<DashboardPeriodData> periods;

  /// The list of chart points for this card.
  final List<DashboardChartPoint> chartPoints;
}

@freezed
class DashboardState with _$DashboardState {
  const DashboardState({required this.areas});

  final List<DashboardAreaData> areas;
}

// generate
abstract class DashboardService {
  DashboardCardData? findCard(int areaId, DashboardMetric metric);
}

@riverpod
DashboardService dashboardService(Ref ref) {
  throw UnimplementedError('dashboardServiceProvider must be overridden');
}

/// State
@riverpod
DashboardState dashboardState(Ref ref) => throw UnimplementedError('dashboardStateProvider must be overridden');
