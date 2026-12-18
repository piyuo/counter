import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/onboarding/cta_screen.dart';
import 'package:feature_pip/widgets/pip_app_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  for (final (title, expectedPath) in [
    ('Local Device Only', const core_domain.OpenOnboardingLocal().path),
    (
      'Your Own Server',
      core_domain.isFlagSubscriptionEnabled
          ? const core_domain.OpenOnboardingSubscription().path
          : const core_domain.OpenOnboardingPersonalCustom().path,
    ),
  ]) {
    testWidgets('$title selection keeps its existing navigation flow', (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final actions = <core_domain.NavigationAction>[];
      final subscription = container.read(core_domain.navigationEventBusProvider).stream.listen(actions.add);
      addTearDown(subscription.cancel);
      final router = await _pumpCtaScreen(tester, theme: ThemeData.light(), container: container);
      addTearDown(router.dispose);

      await tester.tap(find.text(title));
      await tester.pump();

      expect(actions, hasLength(1));
      expect(actions.single, isA<core_domain.GoAction>());
      expect(actions.single.event.path, expectedPath);
    });
  }

  testWidgets('CTA screen presents local storage before a personal server', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = await _pumpCtaScreen(tester, theme: ThemeData.light());
    addTearDown(router.dispose);

    final localTitle = find.text('Local Device Only');
    final serverTitle = find.text('Your Own Server');

    expect(find.byType(PipAppBar), findsNothing);
    expect(tester.getTopLeft(find.text('Where should your data go?')).dy, lessThan(64));
    expect(tester.getTopLeft(localTitle).dy, lessThan(tester.getTopLeft(serverTitle).dy));
    expect(find.text('Choose where to store your traffic data.'), findsOneWidget);
    expect(find.text('Keep all traffic data on this device.'), findsOneWidget);
    expect(find.text('Send data to your own server.'), findsOneWidget);
    expect(find.text('You can change this anytime in Settings.'), findsOneWidget);
    expect(find.textContaining('every 5 minutes'), findsNothing);
    expect(find.text('Prefer not to upload data?'), findsNothing);
    expect(find.byIcon(Icons.phone_android), findsOneWidget);
    expect(find.byIcon(Icons.dns_outlined), findsOneWidget);
    expect(
      find.text('By continuing, you agree to the Terms of Service, Privacy Policy, and Data Processing Agreement.'),
      findsOneWidget,
    );
    expect(find.widgetWithText(TextButton, 'Privacy Policy'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Terms of Service'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Data Processing Agreement'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Language'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('CTA screen keeps the shared onboarding light theme over a dark app theme', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = await _pumpCtaScreen(tester, theme: ThemeData.dark());
    addTearDown(router.dispose);

    final theme = Theme.of(tester.element(find.text('Your Own Server')));
    const onboardingBackground = Color(0xFFF5F5F7);

    expect(theme.brightness, Brightness.light);
    expect(theme.colorScheme.surface, onboardingBackground);
    expect(theme.scaffoldBackgroundColor, onboardingBackground);
    expect(tester.takeException(), isNull);
  });
}

Future<GoRouter> _pumpCtaScreen(WidgetTester tester, {required ThemeData theme, ProviderContainer? container}) async {
  final router = GoRouter(
    initialLocation: '/cta',
    routes: [GoRoute(path: '/cta', builder: (_, _) => const CTAScreen())],
  );
  final app = MaterialApp.router(
    theme: theme,
    localizationsDelegates: Localization.localizationsDelegates,
    supportedLocales: Localization.supportedLocales,
    routerConfig: router,
  );
  await tester.pumpWidget(
    container == null ? ProviderScope(child: app) : UncontrolledProviderScope(container: container, child: app),
  );
  await tester.pumpAndSettle();
  return router;
}
