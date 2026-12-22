import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'analytics_notifier.g.dart';

typedef _MonthSummaryResult = ({core_domain.MonthSummary? summary, bool sourceDataReadable});

@Riverpod(keepAlive: true)
class AnalyticsNotifier extends _$AnalyticsNotifier implements core_domain.AnalyticsService {
  AnalyticsNotifier({AppDatabaseFun? databaseFactory, DateTime Function()? nowProvider})
    : _databaseFactory = databaseFactory ?? AppDatabase.dbFactory,
      _nowProvider = nowProvider ?? DateTime.now;

  final AppDatabaseFun _databaseFactory;
  final DateTime Function() _nowProvider;
  final core_domain.SummaryBuilder _summaryBuilder = const core_domain.SummaryBuilder();
  String? _todaySummaryKey;
  core_domain.DaySummary? _todaySummary;
  int _todaySummaryGeneration = 0;

  @override
  core_domain.AnalyticsState build() {
    return const core_domain.AnalyticsState();
  }

  @override
  Future<void> add(core_domain.Observation observation) async {
    if (observation.granularity != core_domain.ObservationGranularity.minutes5) {
      throw ArgumentError.value(observation.granularity, 'observation', 'must be a minutes5 observation');
    }
    final db = _databaseFactory();
    if (db == null) throw StateError('AppDatabase is not available');

    final businessDate = observation.businessDate;
    final persisted = await db.transaction(() async {
      final existing =
          await (db.select(db.dayFile)
                ..where((row) => row.businessDate.equals(businessDate))
                ..where((row) => row.target.equals(observation.target.name)))
              .getSingleOrNull();
      final saved = existing == null ? null : _tryDecodeDay(existing.data, businessDate, observation.target);
      if (existing != null && saved == null) {
        throw FormatException(
          'Cannot add an observation because DayFile $businessDate/${observation.target.name} is unreadable',
        );
      }

      if (saved?.fiveMinuteObservations.any((item) => item.timeKey == observation.timeKey) ?? false) {
        return false;
      }

      final updated = saved == null
          ? _summaryBuilder.createDaySummary(observation)
          : _summaryBuilder.addObservationToDay(saved, observation);
      if (identical(updated, saved)) return false;

      final nowMs = _nowProvider().toUtc().millisecondsSinceEpoch;
      final data = Uint8List.fromList(
        GZipCodec(level: ZLibOption.maxLevel).encode(utf8.encode(jsonEncode(updated.toJson()))),
      );

      if (existing == null) {
        await db
            .into(db.dayFile)
            .insert(
              DayFileCompanion.insert(
                businessDate: businessDate,
                year: observation.year,
                month: observation.month,
                day: observation.day,
                target: observation.target.name,
                data: data,
                schemaVersion: core_domain.kObservationStorageSchemaVersion,
                createdAtMs: nowMs,
                updatedAtMs: nowMs,
              ),
            );
      } else {
        await (db.update(db.dayFile)
              ..where((row) => row.businessDate.equals(businessDate))
              ..where((row) => row.target.equals(observation.target.name)))
            .write(
              DayFileCompanion(
                data: Value(data),
                schemaVersion: const Value(core_domain.kObservationStorageSchemaVersion),
                updatedAtMs: Value(nowMs),
              ),
            );
      }
      return true;
    });
    if (!persisted) return;

    _invalidateTodaySummary();
    state = state.copyWith(lastUpdatedUtc: _nowProvider().toUtc());
  }

  core_domain.DaySummary? _tryDecodeDay(Uint8List data, String businessDate, core_domain.Target target) {
    try {
      final decoded = jsonDecode(utf8.decode(GZipCodec().decode(data)));
      if (decoded is! Map<String, dynamic>) {
        throw FormatException('DaySummary data must be a JSON object');
      }
      final summary = core_domain.DaySummary.fromJson(decoded);
      if (summary.businessDate != businessDate) {
        throw FormatException('DaySummary data date ${summary.businessDate} does not match its key');
      }
      if (summary.target != target) {
        throw FormatException('DaySummary target ${summary.target.name} does not match its key');
      }
      _summaryBuilder.validateDaySummary(summary);
      return summary;
    } catch (error) {
      appkit.logDebug('[AnalyticsNotifier] Invalid DaySummary for $businessDate: $error');
      return null;
    }
  }

  @override
  Future<List<core_domain.Observation>> getObservationsForDateRange({
    required DateTime from,
    required DateTime to,
  }) async {
    _validateYear(from.year);
    _validateYear(to.year);
    final firstDate = _formatBusinessDate(from.year, from.month, from.day);
    final lastDate = _formatBusinessDate(to.year, to.month, to.day);
    final now = _nowProvider();
    final today = _formatBusinessDate(now.year, now.month, now.day);
    if (firstDate.compareTo(lastDate) > 0 || lastDate.compareTo(today) > 0) {
      throw ArgumentError('The observation date range must be in order and end on or before today');
    }

    final db = _databaseFactory();
    if (db == null) throw StateError('AppDatabase is not available');
    final query = db.select(db.dayFile)..where((row) => row.businessDate.isBetweenValues(firstDate, lastDate));
    final rows = await query.get();
    final observations = <core_domain.Observation>[];
    for (final row in rows) {
      final target = core_domain.Target.values.byName(row.target);
      final summary = _tryDecodeDay(row.data, row.businessDate, target);
      if (summary == null) {
        throw FormatException('Cannot export unreadable DayFile ${row.businessDate}/${row.target}');
      }
      observations.addAll(summary.fiveMinuteObservations);
    }
    observations.sort((a, b) {
      final dateOrder = a.dateKey.compareTo(b.dateKey);
      if (dateOrder != 0) return dateOrder;
      final timeOrder = a.timeKey.compareTo(b.timeKey);
      if (timeOrder != 0) return timeOrder;
      return a.target.index.compareTo(b.target.index);
    });
    return observations;
  }

  /// Retrieves a day summary for the specified business date components.
  ///
  /// Returns the day summary if it exists, or `null` if no summary is available
  /// for the given business date.
  @override
  Future<core_domain.DaySummary?> getDaySummary(int year, int month, int day, core_domain.Target target) async {
    _validateYear(year);
    if (month < 1 || month > 12) {
      throw ArgumentError.value(month, 'month', 'must be between 1 and 12');
    }
    final date = DateTime.utc(year, month, day);
    if (day < 1 || date.year != year || date.month != month || date.day != day) {
      throw ArgumentError.value(day, 'day', 'must be valid for the specified month and year');
    }
    final businessDate = _formatBusinessDate(year, month, day);
    final summaryKey = '$businessDate/${target.name}';
    final now = _nowProvider();
    final isToday = businessDate == _formatBusinessDate(now.year, now.month, now.day);
    if (isToday && _todaySummary != null && _todaySummaryKey == summaryKey) {
      return _todaySummary;
    }
    final cacheGeneration = _todaySummaryGeneration;
    final db = _databaseFactory();
    if (db == null) return null;

    final row =
        await (db.select(db.dayFile)
              ..where((dayFile) => dayFile.year.equals(year))
              ..where((dayFile) => dayFile.month.equals(month))
              ..where((dayFile) => dayFile.day.equals(day))
              ..where((dayFile) => dayFile.target.equals(target.name)))
            .getSingleOrNull();
    if (row == null) return null;
    final summary = _tryDecodeDay(row.data, businessDate, target);
    if (summary != null && isToday && cacheGeneration == _todaySummaryGeneration) {
      _cacheTodaySummary(summaryKey, summary);
    }
    return summary;
  }

  void _cacheTodaySummary(String cacheKey, core_domain.DaySummary summary) {
    _todaySummaryKey = cacheKey;
    _todaySummary = summary;
  }

  void _invalidateTodaySummary() {
    _todaySummaryGeneration++;
    _todaySummaryKey = null;
    _todaySummary = null;
  }

  @override
  Future<core_domain.MonthSummary?> getMonthSummary(int year, int month, core_domain.Target target) async {
    return (await _getMonthSummaryResult(year, month, target)).summary;
  }

  Future<_MonthSummaryResult> _getMonthSummaryResult(int year, int month, core_domain.Target target) async {
    _validateYear(year);
    if (month < 1 || month > 12) {
      throw ArgumentError.value(month, 'month', 'must be between 1 and 12');
    }
    final businessMonth = _formatBusinessMonth(year, month);

    final db = _databaseFactory();
    if (db == null) return (summary: null, sourceDataReadable: true);
    final now = _nowProvider();
    final isCurrentMonth = year == now.year && month == now.month;
    var unreadableSavedSummary = false;

    if (!isCurrentMonth) {
      final saved =
          await (db.select(db.monthFile)
                ..where((row) => row.year.equals(year))
                ..where((row) => row.month.equals(month))
                ..where((row) => row.target.equals(target.name)))
              .getSingleOrNull();
      if (saved != null) {
        try {
          final json = utf8.decode(GZipCodec().decode(saved.data));
          final decoded = jsonDecode(json);
          if (decoded is! Map<String, dynamic>) {
            throw FormatException('MonthFile data must be a JS ON object');
          }
          final summary = core_domain.MonthSummary.fromJson(decoded);
          if (summary.businessDate != businessMonth) {
            throw FormatException('MonthFile data date ${summary.businessDate} does not match its key');
          }
          if (summary.target != target) {
            throw FormatException('MonthFile target ${summary.target.name} does not match its key');
          }
          _summaryBuilder.validateMonthSummary(summary);
          return (summary: summary, sourceDataReadable: true);
        } catch (error) {
          unreadableSavedSummary = true;
          appkit.logDebug('[AnalyticsNotifier] Unable to read MonthFile for $businessMonth: $error');
        }
      }
    }

    final dayRows =
        await (db.select(db.dayFile)
              ..where((row) => row.year.equals(year))
              ..where((row) => row.month.equals(month))
              ..where((row) => row.target.equals(target.name))
              ..orderBy([(row) => OrderingTerm.asc(row.day)]))
            .get();
    final days = <core_domain.DaySummary>[];
    var sourceDataReadable = true;
    for (final row in dayRows) {
      final summary = _tryDecodeDay(row.data, row.businessDate, target);
      if (summary == null) {
        sourceDataReadable = false;
      } else {
        days.add(summary);
      }
    }
    if (days.isEmpty) {
      return (summary: null, sourceDataReadable: sourceDataReadable && !unreadableSavedSummary);
    }

    final summary = _summaryBuilder.createMonthSummary(days);
    if (!isCurrentMonth && sourceDataReadable) {
      final nowMs = now.toUtc().millisecondsSinceEpoch;
      final encodedJson = jsonEncode(summary.toJson());
      final encodedData = Uint8List.fromList(GZipCodec(level: ZLibOption.maxLevel).encode(utf8.encode(encodedJson)));
      final existing =
          await (db.select(db.monthFile)
                ..where((row) => row.year.equals(year))
                ..where((row) => row.month.equals(month))
                ..where((row) => row.target.equals(target.name)))
              .getSingleOrNull();
      if (existing == null) {
        await db
            .into(db.monthFile)
            .insert(
              MonthFileCompanion.insert(
                businessDate: businessMonth,
                year: year,
                month: month,
                target: target.name,
                data: encodedData,
                schemaVersion: core_domain.kObservationStorageSchemaVersion,
                createdAtMs: nowMs,
                updatedAtMs: nowMs,
              ),
            );
      } else {
        /// Update existing month file with new data, the exists one may have format issues
        await (db.update(db.monthFile)
              ..where((row) => row.year.equals(year))
              ..where((row) => row.month.equals(month))
              ..where((row) => row.target.equals(target.name)))
            .write(
              MonthFileCompanion(
                data: Value(encodedData),
                schemaVersion: Value(core_domain.kObservationStorageSchemaVersion),
                updatedAtMs: Value(nowMs),
              ),
            );
      }
    }
    return (summary: summary, sourceDataReadable: sourceDataReadable);
  }

  @override
  Future<core_domain.YearSummary?> getYearSummary(int year, core_domain.Target target) async {
    _validateYear(year);
    final businessYear = _formatBusinessYear(year);
    final db = _databaseFactory();
    if (db == null) return null;
    final now = _nowProvider();
    final isCurrentYear = year == now.year;

    if (!isCurrentYear) {
      final saved =
          await (db.select(db.yearFile)
                ..where((row) => row.year.equals(year))
                ..where((row) => row.target.equals(target.name)))
              .getSingleOrNull();
      if (saved != null) {
        try {
          final json = utf8.decode(GZipCodec().decode(saved.data));
          final decoded = jsonDecode(json);
          if (decoded is! Map<String, dynamic>) {
            throw FormatException('YearFile data must be a JSON object');
          }
          final summary = core_domain.YearSummary.fromJson(decoded);
          if (summary.businessDate != businessYear) {
            throw FormatException('YearFile data date ${summary.businessDate} does not match its key');
          }
          if (summary.target != target) {
            throw FormatException('YearFile target ${summary.target.name} does not match its key');
          }
          _summaryBuilder.validateYearSummary(summary);
          return summary;
        } catch (error) {
          appkit.logDebug('[AnalyticsNotifier] Unable to read YearFile for $businessYear: $error');
        }
      }
    }

    final months = <core_domain.MonthSummary>[];
    var sourceDataReadable = true;
    for (var month = 1; month <= 12; month++) {
      final result = await _getMonthSummaryResult(year, month, target);
      sourceDataReadable = sourceDataReadable && result.sourceDataReadable;
      final monthSummary = result.summary;
      if (monthSummary != null) months.add(monthSummary);
    }
    if (months.isEmpty) return null;

    final summary = _summaryBuilder.createYearSummary(months);
    if (!isCurrentYear && sourceDataReadable) {
      final nowMs = now.toUtc().millisecondsSinceEpoch;
      final encodedJson = jsonEncode(summary.toJson());
      final encodedData = Uint8List.fromList(GZipCodec(level: ZLibOption.maxLevel).encode(utf8.encode(encodedJson)));
      final existing =
          await (db.select(db.yearFile)
                ..where((row) => row.year.equals(year))
                ..where((row) => row.target.equals(target.name)))
              .getSingleOrNull();
      if (existing == null) {
        await db
            .into(db.yearFile)
            .insert(
              YearFileCompanion.insert(
                businessDate: businessYear,
                year: year,
                target: target.name,
                data: encodedData,
                schemaVersion: core_domain.kObservationStorageSchemaVersion,
                createdAtMs: nowMs,
                updatedAtMs: nowMs,
              ),
            );
      } else {
        await (db.update(db.yearFile)
              ..where((row) => row.year.equals(year))
              ..where((row) => row.target.equals(target.name)))
            .write(
              YearFileCompanion(
                data: Value(encodedData),
                schemaVersion: Value(core_domain.kObservationStorageSchemaVersion),
                updatedAtMs: Value(nowMs),
              ),
            );
      }
    }
    return summary;
  }
}

void _validateYear(int year) {
  if (year < 1000 || year > 9999) {
    throw ArgumentError.value(year, 'year', 'must be a four-digit business year');
  }
}

String _formatBusinessYear(int year) => year.toString().padLeft(4, '0');

String _formatBusinessMonth(int year, int month) => '${_formatBusinessYear(year)}-${month.toString().padLeft(2, '0')}';

String _formatBusinessDate(int year, int month, int day) =>
    '${_formatBusinessMonth(year, month)}-${day.toString().padLeft(2, '0')}';
