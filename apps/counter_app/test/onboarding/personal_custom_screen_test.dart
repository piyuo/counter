import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/core_runtime.dart';
import 'package:counter_app/onboarding/personal_custom_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('shows an empty URL field with a placeholder and the simplified server guidance', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final harness = await _pumpScreen(tester);
    addTearDown(harness.dispose);

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, isEmpty);
    expect(field.decoration!.hintText, 'https://your-server.com');
    expect(find.text('Your Own Server'), findsOneWidget);
    expect(find.text('Server URL'), findsOneWidget);
    expect(find.text('Traffic data will be sent to this URL.'), findsOneWidget);
    expect(find.text('Server not ready yet?'), findsOneWidget);
    expect(find.text('No problem. Piyuo Counter will keep trying to send your data.'), findsOneWidget);
    expect(find.text('API Documentation'), findsOneWidget);
    expect(find.textContaining('Need help setting up your own server?'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('keeps a previously configured server URL in the field', (tester) async {
    final harness = await _pumpScreen(
      tester,
      appState: const core_domain.AppState(
        dataServerSelection: core_domain.DataServerSelection.personalCustom,
        personalCustomServer: core_domain.PersonalCustomServer(url: 'https://existing.example'),
      ),
    );
    addTearDown(harness.dispose);

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, 'https://existing.example');
  });

  testWidgets('does not show the legacy localhost seed as a configured server', (tester) async {
    final harness = await _pumpScreen(
      tester,
      appState: const core_domain.AppState(
        personalCustomServer: core_domain.PersonalCustomServer(url: 'http://localhost:3000'),
      ),
    );
    addTearDown(harness.dispose);

    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, isEmpty);
    expect(field.decoration!.hintText, 'https://your-server.com');
  });

  testWidgets('screen remains usable on a landscape viewport', (tester) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final harness = await _pumpScreen(tester);
    addTearDown(harness.dispose);

    expect(tester.takeException(), isNull);
    expect(find.text('Server not ready yet?'), findsOneWidget);
  });

  testWidgets('accepts a valid URL without checking whether the server is reachable', (tester) async {
    final harness = await _pumpScreen(tester);
    addTearDown(harness.dispose);

    const unreachableUrl = 'http://127.0.0.1:19998';
    await tester.enterText(find.byType(TextField), unreachableUrl);
    await tester.ensureVisible(find.text('Next'));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(harness.appNotifier.savedUrl, unreachableUrl);
    expect(find.text('Please enter a URL.'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows validation errors and does not save an invalid URL', (tester) async {
    final harness = await _pumpScreen(tester);
    addTearDown(harness.dispose);

    await tester.enterText(find.byType(TextField), 'not-a-url');
    await tester.ensureVisible(find.text('Next'));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(harness.appNotifier.savedUrl, isNull);
    expect(find.textContaining('URL format is invalid'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<_ScreenHarness> _pumpScreen(
  WidgetTester tester, {
  core_domain.AppState appState = const core_domain.AppState(),
}) async {
  final appNotifier = _TestAppNotifier(appState);
  final container = ProviderContainer(
    overrides: [
      core_domain.appProvider.overrideWith(() => appNotifier),
      core_domain.urlValidatorServiceProvider.overrideWithValue(HttpUrlValidatorService()),
    ],
  );
  final router = GoRouter(
    initialLocation: '/custom',
    routes: [GoRoute(path: '/custom', builder: (_, _) => const PersonalCustomScreen())],
  );

  await container.read(core_domain.appProvider.future);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        localizationsDelegates: Localization.localizationsDelegates,
        supportedLocales: Localization.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();

  return _ScreenHarness(container, router, appNotifier);
}

class _ScreenHarness {
  const _ScreenHarness(this.container, this.router, this.appNotifier);

  final ProviderContainer container;
  final GoRouter router;
  final _TestAppNotifier appNotifier;

  void dispose() {
    router.dispose();
    container.dispose();
  }
}

class _TestAppNotifier extends core_domain.AppNotifier {
  _TestAppNotifier(this.initialState);

  final core_domain.AppState initialState;
  String? savedUrl;

  @override
  Future<core_domain.AppState> build() async => initialState;

  @override
  Future<void> selectPersonalCustomServer(String url, String token) async {
    savedUrl = url;
  }
}
