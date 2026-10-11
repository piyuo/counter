// Module: cta_screen.dart
// Description: Decision CTA screen
//
// Sections:
//   - CTAScreen widget
import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'widgets/onboarding_scaffold.dart';

class CTAScreen extends ConsumerStatefulWidget {
  const CTAScreen({super.key});

  @override
  ConsumerState<CTAScreen> createState() => _CTAScreenState();
}

class _CTAScreenState extends ConsumerState<CTAScreen> {
  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: context.l.onboarding_cta_title,
      nextButtonAction: NextButtonAction.none,
      showAppBar: false,
      builder: (context) => [
        Text(
          context.l.cta_screen_destination_intro,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        const SizedBox(height: 20.0),
        _DestinationTile(
          title: context.l.cta_screen_local,
          body: context.l.cta_screen_local_destination_help,
          icon: Icons.phone_android,
          onTap: () => ref.go(const core_domain.OpenOnboardingLocal()),
        ),
        const SizedBox(height: 12.0),
        _DestinationTile(
          title: context.l.cta_screen_custom_destination,
          body: context.l.cta_screen_custom_destination_help,
          icon: Icons.dns_outlined,
          onTap: () => core_domain.isFlagSubscriptionEnabled
              ? ref.go(const core_domain.OpenOnboardingSubscription())
              : ref.go(const core_domain.OpenOnboardingPersonalCustom()),
        ),
        const SizedBox(height: 16.0),
        Text(
          context.l.cta_screen_settings_reminder,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 8.0),
        Text(
          context.l.cta_screen_footer,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}

class _DestinationTile extends StatelessWidget {
  const _DestinationTile({required this.title, required this.body, required this.icon, required this.onTap});

  final String title;
  final String body;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.brightness == Brightness.light
        ? Colors.white
        : theme.colorScheme.surface.withValues(alpha: 0.9);

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: theme.colorScheme.primary, size: 24),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(body, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.arrow_forward_ios, color: theme.colorScheme.onSurfaceVariant, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
