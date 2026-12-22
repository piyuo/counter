import 'package:core_domain/core_domain.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'analytics_service.g.dart';

/// Current version recorded alongside locally persisted observation summaries.
///
/// This metadata does not gate JSON deserialization; the current model decides
/// whether a stored summary is readable.
const int kObservationStorageSchemaVersion = 1;

abstract class AnalyticsService {
  /// save an observation to the analytics service
  ///
  /// The observation will be processed and aggregated into the appropriate
  /// day summary within the analytics service.
  Future<void> add(Observation observation);

  /// Reads saved five-minute observations for all targets, ordered by business
  /// date and time. Both dates are inclusive and only their calendar fields
  /// are used. Unreadable daily files cause the export to fail.
  Future<List<Observation>> getObservationsForDateRange({required DateTime from, required DateTime to});

  /// Retrieves a day summary for the specified business date components.
  ///
  /// Returns the day summary if it exists, or `null` if no summary is available
  /// for the given date.
  Future<DaySummary?> getDaySummary(int year, int month, int day, Target target);

  /// Retrieves a month summary for the specified year and month.
  ///
  /// Returns the month summary if it exists, or `null` if no summary is available
  /// for the given month.
  Future<MonthSummary?> getMonthSummary(int year, int month, Target target);

  /// Retrieves a year summary for the specified year.
  ///
  /// Returns the year summary if it exists, or `null` if no summary is available
  /// for the given year.
  Future<YearSummary?> getYearSummary(int year, Target target);
}

@riverpod
AnalyticsService analyticsService(Ref ref) {
  throw UnimplementedError('analyticsServiceProvider must be overridden');
}

/// State (read side)
@riverpod
AnalyticsState analyticsState(Ref ref) => throw UnimplementedError('analyticsStateProvider must be overridden');
