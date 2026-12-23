import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/insights/details/equation.dart';
import 'package:counter_app/control_panel/utils/dashboard_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_l10n/generated/localization_de.dart';
import 'package:shared_l10n/shared_l10n.dart';

class _GermanLocalizationDelegate extends LocalizationsDelegate<Localization> {
  const _GermanLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'de';

  @override
  Future<Localization> load(Locale locale) =>
      SynchronousFuture(LocalizationDe());

  @override
  bool shouldReload(_GermanLocalizationDelegate old) => false;
}

Widget _equationApp({
  required int coveredSeconds,
  Locale locale = const Locale('en'),
  core_domain.DashboardMetric metric = core_domain.DashboardMetric.appear,
  List<core_domain.AreaActivity>? samples,
}) => MaterialApp(
  locale: locale,
  localizationsDelegates: locale.languageCode == 'de'
      ? [
          const _GermanLocalizationDelegate(),
          ...Localization.localizationsDelegates.skip(1),
        ]
      : Localization.localizationsDelegates,
  supportedLocales: Localization.supportedLocales,
  home: Scaffold(
    body: Equation(
      breakdown: getDashboardMetricBreakdown(
        [
          for (final (index, area)
              in (samples ??
                      const [
                        core_domain.AreaActivity(
                          areaId: 0,
                          areaName: 'Global',
                          appear: 6,
                        ),
                      ])
                  .indexed)
            core_domain.Observation(
              target: core_domain.Target.people,
              year: 2026,
              month: 1,
              day: 1,
              hour: 10,
              minute: index * 5,
              coveredSeconds: coveredSeconds,
              areas: [area],
              frameCount: 0,
            ),
        ],
        0,
        metric,
      ),
      metric: metric,
      detectionType: core_domain.Target.people,
    ),
  ),
);

void main() {
  testWidgets('shows the hourly rate from count and observed time', (
    tester,
  ) async {
    await tester.pumpWidget(_equationApp(coveredSeconds: 1800));
    await tester.pumpAndSettle();
    expect(find.textContaining('= 12 /hr'), findsOneWidget);
  });

  testWidgets('shows the localized no-observations message without coverage', (
    tester,
  ) async {
    await tester.pumpWidget(
      _equationApp(coveredSeconds: 0, locale: const Locale('de')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Keine Beobachtungen'), findsOneWidget);
  });

  testWidgets('shows completed dwell seconds divided by completed visits', (
    tester,
  ) async {
    await tester.pumpWidget(
      _equationApp(
        coveredSeconds: 300,
        metric: core_domain.DashboardMetric.dwellTimeMean,
        samples: const [
          core_domain.AreaActivity(
            areaId: 0,
            areaName: 'Global',
            dwellSumSeconds: 120,
            dwellSampleCount: 1,
          ),
          core_domain.AreaActivity(
            areaId: 0,
            areaName: 'Global',
            dwellSumSeconds: 180,
            dwellSampleCount: 3,
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('300s ÷ 4 = 1m 15s'), findsOneWidget);
    expect(find.textContaining('seconds per hour'), findsNothing);
  });

  testWidgets(
    'shows occupancy mean from frame samples and peak from sampled values',
    (tester) async {
      const samples = [
        core_domain.AreaActivity(
          areaId: 0,
          areaName: 'Global',
          occupancySampleCount: 1,
          occupancySum: 5,
          occupancyMax: 5,
        ),
        core_domain.AreaActivity(
          areaId: 0,
          areaName: 'Global',
          occupancySampleCount: 3,
          occupancySum: 3,
          occupancyMax: 1,
        ),
        core_domain.AreaActivity(
          areaId: 0,
          areaName: 'Global',
          occupancyMax: 99,
        ),
      ];
      await tester.pumpWidget(
        _equationApp(
          coveredSeconds: 300,
          metric: core_domain.DashboardMetric.occupancyMean,
          samples: samples,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('8 ÷ 4 = 2 People'), findsOneWidget);

      await tester.pumpWidget(
        _equationApp(
          coveredSeconds: 300,
          metric: core_domain.DashboardMetric.occupancyMax,
          samples: samples,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('5 People'), findsOneWidget);
      expect(find.textContaining('÷'), findsNothing);
    },
  );

  testWidgets(
    'shows no data for a covered dwell metric without completed visits',
    (tester) async {
      await tester.pumpWidget(
        _equationApp(
          coveredSeconds: 300,
          metric: core_domain.DashboardMetric.dwellTimeMax,
          samples: const [
            core_domain.AreaActivity(areaId: 0, areaName: 'Global'),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('No data'), findsOneWidget);
      expect(find.text('0s'), findsNothing);
    },
  );
}
