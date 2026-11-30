import 'dart:convert';

import 'package:core_domain/model/business_period.dart';
import 'package:core_domain/state/models/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BusinessPeriod', () {
    const breakfast = BusinessPeriod(
      id: 1,
      name: 'Breakfast',
      startMinute: 7 * 60,
      endMinute: 9 * 60,
    );

    test('reports status at business-local period boundaries', () {
      expect(
        breakfast.statusAt(DateTime(2026, 10, 29, 6, 59)),
        BusinessPeriodStatus.notStarted,
      );
      expect(
        breakfast.statusAt(DateTime(2026, 10, 29, 7)),
        BusinessPeriodStatus.inProgress,
      );
      expect(
        breakfast.statusAt(DateTime(2026, 10, 29, 8, 59)),
        BusinessPeriodStatus.inProgress,
      );
      expect(
        breakfast.statusAt(DateTime(2026, 10, 29, 9)),
        BusinessPeriodStatus.completed,
      );
    });

    test('converts period minutes to start and end times and duration', () {
      const lunch = BusinessPeriod(
        id: 2,
        name: 'Lunch',
        startMinute: 11 * 60 + 30,
        endMinute: 13 * 60 + 30,
      );

      expect(lunch.startTime, const TimeOfDay(hour: 11, minute: 30));
      expect(lunch.endTime, const TimeOfDay(hour: 13, minute: 30));
      expect(lunch.duration, const Duration(hours: 2));
    });

    test('round-trips its persisted JSON representation', () {
      expect(BusinessPeriod.fromJson(breakfast.toJson()), breakfast);
    });

    test('provides default business periods in configured order', () {
      expect(BusinessPeriod.defaultSchedule.map((period) => period.id), [
        1,
        2,
        3,
      ]);
    });

    test(
      'AppState defaults old saved configuration to the business schedule',
      () {
        final restored = AppState.fromJson({
          'uploadConfig': <String, dynamic>{},
        });

        expect(restored.businessPeriods, BusinessPeriod.defaultSchedule);
      },
    );

    test('AppState restores configured business periods', () {
      final restored = AppState.fromJson({
        'uploadConfig': <String, dynamic>{},
        'businessPeriods': [breakfast.toJson()],
      });

      expect(restored.businessPeriods, [breakfast]);
    });

    test('AppState business periods survive JSON persistence', () {
      const state = AppState(businessPeriods: [breakfast]);

      final restored = AppState.fromJson(
        jsonDecode(jsonEncode(state.toJson())) as Map<String, dynamic>,
      );

      expect(restored.businessPeriods, [breakfast]);
    });
  });
}
