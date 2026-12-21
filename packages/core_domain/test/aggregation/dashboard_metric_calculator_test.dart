// InsightMetricCalculator tests

import 'package:core_domain/model/area_activity.dart';
import 'package:core_domain/model/observation.dart';
import 'package:core_domain/model/observation_series.dart';
import 'package:core_domain/services/dashboard_metric_calculator.dart';
import 'package:core_domain/services/dashboard_service.dart';
import 'package:core_domain/state/models/detection_params.dart';
import 'package:flutter_test/flutter_test.dart';

Observation _observation(int hour, int minute, {required AreaActivity activity, int coveredSeconds = 300}) =>
    Observation(
      target: Target.people,
      year: 2026,
      month: 10,
      day: 29,
      hour: hour,
      minute: minute,
      coveredSeconds: coveredSeconds,
      areas: [activity],
      frameCount: 1,
    );

AreaActivity _activity(
  int areaId, {
  double passBy = 0,
  double stagnant = 0,
  double entry = 0,
  double exit = 0,
  double appear = 0,
  double disappear = 0,
  int occupancySum = 0,
  int occupancySampleCount = 0,
  int occupancyMax = 0,
  int dwellSumSeconds = 0,
  int dwellSampleCount = 0,
  int dwellMaxSeconds = 0,
}) => AreaActivity(
  areaId: areaId,
  areaName: 'Area $areaId',
  passBy: passBy,
  stagnant: stagnant,
  entry: entry,
  exit: exit,
  appear: appear,
  disappear: disappear,
  occupancySum: occupancySum,
  occupancySampleCount: occupancySampleCount,
  occupancyMax: occupancyMax,
  dwellSumSeconds: dwellSumSeconds,
  dwellSampleCount: dwellSampleCount,
  dwellMaxSeconds: dwellMaxSeconds,
);

void main() {
  group('getCoveredSeconds', () {
    final series = ObservationSeries.fromObservations([
      _observation(10, 0, activity: _activity(7), coveredSeconds: 100),
      _observation(10, 5, activity: _activity(8), coveredSeconds: 300),
      _observation(10, 10, activity: _activity(7, passBy: 2), coveredSeconds: 50),
    ]);

    test('sums observation-level coverage regardless of area data', () {
      expect(getCoveredSeconds(series.items), 450);
    });

    test('coverage is observation-level and independent of metric', () {
      expect(getCoveredSeconds(series.items), 450);
    });

    test('includes coverage when observations have no entry for a particular area', () {
      final withoutAreaData = ObservationSeries.fromObservations([
        _observation(10, 0, activity: _activity(8), coveredSeconds: 100),
      ]);

      expect(getCoveredSeconds(withoutAreaData.items), 100);
      expect(getCoveredSeconds(ObservationSeries.empty.items), 0);
    });
  });

  group('aggregateObservationMetric', () {
    final observations = [
      _observation(
        10,
        0,
        coveredSeconds: 600,
        activity: _activity(
          7,
          passBy: 10,
          stagnant: 2,
          entry: 3,
          exit: 4,
          appear: 5,
          disappear: 6,
          occupancySum: 8,
          occupancySampleCount: 2,
          occupancyMax: 5,
          dwellSumSeconds: 120,
          dwellSampleCount: 2,
          dwellMaxSeconds: 90,
        ),
      ),
      _observation(
        10,
        5,
        coveredSeconds: 300,
        activity: _activity(
          7,
          passBy: 20,
          stagnant: 4,
          entry: 6,
          exit: 8,
          appear: 10,
          disappear: 12,
          occupancySum: 21,
          occupancySampleCount: 3,
          occupancyMax: 8,
          dwellSumSeconds: 180,
          dwellSampleCount: 1,
          dwellMaxSeconds: 240,
        ),
      ),
      _observation(
        10,
        10,
        coveredSeconds: 300,
        activity: _activity(
          8,
          passBy: 900,
          stagnant: 900,
          entry: 900,
          exit: 900,
          appear: 900,
          disappear: 900,
          occupancySum: 900,
          occupancySampleCount: 1,
          occupancyMax: 900,
          dwellSumSeconds: 900,
          dwellSampleCount: 1,
          dwellMaxSeconds: 900,
        ),
      ),
    ];

    test('normalizes each event metric using total observation coverage', () {
      final expectedRates = {
        DashboardMetric.passBy: 90,
        DashboardMetric.stagnant: 18,
        DashboardMetric.entry: 27,
        DashboardMetric.exit: 36,
        DashboardMetric.appear: 45,
        DashboardMetric.disappear: 54,
      };

      for (final entry in expectedRates.entries) {
        expect(
          aggregateObservationMetric(observations: observations, areaId: 7, metric: entry.key),
          entry.value,
          reason: '${entry.key} should be normalized by all 1,200 covered seconds',
        );
      }
    });

    test('calculates weighted means and maxima for occupancy and dwell metrics', () {
      expect(
        aggregateObservationMetric(observations: observations, areaId: 7, metric: DashboardMetric.occupancyMean),
        5.8,
      );
      expect(
        aggregateObservationMetric(observations: observations, areaId: 7, metric: DashboardMetric.occupancyMax),
        8,
      );
      expect(
        aggregateObservationMetric(observations: observations, areaId: 7, metric: DashboardMetric.dwellTimeMean),
        100,
      );
      expect(
        aggregateObservationMetric(observations: observations, areaId: 7, metric: DashboardMetric.dwellTimeMax),
        240,
      );
    });

    test('returns null when there is no coverage or no activity for the area', () {
      expect(
        aggregateObservationMetric(
          observations: [_observation(10, 0, activity: _activity(7), coveredSeconds: 0)],
          areaId: 7,
          metric: DashboardMetric.passBy,
        ),
        isNull,
      );
      expect(
        aggregateObservationMetric(observations: observations, areaId: 99, metric: DashboardMetric.passBy),
        isNull,
      );
      expect(
        aggregateObservationMetric(observations: ObservationSeries.empty, areaId: 7, metric: DashboardMetric.passBy),
        isNull,
      );
    });

    test('returns null for means without samples and zero for unsampled maxima', () {
      final noSamples = [_observation(10, 0, activity: _activity(7), coveredSeconds: 300)];

      expect(
        aggregateObservationMetric(observations: noSamples, areaId: 7, metric: DashboardMetric.occupancyMean),
        isNull,
      );
      expect(
        aggregateObservationMetric(observations: noSamples, areaId: 7, metric: DashboardMetric.dwellTimeMean),
        isNull,
      );
      expect(aggregateObservationMetric(observations: noSamples, areaId: 7, metric: DashboardMetric.occupancyMax), 0);
      expect(aggregateObservationMetric(observations: noSamples, areaId: 7, metric: DashboardMetric.dwellTimeMax), 0);
    });
  });

  group('aggregateObservationMetricInRange', () {
    test('includes the start, excludes the end, and ignores out-of-range coverage', () {
      final series = ObservationSeries.fromObservations([
        _observation(9, 55, activity: _activity(7, passBy: 1000), coveredSeconds: 1800),
        _observation(10, 0, activity: _activity(7, passBy: 2), coveredSeconds: 300),
        _observation(10, 30, activity: _activity(8, passBy: 900), coveredSeconds: 300),
        _observation(10, 55, activity: _activity(7, passBy: 3), coveredSeconds: 300),
        _observation(11, 0, activity: _activity(7, passBy: 1000), coveredSeconds: 1800),
      ]);

      final value = aggregateObservationMetricInRange(
        series: series,
        startMinute: 600,
        endMinute: 660,
        areaId: 7,
        metric: DashboardMetric.passBy,
        expectedSeconds: 3600,
      );

      // The target area contributes 5 events over 900 seconds of in-range
      // observation coverage; out-of-range rows and other-area events do not
      // contribute to the result.
      expect(value, 20);
    });

    test('aggregates non-event metrics using only in-range observations', () {
      final series = ObservationSeries.fromObservations([
        _observation(9, 55, activity: _activity(7, occupancySum: 1000, occupancySampleCount: 1), coveredSeconds: 300),
        _observation(10, 0, activity: _activity(7, occupancySum: 6, occupancySampleCount: 2), coveredSeconds: 300),
        _observation(10, 30, activity: _activity(7, occupancySum: 15, occupancySampleCount: 3), coveredSeconds: 300),
        _observation(11, 0, activity: _activity(7, occupancySum: 1000, occupancySampleCount: 1), coveredSeconds: 300),
      ]);

      expect(
        aggregateObservationMetricInRange(
          series: series,
          startMinute: 600,
          endMinute: 660,
          areaId: 7,
          metric: DashboardMetric.occupancyMean,
          expectedSeconds: 3600,
        ),
        4.2,
      );
    });

    test('returns null when the range has no matching observations', () {
      final series = ObservationSeries.fromObservations([
        _observation(9, 55, activity: _activity(7, passBy: 5)),
        _observation(10, 30, activity: _activity(8, passBy: 5)),
        _observation(11, 0, activity: _activity(7, passBy: 5)),
      ]);

      expect(
        aggregateObservationMetricInRange(
          series: series,
          startMinute: 600,
          endMinute: 660,
          areaId: 7,
          metric: DashboardMetric.passBy,
          expectedSeconds: 3600,
        ),
        isNull,
      );
      expect(
        aggregateObservationMetricInRange(
          series: ObservationSeries.empty,
          startMinute: 600,
          endMinute: 660,
          areaId: 7,
          metric: DashboardMetric.passBy,
          expectedSeconds: 3600,
        ),
        isNull,
      );
    });
  });
}
