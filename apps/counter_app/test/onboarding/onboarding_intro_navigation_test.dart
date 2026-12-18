import 'dart:async';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/onboarding/onboarding2_screen.dart';
import 'package:counter_app/onboarding/onboarding3_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('onboarding intro uses a light theme over a dark app theme', (tester) async {
    final harness = await _mountOnboarding(tester, cameraTestCompleted: true, theme: ThemeData.dark());
    addTearDown(harness.dispose);

    final introTheme = Theme.of(tester.element(find.text('Go Beyond Your Device')));
    const onboardingBackground = Color(0xFFF5F5F7);

    expect(introTheme.brightness, Brightness.light);
    expect(introTheme.colorScheme.surface, onboardingBackground);
    expect(introTheme.scaffoldBackgroundColor, onboardingBackground);
  });

  testWidgets('fourth-page Next button fits on a typical phone screen', (tester) async {
    tester.view.physicalSize = const Size(390, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final harness = await _mountOnboarding(tester, cameraTestCompleted: true);
    addTearDown(harness.dispose);

    expect(tester.getRect(find.text('Next')).bottom, lessThanOrEqualTo(780));
  });

  testWidgets('long intro title stays on one line on a typical phone screen', (tester) async {
    tester.view.physicalSize = const Size(390, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final harness = await _mountOnboarding(
      tester,
      cameraTestCompleted: true,
      initialLocation: core_domain.OnboardingRoutes.onboardingIntroCollect,
    );
    addTearDown(harness.dispose);

    final titleFinder = find.text('Powered by On-Device AI');
    final title = tester.widget<Text>(titleFinder);

    expect(title.maxLines, 1);
    expect(tester.getRect(titleFinder).width, lessThanOrEqualTo(350));

    final messageFinder = find.text('Free to use. No account required.');
    expect(messageFinder, findsOneWidget);
    expect(tester.widget<Text>(messageFinder).style?.fontWeight, FontWeight.w600);
    expect(tester.getTopLeft(messageFinder).dy, lessThan(tester.getTopLeft(find.byType(Image)).dy));
  });

  for (final cameraTestCompleted in [true, false]) {
    testWidgets('fourth-page Next continues to the ${cameraTestCompleted ? 'CTA' : 'camera test'} flow', (
      tester,
    ) async {
      final harness = await _mountOnboarding(tester, cameraTestCompleted: cameraTestCompleted);
      addTearDown(harness.dispose);

      final nextButton = find.text('Next');
      await tester.ensureVisible(nextButton);
      await tester.pump();
      await tester.tap(nextButton);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(
        harness.router.state.uri.path,
        cameraTestCompleted ? core_domain.OnboardingRoutes.cta : core_domain.OnboardingRoutes.cameraTest,
      );
    });
  }
}

Future<_OnboardingHarness> _mountOnboarding(
  WidgetTester tester, {
  required bool cameraTestCompleted,
  ThemeData? theme,
  String initialLocation = core_domain.OnboardingRoutes.onboardingIntroExplore,
}) async {
  final container = ProviderContainer(
    overrides: [core_domain.appProvider.overrideWith(() => _TestAppNotifier(cameraTestCompleted))],
  );
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: core_domain.OnboardingRoutes.onboarding,
        builder: (_, _) => const SizedBox.shrink(),
        routes: [
          GoRoute(
            path: 'intro_privacy',
            builder: (_, _) => const SizedBox.shrink(),
            routes: [
              GoRoute(
                path: 'intro_collect',
                builder: (_, _) => const Onboarding2Screen(),
                routes: [
                  GoRoute(path: 'intro_explore', builder: (_, _) => const Onboarding3Screen()),
                  GoRoute(path: 'camera_test', builder: (_, _) => const Text('Camera test')),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: core_domain.OnboardingRoutes.cta, builder: (_, _) => const Text('CTA')),
    ],
  );
  final subscription = container.read(core_domain.navigationEventBusProvider).stream.listen((action) {
    final path = action.event.path;
    if (path == null) return;
    switch (action) {
      case core_domain.PushAction():
        router.push(path);
      case core_domain.GoAction():
        router.go(path);
    }
  });

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: theme,
        localizationsDelegates: Localization.localizationsDelegates,
        supportedLocales: Localization.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));

  return _OnboardingHarness(container, router, subscription);
}

class _OnboardingHarness {
  const _OnboardingHarness(this.container, this.router, this.subscription);

  final ProviderContainer container;
  final GoRouter router;
  final StreamSubscription<core_domain.NavigationAction> subscription;

  Future<void> dispose() async {
    await subscription.cancel();
    router.dispose();
    container.dispose();
  }
}

class _TestAppNotifier extends core_domain.AppNotifier {
  _TestAppNotifier(this.cameraTestCompleted);

  final bool cameraTestCompleted;

  @override
  Future<core_domain.AppState> build() async => core_domain.AppState(hasCompletedCameraTest: cameraTestCompleted);
}
