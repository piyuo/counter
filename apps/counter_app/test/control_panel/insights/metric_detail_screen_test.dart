import 'package:core_domain/core_domain.dart';
import 'package:counter_app/control_panel/insights/details/breakdown_row.dart';
import 'package:counter_app/control_panel/insights/details/metric_detail_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  for (final (metric, areaId, expected) in [
    (DashboardMetric.dwellTimeMean, 0, '1m 15s'),
    (DashboardMetric.dwellTimeMax, 0, '2m'),
    (DashboardMetric.dwellTimeMean, 1, '-'),
  ]) {
    testWidgets('renders the saved ${metric.name} total for area $areaId as $expected', (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => MetricDetailScreen(areaId: areaId, metric: metric),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appProvider.overrideWith(_AppNotifier.new),
            insightServiceProvider.overrideWithValue(_SavedInsightService()),
            insightStateProvider.overrideWithValue(const InsightState(businessDate: '2026-01-01')),
            dashboardServiceProvider.overrideWithValue(_EmptyDashboardService()),
            dashboardStateProvider.overrideWithValue(const DashboardState(areas: [])),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            locale: const Locale('en'),
            localizationsDelegates: Localization.localizationsDelegates,
            supportedLocales: Localization.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final total = find.widgetWithText(BreakdownRow, 'Total');
      expect(total, findsOneWidget);
      await tester.ensureVisible(total);
      await tester.pumpAndSettle();
      expect(find.descendant(of: total, matching: find.text(expected)), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
}

class _AppNotifier extends AppNotifier {
  @override
  Future<AppState> build() async => const AppState(businessPeriods: []);
}

class _SavedInsightService extends Fake implements InsightService {
  @override
  Future<ObservationSeries> getObservationsFromToday() async => ObservationSeries.fromObservations([
    const Observation(
      target: Target.people,
      year: 2026,
      month: 1,
      day: 1,
      hour: 10,
      minute: 0,
      coveredSeconds: 300,
      frameCount: 1,
      areas: [
        AreaActivity(
          areaId: 0,
          areaName: 'Global',
          dwellSampleCount: 2,
          dwellSumSeconds: 150,
          dwellMaxSeconds: 120,
          dwellHistogram: [0, 0, 1, 1, 0, 0, 0, 0],
        ),
        AreaActivity(areaId: 1, areaName: 'Entrance'),
      ],
    ),
  ]);
}

class _EmptyDashboardService implements DashboardService {
  @override
  DashboardCardData? findCard(int areaId, DashboardMetric metric) => null;
}
