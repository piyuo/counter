import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/uploads_screen.dart';
import 'package:counter_app/control_panel/widgets/payloads_screen_helper.dart';
import 'package:counter_app/control_panel/widgets/selection_checkbox.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('shows observations in ascending business date-time order in local-only mode', (tester) async {
    final olderPayload = _queuedObservation(minute: 5, createdAtUtc: DateTime.utc(2026, 12, 18, 12));
    final newerPayload = _queuedObservation(
      minute: 0,
      createdAtUtc: DateTime.utc(2026, 12, 18, 13),
      uploadedAtUtc: DateTime.utc(2026, 12, 18, 13, 5),
    );
    final appState = const core_domain.AppState(dataServerSelection: core_domain.DataServerSelection.noDataServer);
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (context, state) => const UploadsScreen())],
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
    expect(find.textContaining('pending upload'), findsNothing);
    expect(find.text('Uploads'), findsOneWidget);
    expect(find.text('Observations are available for upload and retry for 7 days'), findsOneWidget);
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

  testWidgets('labels pending and uploaded observations with separate counts', (tester) async {
    final timestamp = DateTime.utc(2026, 12, 18, 12);
    final pending = List.generate(
      50,
      (index) => _queuedObservation(hour: index ~/ 12, minute: (index % 12) * 5, createdAtUtc: timestamp),
    );
    final uploaded = _queuedObservation(minute: 0, createdAtUtc: timestamp, uploadedAtUtc: timestamp);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: Localization.localizationsDelegates,
        supportedLocales: Localization.supportedLocales,
        home: Builder(
          builder: (context) => Column(
            children: [
              for (final observations in [
                pending,
                [...pending, uploaded],
                [uploaded],
              ])
                Text(dayDeliveryStatusDescription(context, core_domain.groupByDeliveryDate(observations).single)),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('50 pending upload'), findsOneWidget);
    expect(find.text('1 uploaded · 50 pending upload'), findsOneWidget);
    expect(find.text('1 uploaded'), findsOneWidget);
  });
}

core_domain.QueuedObservation _queuedObservation({
  int hour = 15,
  required int minute,
  required DateTime createdAtUtc,
  DateTime? uploadedAtUtc,
}) => core_domain.QueuedObservation(
  observation: core_domain.Observation(
    target: core_domain.Target.people,
    year: 2026,
    month: 12,
    day: 18,
    hour: hour,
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
