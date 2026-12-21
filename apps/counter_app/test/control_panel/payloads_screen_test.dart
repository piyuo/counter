import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/payloads_screen.dart';
import 'package:counter_app/control_panel/widgets/selection_checkbox.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('shows payloads in ascending business date-time order under the latest date', (tester) async {
    final olderPayload = _queuedObservation(minute: 5, createdAtUtc: DateTime.utc(2026, 12, 18, 12));
    final newerPayload = _queuedObservation(
      minute: 0,
      createdAtUtc: DateTime.utc(2026, 12, 18, 13),
      uploadedAtUtc: DateTime.utc(2026, 12, 18, 13, 5),
    );
    final appState = const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.noDataServer);
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (context, state) => const PayloadsScreen())],
    );
    final container = ProviderContainer(
      overrides: [
        core_domain.appProvider.overrideWith(() => _TestAppNotifier(appState)),
        payloadsProvider.overrideWith((ref) => Stream.value([olderPayload, newerPayload])),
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

    expect(find.textContaining('Next upload at'), findsNothing);
    expect(
      find.text('Each payload covers a 5-minute observation. Payloads are stored on this device for 7 days.'),
      findsOneWidget,
    );
    expect(find.text('December 18, 2026'), findsOneWidget);
    expect(find.text('15:00 - 15:05'), findsOneWidget);
    expect(find.text('15:05 - 15:10'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('15:00 - 15:05')).dy,
      lessThan(tester.getTopLeft(find.text('15:05 - 15:10')).dy),
    );
    final dateCheckbox = find.byWidgetPredicate((widget) => widget is SelectionCheckbox && widget.tristate);
    final firstPayloadTile = find.ancestor(of: find.text('15:00 - 15:05'), matching: find.byType(ListTile));
    final firstPayloadCheckbox = find.descendant(of: firstPayloadTile, matching: find.byType(SelectionCheckbox));
    expect(tester.getCenter(dateCheckbox).dx, tester.getCenter(firstPayloadCheckbox).dx);
    final uploadedTile = tester.widget<ListTile>(
      find.ancestor(of: find.text('15:00 - 15:05'), matching: find.byType(ListTile)),
    );
    final pendingTile = tester.widget<ListTile>(
      find.ancestor(of: find.text('15:05 - 15:10'), matching: find.byType(ListTile)),
    );
    expect(uploadedTile.subtitle, isNull);
    expect(pendingTile.subtitle, isNull);
    expect((uploadedTile.trailing! as Row).children.whereType<Icon>().map((icon) => icon.icon), [
      Icons.check,
      Icons.arrow_forward_ios,
    ]);
    expect((pendingTile.trailing! as Row).children.whereType<Icon>().map((icon) => icon.icon), [
      Icons.arrow_forward_ios,
    ]);
    expect(find.textContaining('PM'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}

core_domain.QueuedObservation _queuedObservation({
  required int minute,
  required DateTime createdAtUtc,
  DateTime? uploadedAtUtc,
}) => core_domain.QueuedObservation(
  observation: core_domain.Observation(
    target: core_domain.Target.people,
    year: 2026,
    month: 12,
    day: 18,
    hour: 15,
    minute: minute,
    frameCount: 600,
    areas: [],
  ),
  createdAtUtc: createdAtUtc,
  uploadedAtUtc: uploadedAtUtc,
);

class _TestAppNotifier extends core_domain.AppNotifier {
  _TestAppNotifier(this._appState);

  final core_domain.AppState _appState;

  @override
  Future<core_domain.AppState> build() async => _appState;
}
