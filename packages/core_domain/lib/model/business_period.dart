import 'package:material_ui/material_ui.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'business_period.freezed.dart';
part 'business_period.g.dart';

@freezed
sealed class BusinessPeriod with _$BusinessPeriod {
  const BusinessPeriod._();

  const factory BusinessPeriod({
    required int id,
    required String name,
    // startMinute must be 0,5,10,15,.... align with 5-minute intervals
    @Assert('startMinute >= 0 && startMinute < 1440') required int startMinute,
    // endMinute must be 0,5,10,15,.... align with 5-minute intervals
    @Assert('endMinute > startMinute && endMinute <= 1440') required int endMinute,
  }) = _BusinessPeriod;

  factory BusinessPeriod.fromJson(Map<String, dynamic> json) => _$BusinessPeriodFromJson(json);

  static const List<BusinessPeriod> defaultSchedule = [
    BusinessPeriod(id: 1, name: 'Breakfast', startMinute: 7 * 60, endMinute: 9 * 60),
    BusinessPeriod(id: 2, name: 'Lunch', startMinute: 11 * 60 + 30, endMinute: 13 * 60 + 30),
    BusinessPeriod(id: 3, name: 'Dinner', startMinute: 17 * 60, endMinute: 19 * 60),
  ];

  /// Returns `true` if the business period is currently in progress at the given local time.
  bool isInProgress(DateTime businessLocalTime) {
    final minuteOfDay = businessLocalTime.hour * 60 + businessLocalTime.minute;
    return minuteOfDay >= startMinute && minuteOfDay < endMinute;
  }

  TimeOfDay get startTime => TimeOfDay(hour: startMinute ~/ 60, minute: startMinute % 60);
  TimeOfDay get endTime => TimeOfDay(hour: endMinute ~/ 60, minute: endMinute % 60);
  Duration get duration => Duration(minutes: endMinute - startMinute);

  /// The configured duration of this period, expressed in seconds.
  int get expectedSeconds => (endMinute - startMinute) * 60;
}
