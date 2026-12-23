import 'dart:convert';
import 'dart:io';

import 'package:core_domain/core_domain.dart' as counter;
import 'package:core_domain/services/dashboard_metric_calculator.dart';
import 'package:core_domain/services/dashboard_snapshot.dart';
import 'package:core_runtime/insight/observation_series_helpers.dart';
import 'package:core_runtime/observation/observation_scheduler.dart';
import 'package:core_runtime/telemetry/http_telemetry_transport.dart';
import 'package:counter_app/control_panel/utils/dashboard_utils.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const builder = counter.SummaryBuilder();
const people = counter.Target.people;
const vehicle = counter.Target.vehicle;
const hour = counter.ObservationGranularity.hour;
const day = counter.ObservationGranularity.day;

counter.AreaActivity area({int id = 0, double count = 0, List<int> occupancy = const [], List<int> dwell = const []}) {
  final histogram = List<int>.filled(8, 0);
  for (final seconds in dwell) {
    histogram[counter.dwellBucketIndex(seconds)]++;
  }
  return counter.AreaActivity(
    areaId: id,
    areaName: id == 0 ? 'Global' : 'Sample entrance',
    passBy: count,
    stagnant: count > 0 ? 1 : 0,
    entry: id == 0 ? 0 : count,
    exit: id == 0 || count == 0 ? 0 : 1,
    appear: count,
    disappear: dwell.length.toDouble(),
    occupancySampleCount: occupancy.length,
    occupancySum: occupancy.fold(0, (sum, x) => sum + x),
    occupancySumSquares: occupancy.fold(0, (sum, x) => sum + x * x),
    occupancyMax: occupancy.fold(0, (max, x) => x > max ? x : max),
    occupancyLast: occupancy.isEmpty ? 0 : occupancy.last,
    dwellSampleCount: dwell.length,
    dwellSumSeconds: dwell.fold(0, (sum, x) => sum + x),
    dwellMaxSeconds: dwell.fold(0, (max, x) => x > max ? x : max),
    dwellHistogram: histogram,
    presenceSampleCount: occupancy.isEmpty ? 0 : occupancy.reduce((a, b) => a > b ? a : b),
    presenceSumSeconds: occupancy.fold(0, (sum, x) => sum + x) * 10,
  );
}

counter.Observation observation(
  int slot, {
  int month = 7,
  int dayOfMonth = 13,
  counter.Target target = people,
  int seconds = 300,
  List<counter.AreaActivity> areas = const [],
}) => counter.Observation(
  target: target,
  year: 2026,
  month: month,
  day: dayOfMonth,
  hour: slot ~/ 60,
  minute: slot % 60,
  confidenceSum: areas.isEmpty || areas.first.passBy == 0 ? 0 : 1.87,
  confidenceSampleCount: areas.isEmpty || areas.first.passBy == 0 ? 0 : 2,
  coveredSeconds: seconds,
  frameCount: areas.isEmpty ? 0 : areas.first.occupancySampleCount,
  areas: areas,
);

counter.DaySummary daySummary(List<counter.Observation> observations) =>
    observations.skip(1).fold(builder.createDaySummary(observations.first), builder.addObservationToDay);

Map<String, Object?> metrics(List<counter.Observation> observations, int areaId) => {
  'coveredSeconds': getCoveredSeconds(observations),
  'dashboard': {
    for (final metric in counter.DashboardMetric.values)
      metric.name: aggregateObservationMetric(observations: observations, areaId: areaId, metric: metric),
  },
  'subtotal': {
    for (final metric in counter.DashboardMetric.values)
      metric.name: aggregateObservationSubtotal(observations: observations, areaId: areaId, metric: metric),
  },
  'detailRows': [
    for (final observation in observations)
      {
        for (final metric in counter.DashboardMetric.values)
          metric.name: getDashboardMetricValue(observation, areaId, metric),
      },
  ],
};

Object? summary(List<counter.Observation> caseObservations) {
  if (caseObservations.isEmpty) return null;
  final result = daySummary(caseObservations);
  return {'dailyTotal': result.dailyTotal, 'hourlyTotals': result.hourlyTotals};
}

Map<String, Object> envelope(List<counter.Observation> observations) => {
  'schema': counter.kSchemaVersion,
  'deviceId': '041bfec6-8923-4b09-be5f-0fd11d3df7f5',
  'observations': observations,
};

void main() {
  test('Generate server compatibility fixtures from the production Dart models and calculators', () {
    final normal = observation(
      540,
      areas: [
        area(count: 4, occupancy: [1, 3], dwell: [120]),
        area(id: 7, count: 2, occupancy: [1, 1]),
      ],
    );
    final partial = observation(
      545,
      seconds: 150,
      areas: [
        area(count: 2.25, occupancy: [1, 2, 1, 2, 2, 1], dwell: [30, 60, 90]),
      ],
    );
    final zero = observation(
      555,
      areas: [
        area(occupancy: [0, 0]),
      ],
    );
    final uncovered = observation(560, seconds: 0, areas: [area()]);
    final car = observation(
      540,
      target: vehicle,
      areas: [
        area(count: 3, occupancy: [2, 1]),
      ],
    );
    final beforeMidnight = observation(
      1435,
      areas: [
        area(count: 1, occupancy: [1]),
      ],
    );
    final nextDay = observation(
      0,
      dayOfMonth: 14,
      areas: [
        area(count: 2, occupancy: [1]),
      ],
    );
    final repeat = normal.copyWith(frameCount: 10);
    final priorDay = observation(
      540,
      dayOfMonth: 12,
      areas: [
        area(count: 2, occupancy: [1]),
      ],
    );
    final priorWeekday1 = observation(
      540,
      month: 6,
      dayOfMonth: 1,
      areas: [
        area(count: 2, occupancy: [1]),
      ],
    );
    final priorWeekday2 = observation(
      540,
      month: 6,
      dayOfMonth: 2,
      areas: [
        area(count: 4, occupancy: [2, 2], dwell: [20]),
      ],
    );
    final priorWeekend = observation(
      540,
      month: 6,
      dayOfMonth: 6,
      areas: [
        area(count: 12, occupancy: [2]),
      ],
    );
    final priorMonth = builder.createMonthSummary([
      for (final row in [priorWeekday1, priorWeekday2, priorWeekend]) daySummary([row]),
    ]);
    final may = observation(
      540,
      month: 5,
      dayOfMonth: 1,
      areas: [
        area(count: 9, occupancy: [1]),
      ],
    );
    final yearly = builder.createYearSummary([
      priorMonth,
      builder.createMonthSummary([
        daySummary([may]),
      ]),
    ]);

    final cases = <String, List<counter.Observation>>{
      'normal': [normal],
      'sparse-partial-hour': [normal, partial, zero],
      'zero-recorded-traffic': [zero],
      'zero-coverage': [uncovered],
      'unsampled-with-coverage': [
        observation(565, areas: [area()]),
      ],
      'empty': [],
      'vehicle': [car],
    };

    final dayPeople = [normal, partial, zero, beforeMidnight];
    final series = counter.ObservationSeries.fromObservations(dayPeople);
    final comparison = counter.ObservationSeries.fromObservations([priorDay]);
    final snapshot = buildInsightDashboardSnapshot(
      dashboard: counter.InsightState(
        businessDate: normal.businessDate,
        todaySeries: series,
        comparisonSeries: comparison,
      ),
      customAreas: [],
      businessPeriods: [const counter.BusinessPeriod(id: 1, name: 'Sample', startMinute: 540, endMinute: 550)],
      now: DateTime(2026, 7, 13, 10, 0),
    );
    final card = snapshot.areas.single.cards.first;
    final unfilled = sliceRange(series, 9, 0, 9, 15);
    final filled = fillHour(series, 9, target: people);
    final recentAgainst = sliceRecentHour(series, 9, 7);
    final complete = [
      for (var slot = 0; slot < 1440; slot += 5)
        observation(
          slot,
          dayOfMonth: 15,
          areas: [
            area(count: 1, occupancy: [1]),
          ],
        ),
    ];
    final completeDay = daySummary(complete);

    expect(completeDay.dailyTotal.coveredSeconds, 86400);
    expect(completeDay.hourlyTotals, hasLength(24));
    expect(daySummary([normal, repeat]).fiveMinuteObservations.single, normal);
    expect(() => counter.aggregateObservations([normal, repeat], granularity: hour), throwsArgumentError);
    expect(() => counter.aggregateObservations([beforeMidnight, nextDay], granularity: day), throwsArgumentError);
    expect(() => counter.aggregateObservations([normal, car], granularity: hour), throwsArgumentError);

    final bundle = {
      'sourceCommit': 'fc038ef9abfbef0585017683f7d322b6d6368ae6',
      'analytics': [
        for (final entry in cases.entries)
          {
            'id': entry.key,
            'observations': entry.value,
            'expectedSummary': summary(entry.value),
            'expectedMetricsByArea': {
              for (final id in [0, 7]) '$id': metrics(entry.value, id),
            },
          },
      ],
      'ranges': {
        'observations': dayPeople,
        'rangeMinutes': [540, 555],
        'expectedRangeSlots': unfilled.map((o) => o.slotKey).toList(),
        'expectedHourCoverageBySlot': {for (final o in filled) '${o.slotKey}': o.coveredSeconds},
        'recentAsOfMinute': 547,
        'expectedRecentSlots': recentAgainst.map((o) => o.slotKey).toList(),
        'expectedRecentTotal': counter.aggregateRecentHourObservations(recentAgainst.toList()),
      },
      'comparison': {
        'primary': dayPeople,
        'previousDate': [priorDay],
        'primaryCompletedHourCount': 10,
        'businessPeriodMinutes': [540, 550],
        'expectedPassBySeries': [
          for (final point in card.chartPoints) [point.minuteOfDay, point.todayValue, point.comparisonValue],
        ],
        'expectedBusinessPeriodRates': [card.periods.single.primaryValue, card.periods.single.comparisonValue],
        'expectedHour9Change':
            (card.chartPoints[9].todayValue! - card.chartPoints[9].comparisonValue!) /
            card.chartPoints[9].comparisonValue!,
        'profileInputs': [priorWeekday1, priorWeekday2, priorWeekend, may],
        'expectedJuneWeekdayProfile': priorMonth.weekdayFiveMinuteObservation.toList(),
        'expectedJuneWeekendProfile': priorMonth.weekendFiveMinuteObservation.toList(),
        'expected2026WeekdayProfile': yearly.weekdayFiveMinuteObservation.toList(),
        'expectedJuneTotal': priorMonth.monthlyTotal,
        'expected2026Total': yearly.yearlyTotal,
      },
      'ingest': {
        'requestsInOrder': [
          envelope([partial, normal]),
          envelope([repeat, zero, car, beforeMidnight]),
          envelope([nextDay]),
          envelope([partial, normal]),
        ],
        'expectedObservationsByDate': {
          normal.businessDate: [...daySummary(dayPeople).fiveMinuteObservations, car],
          nextDay.businessDate: daySummary([nextDay]).fiveMinuteObservations.toList(),
        },
        'expectedInsertedCounts': [2, 3, 1, 0],
        'rejectedMixedDate': envelope([beforeMidnight, nextDay]),
      },
    };

    final output = Directory('../../docs/server-build/fixtures');
    expect(output.existsSync(), isTrue, reason: 'Run from apps/counter_app');
    final pretty = JsonEncoder.withIndent('  ');
    File('${output.path}/normal.upload.json').writeAsStringSync('${pretty.convert(envelope([normal]))}\n');
    File('${output.path}/compatibility.json').writeAsStringSync('${pretty.convert(bundle)}\n');
    final completeJson = [
      '{',
      '  "schema": 2,',
      '  "deviceId": "${envelope(complete)['deviceId']}",',
      '  "observations": [',
      complete.map((o) => '    ${jsonEncode(o)}').join(',\n'),
      '  ]',
      '}',
    ].join('\n');
    File('${output.path}/complete-day.upload.json').writeAsStringSync('$completeJson\n');
    File('${output.path}/complete-day.expected.json').writeAsStringSync(
      '${pretty.convert({'dailyTotal': completeDay.dailyTotal, 'hourlyTotals': completeDay.hourlyTotals, 'expectedCoverageRatio': completeDay.dailyTotal.coverageRatio, 'dashboard': metrics(complete, 0)['dashboard']})}\n',
    );
  });

  test('Generate HTTP response cases with the production Dart transport', () async {
    const url = 'https://counter.example/api/upload';
    final output = Directory('../../docs/server-build/fixtures');
    final body = File('${output.path}/normal.upload.json').readAsBytesSync();
    const cases = [
      (id: 'committed', status: 200, response: '{"v":1,"ok":true,"data":null}', expected: true),
      (id: 'empty-204', status: 204, response: '', expected: true),
      (id: 'unwrapped-error', status: 200, response: '{"ok":false}', expected: true),
      (id: 'malformed-version', status: 200, response: '{"v":"bad","ok":false}', expected: true),
      (id: 'wrapped-error', status: 200, response: '{"v":1,"ok":false,"data":null}', expected: false),
      (
        id: 'invalid-request',
        status: 400,
        response: '{"v":1,"ok":false,"error":"Invalid payload","data":null}',
        expected: false,
      ),
      (id: 'rate-limited', status: 429, response: '{"v":1,"ok":false,"data":null}', expected: false),
      (id: 'storage-unavailable', status: 503, response: '{"v":1,"ok":false,"data":null}', expected: false),
    ];
    final results = <Map<String, Object?>>[];
    for (final item in cases) {
      final client = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.toString(), url);
        expect(request.bodyBytes, body);
        expect(request.headers['content-type'], 'application/json');
        expect(request.headers['authorization'], item.id == 'committed' ? 'Bearer sample-token' : null);
        return http.Response(item.response, item.status);
      });
      final response = await HttpTelemetryTransport(client: client).send(
        url: url,
        bearerToken: item.id == 'committed' ? 'sample-token' : '',
        body: body,
        contentType: 'application/json',
      );
      expect(response.ok, item.expected);
      if (item.status >= 300) {
        expect(response.errorCode, counter.TelemetryErrorCode.httpErrorStatus);
        expect(response.error, 'http_non_success');
      }
      results.add({
        'id': item.id,
        'status': item.status,
        'body': item.response,
        'clientOk': response.ok,
        'clientErrorCode': response.errorCode?.name,
        'clientError': response.error,
      });
      client.close();
    }
    File('${output.path}/protocol.json').writeAsStringSync('${JsonEncoder.withIndent('  ').convert(results)}\n');
  });

  test('Generate business-local DST cases with actual wall-clock window alignment', () {
    counter.Observation at(DateTime instant, double count) {
      final start = ObservationScheduler.createStartLocal(instant);
      return observation(
        start.hour * 60 + start.minute,
        month: start.month,
        dayOfMonth: start.day,
        areas: [
          area(count: count, occupancy: [1]),
        ],
      );
    }

    final firstPass = at(DateTime.utc(2026, 11, 1, 8, 32), 2);
    final secondPass = at(DateTime.utc(2026, 11, 1, 9, 32), 9);
    final beforeGap = at(DateTime.utc(2026, 3, 8, 9, 58), 1);
    final afterGap = at(DateTime.utc(2026, 3, 8, 10, 3), 3);
    expect(firstPass.slotKey, 90, reason: 'Run with TZ=America/Los_Angeles');
    expect(secondPass.slotKey, 90, reason: 'Run with TZ=America/Los_Angeles');
    expect(beforeGap.slotKey, 115, reason: 'Run with TZ=America/Los_Angeles');
    expect(afterGap.slotKey, 180, reason: 'Run with TZ=America/Los_Angeles');
    final fallSummary = daySummary([firstPass, secondPass]);
    final springSummary = daySummary([beforeGap, afterGap]);
    expect(fallSummary.fiveMinuteObservations.single, firstPass);
    expect(springSummary.hourlyTotals.map((row) => row.hour), [1, 3]);

    final output = {
      'fallBack': {
        'requestsInOrder': [
          envelope([firstPass]),
          envelope([secondPass]),
        ],
        'expectedRetained': fallSummary.fiveMinuteObservations.toList(),
      },
      'springForward': {
        'request': envelope([beforeGap, afterGap]),
        'expectedHourlyTotals': springSummary.hourlyTotals,
        'expectedDailyCoverageSeconds': springSummary.dailyTotal.coveredSeconds,
        'expectedNominalDaySeconds': springSummary.dailyTotal.expectedSeconds,
      },
    };
    File(
      '../../docs/server-build/fixtures/business-time.json',
    ).writeAsStringSync('${JsonEncoder.withIndent('  ').convert(output)}\n');
  });
}
