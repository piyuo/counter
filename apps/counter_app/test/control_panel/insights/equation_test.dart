import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/insights/details/equation.dart';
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
      amount: 6,
      coveredSeconds: coveredSeconds,
      metric: core_domain.DashboardMetric.appear,
      detectionType: core_domain.DetectionType.people,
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
}
