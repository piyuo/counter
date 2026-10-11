import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/business_period_util.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

void main() {
  group('formatBusinessPeriodTimeRange', () {
    test('formats both endpoints in 24-hour time', () {
      const period = core_domain.BusinessPeriod(
        id: 1,
        name: 'Evening',
        startMinute: 19 * 60 + 5,
        endMinute: 20 * 60 + 10,
      );

      expect(formatBusinessPeriodWithFormat(period, DateFormat('HH:mm')), '19:05 – 20:10');
    });

    test('formats the end-of-day boundary as 24:00 in 24-hour format', () {
      const period = core_domain.BusinessPeriod(id: 1, name: 'Evening', startMinute: 19 * 60 + 5, endMinute: 1440);

      expect(formatBusinessPeriodWithFormat(period, DateFormat('HH:mm')), '19:05 – 24:00');
    });

    test('keeps the end-of-day boundary as 24:00 in 12-hour format', () {
      const period = core_domain.BusinessPeriod(id: 1, name: 'Evening', startMinute: 18 * 60 + 5, endMinute: 1440);

      expect(formatBusinessPeriodWithFormat(period, DateFormat('h:mm a')), '6:05 PM – 24:00');
    });
  });
}
