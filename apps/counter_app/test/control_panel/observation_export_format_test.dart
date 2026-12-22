import 'dart:convert';

import 'package:core_domain/core_domain.dart';
import 'package:counter_app/control_panel/observation_export_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const observation = Observation(
    target: Target.vehicle,
    year: 2026,
    month: 12,
    day: 18,
    hour: 9,
    minute: 5,
    coveredSeconds: 240,
    frameCount: 120,
    areas: [
      AreaActivity(areaId: 0, areaName: 'Global', passBy: 9, dwellHistogram: [1, 2, 3, 4, 5, 6, 7, 8]),
      AreaActivity(areaId: 1, areaName: 'Parking', entry: 3),
    ],
  );

  test('JSON includes the schema version and round trips the original observations', () {
    final decoded = jsonDecode(utf8.decode(ObservationExportFormat.json.encode([observation]))) as Map<String, dynamic>;
    expect(decoded['schemaVersion'], 1);
    final observations = decoded['observations'] as List<dynamic>;
    expect(Observation.fromJson(observations.single as Map<String, dynamic>), observation);
  });

  test('CSV groups area columns by ID across observations and leaves missing area values blank', () {
    const lateArea = AreaActivity(areaId: 3, areaName: 'Back door', exit: 5);
    final renamed = observation.areas[1].copyWith(areaName: 'Garage', entry: 6);
    final csv = utf8.decode(
      ObservationExportFormat.csv.encode([
        observation.copyWith(areas: observation.areas.reversed.toList()),
        observation.copyWith(day: 19, areas: [lateArea, observation.areas.first]),
        observation.copyWith(day: 20, areas: [renamed]),
      ]),
    );
    final [header, first, second, third, end] = csv.split('\r\n');
    final columns = header.split(',');
    final rows = [first.split(','), second.split(','), third.split(',')];
    expect(rows.map((row) => row.length), everyElement(columns.length));
    expect(end, isEmpty);
    expect(
      header,
      startsWith(
        'schemaVersion,year,month,day,hour,minute,target,granularity,confidenceSum,confidenceSampleCount,'
        'coveredSeconds,frameCount,isWeekend,areaId,areaName,',
      ),
    );
    expect(columns.where((column) => column.startsWith('areaId')), ['areaId', 'areaId1', 'areaId3']);
    expect(columns, isNot(contains('areas')));
    expect(columns.where((column) => column.startsWith('dwellHistogram')), hasLength(3 * kDwellBucketCount));

    final records = rows.map((row) => Map.fromIterables(columns, row)).toList();
    expect(records.map((record) => record['schemaVersion']), everyElement('1'));
    for (final area in observation.areas) {
      final suffix = area.areaId == 0 ? '' : area.areaId.toString();
      final metrics = area.toJson()..remove('dwellHistogram');
      for (final metric in metrics.entries) {
        expect(records[0]['${metric.key}$suffix'], metric.value.toString());
      }
    }
    expect(records[0]['dwellHistogramUnder5Seconds'], '1');
    expect(records[0]['dwellHistogram5To14Seconds'], '2');
    expect(records[0]['dwellHistogram3600SecondsAndOver'], '8');
    expect(records[0]['dwellHistogramUnder5Seconds1'], '0');
    expect(records[0]['areaId3'], '');
    expect(records[1]['areaId1'], '');
    expect(records[1]['entry1'], '');
    expect(records[1]['dwellHistogramUnder5Seconds1'], '');
    expect(records[1]['areaName3'], 'Back door');
    expect(records[1]['exit3'], '5');
    expect(records[2]['areaName'], '');
    expect(records[2]['areaName1'], 'Garage');
    expect(records[2]['entry1'], '6');
  });

  test('CSV keeps global columns when observations have no areas', () {
    final csv = utf8.decode(ObservationExportFormat.csv.encode([observation.copyWith(areas: [])]));
    final [header, row, _] = csv.split('\r\n');
    final columns = header.split(',');
    final cells = row.split(',');
    expect(columns.where((column) => column.startsWith('areaId')), ['areaId']);
    expect(cells, hasLength(columns.length));
    expect(cells.skip(columns.indexOf('areaId')), everyElement(isEmpty));
  });

  test('CSV escapes area names and treats formula-like names as spreadsheet text', () {
    final withSpecialNames = observation.copyWith(
      areas: [
        observation.areas.first.copyWith(areaName: 'Lobby, "East"\r\nEntrance'),
        observation.areas[1].copyWith(areaName: '=Example'),
      ],
    );
    final csv = utf8.decode(ObservationExportFormat.csv.encode([withSpecialNames]));
    expect(csv, contains(',0,"Lobby, ""East""\r\nEntrance",9,'));
    expect(csv, contains(",1,'=Example,"));
  });
}
