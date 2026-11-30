import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/business_period_detail_screen.dart';
import 'package:counter_app/control_panel/business_periods_screen.dart';
import 'package:counter_app/router/business_period_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets(
    'adds periods with the lowest unused IDs and caps the list at five',
    (tester) async {
      final container = _container(
        const core_domain.AppState(
          businessPeriods: core_domain.BusinessPeriod.defaultSchedule,
        ),
      );
      final router = _router();
      addTearDown(container.dispose);
      addTearDown(router.dispose);
      await tester.pumpWidget(_app(container, router));
      await tester.pumpAndSettle();

      await _addPeriod(tester, 'Afternoon');
      expect(
        container.read(core_domain.appProvider).requireValue.businessPeriods,
        hasLength(4),
      );
      expect(find.byType(AlertDialog), findsNothing);
      await _addPeriod(tester, 'Evening');

      final periods = container
          .read(core_domain.appProvider)
          .requireValue
          .businessPeriods;
      expect(periods.map((period) => period.id), [1, 2, 3, 0, 4]);
      expect(find.text('0'), findsNothing);
    },
  );

  testWidgets('disables adding when five periods already exist', (
    tester,
  ) async {
    final container = _container(
      const core_domain.AppState(
        businessPeriods: [
          core_domain.BusinessPeriod(
            id: 0,
            name: 'Period 0',
            startMinute: 0,
            endMinute: 60,
          ),
          core_domain.BusinessPeriod(
            id: 1,
            name: 'Period 1',
            startMinute: 60,
            endMinute: 120,
          ),
          core_domain.BusinessPeriod(
            id: 2,
            name: 'Period 2',
            startMinute: 120,
            endMinute: 180,
          ),
          core_domain.BusinessPeriod(
            id: 3,
            name: 'Period 3',
            startMinute: 180,
            endMinute: 240,
          ),
          core_domain.BusinessPeriod(
            id: 4,
            name: 'Period 4',
            startMinute: 240,
            endMinute: 300,
          ),
        ],
      ),
    );
    final router = _router();
    addTearDown(container.dispose);
    addTearDown(router.dispose);
    await tester.pumpWidget(_app(container, router));
    await tester.pumpAndSettle();
    final addTile = find.widgetWithText(ListTile, 'Add period');
    await tester.ensureVisible(addTile);
    await tester.tap(addTile);
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsNothing);
  });

  testWidgets(
    'edits and deletes periods from the detail screen without exposing IDs',
    (tester) async {
      const period = core_domain.BusinessPeriod(
        id: 7,
        name: 'Morning',
        startMinute: 480,
        endMinute: 600,
      );
      final container = _container(
        const core_domain.AppState(businessPeriods: [period]),
      );
      final router = _router();
      addTearDown(container.dispose);
      addTearDown(router.dispose);
      await tester.pumpWidget(_app(container, router));
      await tester.pumpAndSettle();

      expect(find.text('Delete'), findsNothing);
      await tester.tap(find.text('Morning'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Opening');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(
        container
            .read(core_domain.appProvider)
            .requireValue
            .businessPeriods
            .single
            .name,
        'Opening',
      );
      expect(
        container
            .read(core_domain.appProvider)
            .requireValue
            .businessPeriods
            .single
            .id,
        7,
      );
      expect(find.text('7'), findsNothing);
      expect(find.text('Delete'), findsNothing);

      await tester.tap(find.text('Opening'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Delete'));
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Delete'),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        container.read(core_domain.appProvider).requireValue.businessPeriods,
        isEmpty,
      );
      expect(find.text('No business periods yet.'), findsOneWidget);
    },
  );

  testWidgets(
    'time picker selects five-minute increments and preserves untouched times',
    (tester) async {
      const period = core_domain.BusinessPeriod(
        id: 7,
        name: 'Morning',
        startMinute: 8 * 60 + 2,
        endMinute: 1440,
      );
      final container = _container(
        const core_domain.AppState(businessPeriods: [period]),
      );
      final router = _router();
      addTearDown(container.dispose);
      addTearDown(router.dispose);
      await tester.pumpWidget(_app(container, router));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Morning'));
      await tester.pumpAndSettle();
      final startTimeTile = find.widgetWithText(ListTile, 'Start time');
      await tester.tap(startTimeTile);
      await tester.pumpAndSettle();

      final pickerFinder = find.byType(CupertinoDatePicker);
      final picker = tester.widget<CupertinoDatePicker>(pickerFinder);
      expect(picker.minuteInterval, 5);
      expect(picker.initialDateTime.minute % 5, 0);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('8:02 AM'), findsOneWidget);

      await tester.tap(startTimeTile);
      await tester.pumpAndSettle();
      tester
          .widget<CupertinoDatePicker>(pickerFinder)
          .onDateTimeChanged(DateTime(2000, 1, 1, 8, 15));
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('8:15 AM'), findsOneWidget);

      final endTimeTile = find.widgetWithText(ListTile, 'End time');
      await tester.tap(endTimeTile);
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.text('24:00'), findsOneWidget);
    },
  );
}

Future<void> _addPeriod(WidgetTester tester, String name) async {
  final addTile = find.widgetWithText(ListTile, 'Add period');
  await tester.ensureVisible(addTile);
  await tester.tap(addTile);
  await tester.pumpAndSettle();
  expect(find.byType(AlertDialog), findsNothing);
  await tester.enterText(find.byType(TextField), name);
  await tester.pump();
  expect(
    tester.widget<TextField>(find.byType(TextField)).controller?.text,
    name,
  );
  expect(find.text('End time must be after start time.'), findsNothing);
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  final saveButton = find.text('Save');
  await tester.ensureVisible(saveButton);
  await tester.tap(saveButton);
  await tester.pumpAndSettle();
}

ProviderContainer _container(core_domain.AppState initialState) =>
    ProviderContainer(
      overrides: [
        core_domain.appProvider.overrideWith(
          () => _TestAppNotifier(initialState),
        ),
      ],
    );

GoRouter _router() => GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const BusinessPeriodsScreen(),
    ),
    GoRoute(
      path: BusinessPeriodRoutes.detail,
      builder: (context, state) => BusinessPeriodDetailScreen(
        period: state.extra as core_domain.BusinessPeriod?,
      ),
    ),
  ],
);

Widget _app(ProviderContainer container, GoRouter router) =>
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: Localization.localizationsDelegates,
        supportedLocales: Localization.supportedLocales,
      ),
    );

class _TestAppNotifier extends core_domain.AppNotifier {
  _TestAppNotifier(this._initialState);

  final core_domain.AppState _initialState;

  @override
  Future<core_domain.AppState> build() async => _initialState;

  @override
  Future<void> saveBusinessPeriods(
    List<core_domain.BusinessPeriod> periods,
  ) async {
    state = AsyncData(state.requireValue.copyWith(businessPeriods: periods));
  }
}
