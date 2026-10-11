import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/onboarding/widgets/onboarding_scaffold.dart';
import 'package:counter_app/onboarding/widgets/onboarding_util.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'onboarding_intro_content.dart';

class OnboardingIntroPage extends ConsumerWidget {
  const OnboardingIntroPage({required this.pageIndex, super.key});

  final int pageIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pages = onboardingIntroContents(context);
    final page = pages[pageIndex];
    final additionalMessage = page.additionalMessage;

    return OnboardingScaffold(
      title: page.title,
      showSkipIntro: true,
      pageIndex: pageIndex,
      pageCount: pages.length,
      onPageSelected: (index) => ref.go(pages[index].route),
      onNextButtonPressed: () {
        if (pageIndex == pages.length - 1) {
          goToCameraTestOrAction(ref);
        } else {
          ref.push(pages[pageIndex + 1].route);
        }
      },
      builder: (context) => [
        Text(
          page.description.replaceAll('\\n', '\n'),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        if (additionalMessage != null) ...[
          const SizedBox(height: 8),
          Text(
            additionalMessage,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
        const SizedBox(height: 8),
        onboardingImage(context, page.imagePath),
      ],
    );
  }
}
