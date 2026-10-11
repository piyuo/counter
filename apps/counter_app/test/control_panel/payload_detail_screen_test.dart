import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/payload_detail_screen.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoAlertDialog;
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('renders the compact report and all area groups for a pending payload', (tester) async {
    final payload = _queuedObservation(
      coveredSeconds: 300,
      areas: [
        const core_domain.AreaActivity(areaId: 0, areaName: 'Default'),
        const core_domain.AreaActivity(areaId: 1, areaName: 'Entrance'),
        const core_domain.AreaActivity(
          areaId: 2,
          areaName: 'Lobby',
          passBy: 987654321,
          occupancySampleCount: 100,
          occupancySum: 1234,
          occupancyMax: 13,
          occupancyLast: 12,
          dwellSampleCount: 1,
          dwellSumSeconds: 42,
        ),
      ],
    );
    final appState = const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.personalCustom);
    final router = _router(payload.observation.id.toString());
    final container = _container(appState, [payload]);
    addTearDown(router.dispose);
    addTearDown(container.dispose);

    await tester.pumpWidget(_app(container, router));
    await tester.pumpAndSettle();

    expect(find.text('Traffic Observation'), findsOneWidget);
    expect(find.text('December 18, 2026'), findsOneWidget);
    expect(find.text('15:25–15:30'), findsOneWidget);
    expect(find.text('Pending upload'), findsOneWidget);
    expect(find.text('ID 202612181525'), findsOneWidget);
    expect(find.text('Target'), findsOneWidget);
    expect(find.text('People'), findsOneWidget);
    expect(find.text('Observation Quality'), findsOneWidget);
    expect(find.text('Area 0'), findsNothing);
    expect(find.text('Area 1'), findsOneWidget);
    expect(find.text('Area 2'), findsOneWidget);
    expect(find.text('Traffic'), findsNWidgets(3));
    expect(find.text('Occupancy'), findsNWidgets(3));
    expect(find.text('Dwell Time'), findsNWidgets(3));
    expect(find.text('987654321'), findsOneWidget);
    expect(tester.getTopRight(find.text('987654321')).dx, closeTo(tester.getTopRight(find.text('12.34')).dx, 0.1));
    expect(find.text('Piyuo Counter'), findsOneWidget);
    expect(find.text('5-minute observation'), findsOneWidget);
    expect(find.textContaining('Window ended early'), findsNothing);
    expect(find.byType(ListTile), findsNothing);
    expect(find.byWidgetPredicate((widget) => widget is Material && widget.color == Colors.white), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the target stored on a vehicle observation', (tester) async {
    final payload = _queuedObservation(target: core_domain.Target.vehicle, coveredSeconds: 300);
    final router = _router(payload.observation.id.toString());
    final container = _container(const core_domain.AppState(), [payload]);
    addTearDown(router.dispose);
    addTearDown(container.dispose);

    await tester.pumpWidget(_app(container, router));
    await tester.pumpAndSettle();

    expect(find.text('Target'), findsOneWidget);
    expect(find.text('Vehicle'), findsOneWidget);
    expect(find.text('People'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows partial coverage numerically without a coverage classification', (tester) async {
    final payload = _queuedObservation(coveredSeconds: 210);
    final router = _router(payload.observation.id.toString());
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
      coveredSeconds: 240,
      areas: const [core_domain.AreaActivity(areaId: 1, areaName: 'Entrance')],
    );
    final router = _router(payload.observation.id.toString());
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
    expect(find.text('Pending upload'), findsNothing);
    expect(find.byWidgetPredicate((widget) => widget is Material && widget.color == Colors.white), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows the localized missing-observation message and hides resend in local-only mode', (tester) async {
    final router = _router('missing');
    final container = _container(
      const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.noDataServer),
      const [],
    );
    addTearDown(router.dispose);
    addTearDown(container.dispose);

    await tester.pumpWidget(_app(container, router));
    await tester.pumpAndSettle();

    expect(find.text('This observation no longer exists.'), findsOneWidget);
    expect(find.byType(feature_pip.PipActionButton), findsNothing);
    expect(tester.takeException(), isNull);
  });

  const fallbackMessage = "Couldn't send the data. Check your connection and the Data Server settings, then try again.";
  const serverUrl = 'http://countre.example:3000/api/v1/observations';
  for (final (scenario, errorCode, throws, url, message) in [
    (
      'the server refuses the connection',
      core_domain.TelemetryErrorCode.connectionRefused,
      false,
      serverUrl,
      "Couldn't connect to the server. Check the server address and make sure the server is online, then try again.",
    ),
    ('the service provides no error code or URL', null, false, null, fallbackMessage),
    ('the service throws unexpectedly', null, true, serverUrl, fallbackMessage),
  ]) {
    testWidgets('explains what to do when $scenario', (tester) async {
      final payload = _queuedObservation();
      final telemetryService = _FailingTelemetryService(errorCode, url: url, throws: throws);
      final router = _router(payload.observation.id.toString());
      final container = _container(
        const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.personalCustom),
        [payload],
        telemetryService: telemetryService,
      );
      addTearDown(router.dispose);
      addTearDown(container.dispose);

      await tester.pumpWidget(_app(container, router));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Resend'));
      await tester.pumpAndSettle();

      expect(find.text(message), findsOneWidget);
      final dialog = tester.widget<CupertinoAlertDialog>(find.byType(CupertinoAlertDialog));
      expect((dialog.title as Text?)?.data, url);
      expect(find.textContaining('transport_exception'), findsNothing);
    });
  }
}

core_domain.QueuedObservation _queuedObservation({
  int coveredSeconds = 0,
  core_domain.Target target = core_domain.Target.people,
  List<core_domain.AreaActivity> areas = const [],
}) => core_domain.QueuedObservation(
  observation: core_domain.Observation(
    target: target,
    year: 2026,
    month: 12,
    day: 18,
    hour: 15,
    minute: 25,
    confidenceSum: 0.98,
    confidenceSampleCount: 1,
    coveredSeconds: coveredSeconds,
    areas: areas,
    frameCount: 600,
  ),
  createdAtUtc: DateTime.utc(2026, 12, 18),
);

ProviderContainer _container(
  core_domain.AppState appState,
  List<core_domain.QueuedObservation> payloads, {
  core_domain.TelemetryService? telemetryService,
}) => ProviderContainer(
  overrides: [
    core_domain.appProvider.overrideWith(() => _TestAppNotifier(appState)),
    payloadsProvider.overrideWith((ref) => Stream.value(payloads)),
    if (telemetryService != null) core_domain.telemetryServiceProvider.overrideWithValue(telemetryService),
  ],
);

GoRouter _router(String payloadId) => GoRouter(
  navigatorKey: appkit.navigatorKey,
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

class _FailingTelemetryService extends Fake implements core_domain.TelemetryService {
  _FailingTelemetryService(this.lastErrorCode, {required this.url, required this.throws});

  @override
  final core_domain.TelemetryErrorCode? lastErrorCode;
  @override
  final String? url;
  final bool throws;

  @override
  String get lastError => 'transport_exception';

  @override
  Future<bool> sendNow(List<core_domain.Observation> observations) async {
    if (throws) throw StateError(lastError);
    return false;
  }
}
