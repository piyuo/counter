import 'dart:async';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/insights/insight_display.dart';
import 'package:counter_app/control_panel/main_screen.dart';
import 'package:counter_app/control_panel/uploads_screen.dart';
import 'package:counter_app/control_panel/widgets/latest_upload_tile.dart';
import 'package:counter_app/providers/app_version_provider.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('opens Uploads from the next upload tile on Main', (tester) async {
    final now = DateTime.now();
    final lastUpload = DateTime(now.year, now.month, now.day, 15, 25);
    final logs = StreamController<core_domain.UploadLogList?>();
    final nextUpload = ValueNotifier<DateTime?>(DateTime(now.year, now.month, now.day, 16));
    addTearDown(logs.close);
    addTearDown(nextUpload.dispose);

    final container = _container(
      const core_domain.AppState(
        dataServerSelection: core_domain.DataServerSelection.personalCustom,
        personalCustomServer: core_domain.PersonalCustomServer(url: 'https://counter.example'),
      ),
      queue: _UploadQueue(logs.stream),
      telemetry: _TelemetryService(nextUpload),
    );
    final router = await _pumpMain(tester, container);
    final tile = find.byType(LatestUploadTile);
    final uploadsTitle = find.descendant(of: tile, matching: find.text('Uploads'));

    logs.add(null);
    await tester.pumpAndSettle();
    expect(uploadsTitle, findsOneWidget);
    expect(find.text('Next upload at 16:00'), findsOneWidget);
    expect(tester.getBottomLeft(find.byType(InsightDisplay)).dy, lessThanOrEqualTo(tester.getTopLeft(tile).dy));
    expect(tester.getTopLeft(tile).dy, lessThan(tester.getTopLeft(find.text('Target')).dy));
    expect(find.descendant(of: tile, matching: find.byIcon(Icons.arrow_forward_ios)), findsOneWidget);

    logs.add(core_domain.UploadLogList(id: 1, success: true, datetime: lastUpload, payloadSizeKb: 2, payloadCount: 1));
    await tester.pumpAndSettle();
    expect(uploadsTitle, findsOneWidget);
    expect(find.textContaining('Latest upload'), findsNothing);
    expect(find.descendant(of: tile, matching: find.byIcon(Icons.check_circle)), findsOneWidget);

    logs.add(
      core_domain.UploadLogList(
        id: 2,
        success: false,
        datetime: lastUpload.add(const Duration(minutes: 5)),
        payloadSizeKb: 2,
        payloadCount: 1,
        error: 'connectionTimeout',
      ),
    );
    nextUpload.value = DateTime(now.year, now.month, now.day, 17);
    await tester.pumpAndSettle();
    expect(uploadsTitle, findsOneWidget);
    expect(find.textContaining('Latest upload'), findsNothing);
    expect(find.text('Next upload at 17:00'), findsOneWidget);
    expect(find.descendant(of: tile, matching: find.byIcon(Icons.error_outline)), findsOneWidget);

    await tester.tap(uploadsTitle);
    await tester.pumpAndSettle();
    expect(router.state.uri.path, '/payloads');
    final payloads = find.byType(UploadsScreen);
    Finder payloadText(String text) => find.descendant(of: payloads, matching: find.text(text));
    final failureTime = payloadText('Latest upload · 15:30 · Failed');
    const timeoutReason =
        'The connection took too long to respond. Please check your internet connection and try again.';
    final reason = payloadText(timeoutReason);
    final remoteUrl = payloadText('https://counter.example');
    final schedule = payloadText('Next upload at 17:00');
    expect(failureTime, findsOneWidget);
    expect(reason, findsOneWidget);
    expect(schedule, findsOneWidget);
    expect(tester.getBottomLeft(failureTime).dy, lessThan(tester.getTopLeft(remoteUrl).dy));
    expect(tester.getBottomLeft(remoteUrl).dy, lessThan(tester.getTopLeft(reason).dy));
    expect(tester.getBottomLeft(reason).dy, lessThan(tester.getTopLeft(schedule).dy));
    expect(payloadText('No observations yet.'), findsOneWidget);
    expect(find.descendant(of: payloads, matching: find.byType(LatestUploadTile)), findsNothing);

    logs.add(
      core_domain.UploadLogList(
        id: 2,
        success: false,
        datetime: lastUpload.add(const Duration(minutes: 10)),
        payloadSizeKb: 2,
        payloadCount: 1,
        error: 'http_non_success',
      ),
    );
    await tester.pumpAndSettle();
    const rejectedReason = 'The server rejected the request. Please try again later.';
    expect(payloadText(rejectedReason), findsOneWidget);
    expect(find.text(timeoutReason), findsNothing);

    logs.add(core_domain.UploadLogList(id: 3, success: true, datetime: lastUpload, payloadSizeKb: 2, payloadCount: 1));
    nextUpload.value = DateTime(now.year, now.month, now.day, 18, 5);
    await tester.pumpAndSettle();
    expect(payloadText('Latest upload · 15:25 · Success'), findsOneWidget);
    expect(remoteUrl, findsOneWidget);
    expect(payloadText('Next upload at 18:05'), findsOneWidget);
    expect(find.text(rejectedReason), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('hides upload status in local-only mode', (tester) async {
    await _pumpMain(
      tester,
      _container(const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.noDataServer)),
    );

    expect(find.byType(LatestUploadTile), findsNothing);
    expect(find.text('Target'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}

ProviderContainer _container(
  core_domain.AppState appState, {
  core_domain.TelemetryQueue? queue,
  core_domain.TelemetryService? telemetry,
}) => ProviderContainer(
  overrides: [
    core_domain.appProvider.overrideWith(() => _TestAppNotifier(appState)),
    core_domain.insightStateProvider.overrideWithValue(const core_domain.InsightState(businessDate: '2026-12-20')),
    core_domain.dashboardStateProvider.overrideWithValue(const core_domain.DashboardState(areas: [])),
    core_domain.observationProvider.overrideWithValue(
      const core_domain.ObservationState(
        liveObservation: core_domain.Observation(
          target: core_domain.Target.people,
          year: 2026,
          month: 12,
          day: 20,
          hour: 15,
          minute: 25,
          frameCount: 0,
          areas: [],
        ),
      ),
    ),
    appVersionProvider.overrideWith((ref) => '1.0.0'),
    payloadsProvider.overrideWith((ref) => Stream.value([])),
    if (queue != null) core_domain.telemetryQueueProvider.overrideWithValue(queue),
    if (telemetry != null) core_domain.telemetryServiceProvider.overrideWithValue(telemetry),
  ],
);

Future<GoRouter> _pumpMain(WidgetTester tester, ProviderContainer container) async {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const MainScreen()),
      GoRoute(path: '/payloads', builder: (context, state) => const UploadsScreen()),
    ],
  );
  final subscription = container.read(core_domain.navigationEventBusProvider).stream.listen((action) {
    if (action case core_domain.PushAction(event: core_domain.OpenPayloads(:final path))) {
      router.push<void>(path!);
    }
  });
  addTearDown(container.dispose);
  addTearDown(router.dispose);
  addTearDown(subscription.cancel);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: Localization.localizationsDelegates,
        supportedLocales: Localization.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

class _TestAppNotifier extends core_domain.AppNotifier {
  _TestAppNotifier(this._appState);

  final core_domain.AppState _appState;

  @override
  Future<core_domain.AppState> build() async => _appState;
}

class _UploadQueue extends Fake implements core_domain.TelemetryQueue {
  _UploadQueue(this.logs);

  final Stream<core_domain.UploadLogList?> logs;

  @override
  Stream<core_domain.UploadLogList?> watchLatestUploadLog() => logs;
}

class _TelemetryService extends Fake implements core_domain.TelemetryService {
  _TelemetryService(this.nextUploadTimeListenable);

  @override
  final ValueNotifier<DateTime?> nextUploadTimeListenable;
}
