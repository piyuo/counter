import 'package:counter_app/onboarding/onboarding_intro_content.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  testWidgets('four localized intro pages reference loadable illustrations in order', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: Localization.localizationsDelegates,
        supportedLocales: Localization.supportedLocales,
        home: const SizedBox.shrink(),
      ),
    );
    await tester.pumpAndSettle();
    final pages = onboardingIntroContents(tester.element(find.byType(SizedBox)));

    expect(pages, hasLength(4));
    expect(pages.map((page) => page.title), [
      'Real-Time Traffic Insights',
      'More Than Just Counting',
      'Powered by On-Device AI',
      'Go Beyond Your Device',
    ]);
    expect(pages.map((page) => page.additionalMessage), [null, null, 'Free to use. No account required.', null]);

    for (final page in pages) {
      expect(page.description, isNotEmpty);
      expect((await rootBundle.load(page.imagePath)).lengthInBytes, greaterThan(0));
    }

    expect(pages.map((page) => page.route.path), [
      '/onboarding',
      '/onboarding/intro_privacy',
      '/onboarding/intro_privacy/intro_collect',
      '/onboarding/intro_privacy/intro_collect/intro_explore',
    ]);
  });
}
