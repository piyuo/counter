import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

typedef OnboardingIntroContent = ({
  String title,
  String description,
  String? additionalMessage,
  String imagePath,
  core_domain.NavigationEvent route,
});

List<OnboardingIntroContent> onboardingIntroContents(BuildContext context) => [
  (
    title: context.l.onboarding_intro_title1,
    description: context.l.onboarding_intro_text1,
    additionalMessage: null,
    imagePath: 'assets/images/onboarding_1.png',
    route: const core_domain.OpenOnboarding(),
  ),
  (
    title: context.l.onboarding_intro_title2,
    description: context.l.onboarding_intro_text2,
    additionalMessage: null,
    imagePath: 'assets/images/onboarding_2.png',
    route: const core_domain.OpenOnboarding1(),
  ),
  (
    title: context.l.onboarding_intro_title3,
    description: context.l.onboarding_intro_text3,
    additionalMessage: context.l.onboarding_free_no_account,
    imagePath: 'assets/images/onboarding_3.png',
    route: const core_domain.OpenOnboarding2(),
  ),
  (
    title: context.l.onboarding_intro_title4,
    description: context.l.onboarding_intro_text4,
    additionalMessage: null,
    imagePath: 'assets/images/onboarding_4.png',
    route: const core_domain.OpenOnboarding3(),
  ),
];
