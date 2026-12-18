import 'package:material_ui/material_ui.dart';

import 'onboarding_intro_page.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const OnboardingIntroPage(pageIndex: 0);
  }
}
