import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/payloads_screen.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('shows the latest date, hour, and payload together in the expanded tree', (tester) async {
    final payload = _queuedObservation();
    final appState = const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.personalCustom);
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (context, state) => const PayloadsScreen())],
    );
    final container = ProviderContainer(
      overrides: [
        core_domain.appProvider.overrideWith(() => _TestAppNotifier(appState)),
        payloadsProvider.overrideWith((ref) => Stream.value([payload])),
      ],
    );
    addTearDown(router.dispose);
    addTearDown(container.dispose);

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

    expect(find.text('December 18, 2026'), findsOneWidget);
    expect(find.textContaining('3:00'), findsOneWidget);
    expect(find.textContaining('3:25'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

core_domain.QueuedObservation _queuedObservation() => core_domain.QueuedObservation(
  payload: const core_domain.ObservationPayload(
    year: 2026,
    month: 12,
    day: 18,
    hour: 15,
    minute: 25,
    id: 202612181525,
    confidenceRatio: 0.98,
    frameCount: 600,
    areas: [],
  ),
  createdAtUtc: DateTime.utc(2026, 12, 18),
);

class _TestAppNotifier extends core_domain.AppNotifier {
  _TestAppNotifier(this._appState);

  final core_domain.AppState _appState;

  @override
  Future<core_domain.AppState> build() async => _appState;
}
