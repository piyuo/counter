import 'package:core_domain/core_domain.dart';
import 'package:counter_app/control_panel/utils/dashboard_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'detail totals preserve seconds, sampled zero and unavailable values',
    () {
      final observation = Observation(
        target: Target.people,
        year: 2026,
        month: 1,
        day: 1,
        hour: 10,
        minute: 0,
        coveredSeconds: 300,
        frameCount: 1,
        areas: const [
          AreaActivity(
            areaId: 0,
            areaName: 'Global',
            dwellSampleCount: 2,
            dwellSumSeconds: 150,
            dwellMaxSeconds: 120,
            occupancySampleCount: 1,
          ),
          AreaActivity(areaId: 1, areaName: 'Entrance'),
        ],
      );

      expect(
        getDashboardMetricBreakdown(
          [observation],
          0,
          DashboardMetric.dwellTimeMean,
        ).amount,
        75,
      );
      expect(
        getDashboardMetricBreakdown(
          [observation],
          0,
          DashboardMetric.dwellTimeMax,
        ).amount,
        120,
      );
      expect(
        getDashboardMetricBreakdown(
          [observation],
          0,
          DashboardMetric.occupancyMax,
        ).amount,
        0,
      );
      expect(
        getDashboardMetricBreakdown(
          [observation],
          0,
          DashboardMetric.passBy,
        ).amount,
        0,
      );
      expect(
        getDashboardMetricBreakdown(
          [observation],
          1,
          DashboardMetric.dwellTimeMax,
        ).amount,
        isNull,
      );
      expect(
        getDashboardMetricBreakdown(
          [observation],
          2,
          DashboardMetric.passBy,
        ).amount,
        isNull,
      );
      expect(
        getDashboardMetricBreakdown(
          [observation.copyWith(coveredSeconds: 0)],
          0,
          DashboardMetric.passBy,
        ).amount,
        isNull,
      );
    },
  );

  test(
    'getDashboardCoveredSeconds sums observation coverage regardless of area data',
    () {
      final observations = [
        Observation(
          target: Target.people,
          year: 2026,
          month: 1,
          day: 1,
          hour: 10,
          minute: 0,
          coveredSeconds: 100,
          areas: const [],
          frameCount: 0,
        ),
        Observation(
          target: Target.people,
          year: 2026,
          month: 1,
          day: 1,
          hour: 10,
          minute: 5,
          coveredSeconds: 200,
          areas: const [],
          frameCount: 0,
        ),
      ];

      expect(getDashboardCoveredSeconds(observations), 300);
    },
  );

  test(
    'groupDashboardObservationsByBusinessPeriod keeps empty periods and uses half-open ranges',
    () {
      const breakfast = BusinessPeriod(
        id: 1,
        name: 'Breakfast',
        startMinute: 7 * 60,
        endMinute: 9 * 60,
      );
      const lunch = BusinessPeriod(
        id: 2,
        name: 'Lunch',
        startMinute: 11 * 60,
        endMinute: 12 * 60,
      );
      final observations = [
        for (final minute in [
          6 * 60 + 55,
          7 * 60,
          8 * 60 + 55,
          9 * 60,
          11 * 60,
          12 * 60,
        ])
          Observation(
            target: Target.people,
            year: 2026,
            month: 1,
            day: 1,
            hour: minute ~/ 60,
            minute: minute % 60,
            areas: const [],
            frameCount: 0,
          ),
      ];

      final groups = groupDashboardObservationsByBusinessPeriod(
        observations,
        const [breakfast, lunch],
      );

      expect(groups.map((group) => group.period.id), [1, 2]);
      expect(
        groups.map(
          (group) => group.observations
              .map((observation) => observation.slotKey)
              .toList(),
        ),
        [
          [7 * 60, 8 * 60 + 55],
          [11 * 60],
        ],
      );
    },
  );

  test(
    'groupDashboardObservationsByBusinessPeriod returns all periods with no observations',
    () {
      const periods = [
        BusinessPeriod(
          id: 1,
          name: 'Breakfast',
          startMinute: 7 * 60,
          endMinute: 9 * 60,
        ),
        BusinessPeriod(
          id: 2,
          name: 'Lunch',
          startMinute: 11 * 60,
          endMinute: 12 * 60,
        ),
      ];

      final groups = groupDashboardObservationsByBusinessPeriod(
        const [],
        periods,
      );

      expect(groups.map((group) => group.period.id), [1, 2]);
      expect(groups.every((group) => group.observations.isEmpty), isTrue);
    },
  );
}
