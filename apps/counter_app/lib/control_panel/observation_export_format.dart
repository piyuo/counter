import 'dart:convert';
import 'dart:typed_data';

import 'package:core_domain/core_domain.dart';

// Version of the files created by Export observations. See docs/observation-export-format.md.
const _schemaVersion = 1;

enum ObservationExportFormat {
  json('application/json'),
  csv('text/csv');

  const ObservationExportFormat(this.mimeType);

  final String mimeType;

  Uint8List encode(Iterable<Observation> observations) => utf8.encode(switch (this) {
    json => const JsonEncoder.withIndent(
      '  ',
    ).convert({'schemaVersion': _schemaVersion, 'observations': observations.toList()}),
    csv => _encodeCsv(observations),
  });
}

String _encodeCsv(Iterable<Observation> observations) {
  const observationColumns = [
    'year',
    'month',
    'day',
    'hour',
    'minute',
    'target',
    'granularity',
    'confidenceSum',
    'confidenceSampleCount',
    'coveredSeconds',
    'frameCount',
    'isWeekend',
  ];
  final edges = kDwellBucketEdgesSeconds;
  final histogramColumns = [
    'dwellHistogramUnder${edges.first}Seconds',
    for (var i = 1; i < edges.length; i++) 'dwellHistogram${edges[i - 1]}To${edges[i] - 1}Seconds',
    'dwellHistogram${edges.last}SecondsAndOver',
  ];
  final areaIds = {
    kGlobalAreaId,
    for (final observation in observations)
      for (final area in observation.areas) area.areaId,
  }.toList()..sort();
  final areaColumns = [..._areaMetricColumns, ...histogramColumns];
  final csv = StringBuffer();
  _writeCsvRow(csv, [
    'schemaVersion',
    ...observationColumns,
    for (final id in areaIds)
      for (final column in areaColumns) id == kGlobalAreaId ? column : '$column$id',
  ]);
  for (final observation in observations) {
    final record = observation.toJson();
    final areasById = {for (final area in observation.areas) area.areaId: area};
    _writeCsvRow(csv, [
      _schemaVersion,
      for (final column in observationColumns) record[column],
      for (final id in areaIds) ..._areaCells(areasById[id]),
    ]);
  }
  return csv.toString();
}

const _areaMetricColumns = [
  'areaId',
  'areaName',
  'passBy',
  'stagnant',
  'entry',
  'exit',
  'appear',
  'disappear',
  'occupancySampleCount',
  'occupancySum',
  'occupancySumSquares',
  'occupancyMax',
  'occupancyLast',
  'dwellSampleCount',
  'dwellSumSeconds',
  'dwellMaxSeconds',
  'presenceSampleCount',
  'presenceSumSeconds',
];

Iterable<Object?> _areaCells(AreaActivity? area) sync* {
  final metrics = area?.toJson();
  for (final column in _areaMetricColumns) {
    yield metrics?[column];
  }
  final histogram = area?.dwellHistogram ?? const <int>[];
  for (var i = 0; i < kDwellBucketCount; i++) {
    yield i < histogram.length ? histogram[i] : null;
  }
}

final _csvSpecialCharacters = RegExp(r'[,"\r\n]');
final _spreadsheetFormulaPrefix = RegExp(r'^\s*[=+\-@]|^[\t\r\n]');

void _writeCsvRow(StringBuffer csv, Iterable<Object?> cells) {
  csv
    ..writeAll(cells.map(_csvCell), ',')
    ..write('\r\n');
}

String _csvCell(Object? value) {
  var text = value?.toString() ?? '';
  // Keep user-entered names as plain text when the file is opened in Excel.
  if (value is String && _spreadsheetFormulaPrefix.hasMatch(text)) {
    text = "'$text";
  }
  return text.contains(_csvSpecialCharacters) ? '"${text.replaceAll('"', '""')}"' : text;
}
