// ignore_for_file: prefer_const_constructors
import 'dart:async';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/app_shell/app_router.dart';
import 'package:counter_app/app_shell/app_theme.dart';
import 'package:counter_app/control_panel/device_not_supported_screen.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:flutter_localizations/flutter_localizations.dart' as flutter_localizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vision/flutter_vision.dart' as vision;
import 'package:shared_l10n/shared_l10n.dart' as shared_l10n;
import 'package:toastification/toastification.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, this.locale});

  /// The locale to use for the app.
  final Locale? locale;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  StreamSubscription<dynamic>? _fiveMinuteObservationSubscription;

  @override
  void dispose() {
    _fiveMinuteObservationSubscription?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _listenToObservations();

    Future.microtask(() {
      // Start the boot sequence. boot() orchestrates hardware + app-flow
      // checks and drives SystemLifecycleNotifier transitions via dispatch().
      ref.read(core_domain.appProvider.notifier).boot();
    });

    // delay to avoid busy state when open project
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;
      final appFlow = ref.read(core_domain.appFlowProvider);
      final targetState = appFlow is core_domain.OnboardingBegin
          ? feature_pip.SlidingPanelState.open
          : (isPortrait ? feature_pip.SlidingPanelState.halfOpen : feature_pip.SlidingPanelState.open);
      ref.read(feature_pip.pipProvider.notifier).slideUp(targetState);
    });
  }

  void _listenToObservations() {
    final observationService = ref.read(core_domain.observationServiceProvider);
    final telemetryService = ref.read(core_domain.telemetryServiceProvider);
    final analyticsService = ref.read(core_domain.analyticsServiceProvider);
    final insightService = ref.read(core_domain.insightServiceProvider);
    unawaited(insightService.refresh()); // generate initial insight dashboard

    _fiveMinuteObservationSubscription = observationService.fiveMinuteObservations.listen((observation) {
      unawaited(_processFiveMinuteObservation(observation, telemetryService, analyticsService, insightService));
    });
  }

  Future<void> _processFiveMinuteObservation(
    core_domain.Observation observation,
    core_domain.TelemetryService telemetryService,
    core_domain.AnalyticsService analyticsService,
    core_domain.InsightService insightService,
  ) async {
    try {
      await analyticsService.add(observation);
    } catch (error, stackTrace) {
      appkit.logDebug(
        '[app_shell] Failed to add analytics observation: $error, '
        'stack trace: $stackTrace',
      );
    }

    try {
      await insightService.onFiveMinuteObservationCompleted(observation);
    } catch (error, stackTrace) {
      appkit.logDebug(
        '[app_shell] Failed to refresh insight service: $error, '
        'stack trace: $stackTrace',
      );
    }

    try {
      final payload = observation.toPayload();
      await telemetryService.add(payload);
    } catch (error, stackTrace) {
      appkit.logDebug(
        '[app_shell] Failed to enqueue telemetry payload: $error, '
        'stack trace: $stackTrace',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocaleDelegates = [
      shared_l10n.Localization.delegate,
      appkit.Localization.delegate,
      vision.Localization.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      flutter_localizations.GlobalWidgetsLocalizations.delegate,
    ];

    // When session starts running, collapse the panel to halfOpen.
    ref.listen<core_domain.AppFlow>(core_domain.appFlowProvider, (previous, next) {
      if (previous is core_domain.OnboardingBegin && next is core_domain.SessionRunning) {
        ref.read(feature_pip.pipProvider.notifier).slideUp(feature_pip.SlidingPanelState.halfOpen);
      }
    });

    ref.listen<core_domain.ObservationState>(core_domain.observationProvider, (previous, next) {
      unawaited(ref.read(core_domain.insightServiceProvider).onObservationChanged());
    });

    ref.listen(core_domain.appProvider, (previous, next) {
      final previousConfig = previous?.asData?.value.uploadConfig;
      final nextConfig = next.asData?.value.uploadConfig;

      if (nextConfig != null && previousConfig != nextConfig) {
        ref.read(core_domain.telemetryServiceProvider).refreshSchedule();
      }
    });

    // Watch lifecycle so the widget tree rebuilds when state changes.
    // ignore: unused_local_variable
    final systemLifecycle = ref.watch(core_domain.systemLifecycleProvider);
    final defaultLocale = widget.locale ?? appkit.localeSystem;

    if (systemLifecycle == core_domain.SystemLifecycle.systemDeviceNotSupported()) {
      return MaterialApp(
        navigatorKey: appkit.navigatorKey,
        debugShowCheckedModeBanner: false,
        locale: defaultLocale,
        localizationsDelegates: appLocaleDelegates,
        supportedLocales: shared_l10n.Localization.supportedLocales,
        localeResolutionCallback: appkit.localeResolutionCallback,
        theme: AppTheme.themeData,
        home: const DeviceNotSupportedScreen(),
      );
    }

    return ToastificationWrapper(
      child: AppTheme(
        child: MaterialApp(
          navigatorKey: appkit.navigatorKey,
          debugShowCheckedModeBanner: false,
          locale: defaultLocale,
          localizationsDelegates: appLocaleDelegates,
          supportedLocales: shared_l10n.Localization.supportedLocales,
          localeResolutionCallback: appkit.localeResolutionCallback,
          theme: AppTheme.themeData,
          initialRoute: '/',
          onGenerateRoute: (routeSettings) {
            return AppRouter.onGenerateRoute(routeSettings, ref, appLocaleDelegates);
          },
        ),
      ),
    );
  }
}
