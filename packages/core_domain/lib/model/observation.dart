// Business time and DST
//
// Date and time fields use the monitored location's local wall-clock time,
// not UTC, so business hours can be compared across locations.
//
// DST and clock changes are accepted limitations. During fall-back, repeated
// slots share an identity and the first saved observation wins; the second is
// discarded. Spring-forward gaps remain empty, with no placeholder data.
//
// The analytics engine enforces first-saved-wins when writing a DayFile.

import 'package:freezed_annotation/freezed_annotation.dart';

import '../state/models/detection_params.dart';
import '../utils/round_double.dart';
import 'area_activity.dart';
import 'observation_granularity.dart';

part 'observation.freezed.dart';
part 'observation.g.dart';

/// A measurement for a business-time period, from five-minute to yearly.
///
/// Date and time components unused at a granularity are `-1`:
///
/// - minutes5: year=2026, month=06, day=24, hour=23, minute=05
/// - hour:     year=2026, month=06, day=24, hour=23, minute=-1
/// - day:      year=2026, month=06, day=24, hour=-1, minute=-1
/// - month:    year=2026, month=06, day=-1, hour=-1, minute=-1
/// - year:     year=2026, month=-1, day=-1, hour=-1, minute=-1
///
/// Ratio getters are derived from their source values and are not serialized.
@freezed
sealed class Observation with _$Observation {
  const Observation._();

  /// Creates an empty five-minute slot while preserving its time and target.
  factory Observation.missing({
    required Target target,
    required int year,
    required int month,
    required int day,
    required int hour,
    required int minute,
    List<AreaActivity> areas = const [],
  }) {
    assert(minute >= 0 && minute <= 55 && minute % 5 == 0, 'minute must be 0, 5, ..., 55 but was $minute');
    return Observation(
      target: target,
      granularity: ObservationGranularity.minutes5,
      year: year,
      month: month,
      day: day,
      hour: hour,
      minute: minute,
      coveredSeconds: 0,
      areas: areas,
      frameCount: 0,
    );
  }

  /// Whether this period has no valid detection data.
  bool get isMissing => coveredSeconds == 0;

  const factory Observation({
    /// Category of objects measured by this observation.
    ///
    /// This is captured at collection time and never inferred from current
    /// device configuration when reading historical observations.
    required Target target,

    /// Aggregation interval represented by this observation.
    @Default(ObservationGranularity.minutes5) ObservationGranularity granularity,

    required int year,
    required int month,
    required int day,
    required int hour,
    required int minute,

    /// Sum of tracked-object confidence ratios, each in the range 0.0-1.0.
    ///
    /// Additive across child observations. The sum is rounded to two decimal
    /// places when serialized to JSON.
    @Default(0) @RoundedDouble() double confidenceSum,

    /// Number of tracked-object confidence samples contributing to this
    /// observation.
    ///
    /// Additive across child observations.
    @Default(0) int confidenceSampleCount,

    /// Number of seconds with valid detection data in this observation.
    ///
    /// For example, a 5-minute window has a maximum of 300 covered seconds,
    /// minus any time when detection data was missing.
    ///
    /// Additive across child observations.
    @Default(0) int coveredSeconds,

    /// Per-area analytics.
    ///
    /// One entry exists for each configured interest area, including the
    /// global area.
    required List<AreaActivity> areas,

    /// Total number of frames processed during this observation.
    ///
    /// Additive across child observations.
    required int frameCount,

    /// Optional override for normalized profiles whose calendar date does not
    /// represent their weekday/weekend category. Regular observations derive
    /// this value from their business-local date.
    @JsonKey(name: 'isWeekend', includeIfNull: false) bool? weekendOverride,
  }) = _Observation;
  factory Observation.fromJson(Map<String, dynamic> json) => _$ObservationFromJson(json);

  /// Mean confidence ratio, or zero when there are no confidence samples.
  ///
  /// Derived from [confidenceSum] / [confidenceSampleCount].
  double get confidenceRatio => confidenceSampleCount == 0 ? 0 : confidenceSum / confidenceSampleCount;

  /// Fraction of expected duration with valid detection data, or zero when
  /// [expectedSeconds] is zero.
  double get coverageRatio => expectedSeconds == 0 ? 0 : coveredSeconds / expectedSeconds;

  /// Expected duration, in seconds, of this observation's period.
  ///
  /// Calendar periods use UTC arithmetic so device time zone and DST do not
  /// change the business-time duration.
  int get expectedSeconds => granularity.expectedSecondsFor(year, month);

  /// Estimates the full-period count assuming missing time has the observed
  /// average activity. Returns zero when coverage is zero.
  double estimateTotal(double recordedCount) {
    if (coverageRatio <= 0) return 0;
    return recordedCount / coverageRatio;
  }

  int get slotKey => hour * 60 + minute;

  /// Numeric ID made from the target and four-digit year and two-digit
  /// date/time components. Components with a value of -1 are encoded as `00`
  /// to preserve their positions.
  ///
  /// IDs are unique across targets within one [granularity].
  int get id => (target == Target.vehicle ? 1000000000000 : 0) + keyFromComponents([year, month, day, hour, minute]);

  /// Local wall-clock date/time, using the period's start for unused components.
  ///
  /// Use for display and local calendar operations only.
  DateTime get dateTime =>
      DateTime(year, month > 0 ? month : 1, day > 0 ? day : 1, hour >= 0 ? hour : 0, minute >= 0 ? minute : 0);

  /// Whether this observation falls on a weekend in business-local time.
  bool get isWeekend => weekendOverride ?? dateTime.weekday >= DateTime.saturday;

  /// Numeric business-date key; unused components are encoded as `00`.
  int get dateKey => keyFromComponents([year, month, day]);

  /// Numeric time key. Compare only observations with the same [granularity].
  int get timeKey => keyFromComponents([hour, minute]);

  int get dateHourKey => keyFromComponents([year, month, day, hour]);

  int get missingSeconds => expectedSeconds - coveredSeconds;

  /// Whether this five-minute observation's wall-clock interval contains now.
  ///
  /// The start is inclusive and the end is exclusive. Other granularities do
  /// not represent five-minute slots and return false.
  bool get isOngoing {
    if (granularity != ObservationGranularity.minutes5) return false;

    final now = DateTime.now();
    final start = dateTime;
    return !now.isBefore(start) && now.isBefore(start.add(const Duration(minutes: 5)));
  }

  /// String form of the business date. The format depends on [granularity]:
  ///
  /// - minutes5, hour, day: `2026-08-26`
  /// - month: `2026-08`
  /// - year: `2026`
  String get businessDate => switch (granularity) {
    ObservationGranularity.minutes5 || ObservationGranularity.hour || ObservationGranularity.day =>
      '${year.toString().padLeft(4, '0')}-'
          '${month.toString().padLeft(2, '0')}-'
          '${day.toString().padLeft(2, '0')}',

    ObservationGranularity.month =>
      '${year.toString().padLeft(4, '0')}-'
          '${month.toString().padLeft(2, '0')}',

    ObservationGranularity.year => year.toString().padLeft(4, '0'),
  };

  String get businessDateTime => switch (granularity) {
    ObservationGranularity.minutes5 || ObservationGranularity.hour || ObservationGranularity.day =>
      '${year.toString().padLeft(4, '0')}-'
          '${month.toString().padLeft(2, '0')}-'
          '${day.toString().padLeft(2, '0')} '
          '${(hour >= 0 ? hour : 0).toString().padLeft(2, '0')}:'
          '${(minute >= 0 ? minute : 0).toString().padLeft(2, '0')}',

    ObservationGranularity.month =>
      '${year.toString().padLeft(4, '0')}-'
          '${month.toString().padLeft(2, '0')}',

    ObservationGranularity.year => year.toString().padLeft(4, '0'),
  };

  int compareTo(Observation other) {
    if (granularity != other.granularity) {
      throw ArgumentError.value(
        other.granularity,
        'other',
        'Cannot compare ${granularity.name} with ${other.granularity.name} observations',
      );
    }
    return id.compareTo(other.id);
  }
}

int keyFromComponents(Iterable<int> components) {
  final key = components.map((component) => component == -1 ? '00' : component.toString().padLeft(2, '0')).join();
  return key.isEmpty ? 0 : int.parse(key);
}
