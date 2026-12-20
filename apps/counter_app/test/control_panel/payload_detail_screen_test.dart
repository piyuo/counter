import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/payload_detail_screen.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('renders the compact report and all area groups for a pending payload', (tester) async {
    final payload = _queuedObservation(
      coverageRatio: 1,
      expectedSeconds: 300,
      coveredSeconds: 300,
      areas: [
        const core_domain.AreaActivityPayload(areaId: 1, areaName: 'Entrance', dwellMeanSeconds: 0),
        const core_domain.AreaActivityPayload(
          areaId: 2,
          areaName: 'Lobby',
          passBy: 987654321,
          occupancyMean: 12.34,
          dwellMeanSeconds: 42,
        ),
      ],
    );
    final appState = const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.personalCustom);
    final router = _router(payload.payload.id.toString());
    final container = _container(appState, [payload]);
    addTearDown(router.dispose);
    addTearDown(container.dispose);

    await tester.pumpWidget(_app(container, router));
    await tester.pumpAndSettle();

    expect(find.text('Traffic Observation'), findsOneWidget);
    expect(find.text('December 18, 2026'), findsOneWidget);
    expect(find.text('15:25–15:30'), findsOneWidget);
    expect(find.text('Pending delivery'), findsOneWidget);
    expect(find.text('ID 202612181525'), findsOneWidget);
    expect(find.text('Observation Quality'), findsOneWidget);
    expect(find.text('Area 1'), findsOneWidget);
    expect(find.text('Area 2'), findsOneWidget);
    expect(find.text('Traffic'), findsNWidgets(2));
    expect(find.text('Occupancy'), findsNWidgets(2));
    expect(find.text('Dwell Time'), findsNWidgets(2));
    expect(find.text('987654321'), findsOneWidget);
    expect(tester.getTopRight(find.text('987654321')).dx, closeTo(tester.getTopRight(find.text('12.34')).dx, 0.1));
    expect(find.text('Piyuo Counter'), findsOneWidget);
    expect(find.text('5-minute observation'), findsOneWidget);
    expect(find.textContaining('Window ended early'), findsNothing);
    expect(find.byType(ListTile), findsNothing);
    expect(find.byWidgetPredicate((widget) => widget is Material && widget.color == Colors.white), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows partial coverage numerically without a coverage classification', (tester) async {
    final payload = _queuedObservation(coverageRatio: 0.7, expectedSeconds: 300, coveredSeconds: 210);
    final router = _router(payload.payload.id.toString());
    final container = _container(const core_domain.AppState(), [payload]);
    addTearDown(router.dispose);
    addTearDown(container.dispose);

    await tester.pumpWidget(_app(container, router));
    await tester.pumpAndSettle();

    final progress = tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator));
    expect(progress.value, 0.7);
    expect(find.textContaining('70'), findsOneWidget);
    expect(find.text('Missing Time'), findsOneWidget);
    expect(find.textContaining('partial'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('keeps the report readable in RTL with increased text size and a dark theme', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final payload = _queuedObservation(
      coverageRatio: 0.8,
      expectedSeconds: 300,
      coveredSeconds: 240,
      areas: const [core_domain.AreaActivityPayload(areaId: 1, areaName: 'Entrance', dwellMeanSeconds: 0)],
    );
    final router = _router(payload.payload.id.toString());
    final container = _container(
      const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.noDataServer),
      [payload],
    );
    addTearDown(router.dispose);
    addTearDown(container.dispose);

    await tester.pumpWidget(
      _app(
        container,
        router,
        rightToLeft: true,
        textScaler: TextScaler.linear(1.7),
        theme: ThemeData(brightness: Brightness.dark),
      ),
    );
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(find.text('Piyuo Counter'), findsOneWidget);
    expect(Directionality.of(tester.element(find.text('Piyuo Counter'))), TextDirection.rtl);
    expect(find.byWidgetPredicate((widget) => widget is Material && widget.color == Colors.white), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the localized missing-payload message and hides resend in local-only mode', (tester) async {
    final router = _router('missing');
    final container = _container(
      const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.noDataServer),
      const [],
    );
    addTearDown(router.dispose);
    addTearDown(container.dispose);

    await tester.pumpWidget(_app(container, router));
    await tester.pumpAndSettle();

    expect(find.text('This payload no longer exists.'), findsOneWidget);
    expect(find.byType(feature_pip.PipActionButton), findsNothing);
    expect(tester.takeException(), isNull);
  });
}

core_domain.QueuedObservation _queuedObservation({
  double coverageRatio = 0,
  int expectedSeconds = 0,
  int coveredSeconds = 0,
  List<core_domain.AreaActivityPayload> areas = const [],
}) => core_domain.QueuedObservation(
  payload: core_domain.ObservationPayload(
    year: 2026,
    month: 12,
    day: 18,
    hour: 15,
    minute: 25,
    id: 202612181525,
    coverageRatio: coverageRatio,
    confidenceRatio: 0.98,
    expectedSeconds: expectedSeconds,
    coveredSeconds: coveredSeconds,
    areas: areas,
    frameCount: 600,
  ),
  createdAtUtc: DateTime.utc(2026, 12, 18),
);

ProviderContainer _container(core_domain.AppState appState, List<core_domain.QueuedObservation> payloads) =>
    ProviderContainer(
      overrides: [
        core_domain.appProvider.overrideWith(() => _TestAppNotifier(appState)),
        payloadsProvider.overrideWith((ref) => Stream.value(payloads)),
      ],
    );

GoRouter _router(String payloadId) => GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => PayloadDetailScreen(payloadId: payloadId),
    ),
  ],
);

Widget _app(
  ProviderContainer container,
  GoRouter router, {
  bool rightToLeft = false,
  TextScaler textScaler = TextScaler.noScaling,
  ThemeData? theme,
}) => UncontrolledProviderScope(
  container: container,
  child: MaterialApp.router(
    routerConfig: router,
    localizationsDelegates: Localization.localizationsDelegates,
    supportedLocales: Localization.supportedLocales,
    theme: theme,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: textScaler),
      child: Directionality(textDirection: rightToLeft ? TextDirection.rtl : Directionality.of(context), child: child!),
    ),
  ),
);

class _TestAppNotifier extends core_domain.AppNotifier {
  _TestAppNotifier(this._appState);

  final core_domain.AppState _appState;

  @override
  Future<core_domain.AppState> build() async => _appState;
}
