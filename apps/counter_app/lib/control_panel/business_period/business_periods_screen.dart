import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_l10n/shared_l10n.dart';

import '../../router/business_period_routes.dart';
import '../business_period_format.dart';

class BusinessPeriodsScreen extends ConsumerWidget {
  const BusinessPeriodsScreen({super.key});

  static const _maxPeriods = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(core_domain.appProvider);

    return feature_pip.PipScaffold(
      builder: (scrollController) => appState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text(error.toString())),
        data: (state) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.symmetric(vertical: feature_pip.kScrollContentAppbarPadding),
          child: Column(
            children: [
              feature_pip.PipHeader(icon: Icons.schedule, title: context.l.business_periods_screen_title),
              feature_pip.PipPanel(
                child: Column(
                  children: [
                    if (state.businessPeriods.isEmpty)
                      Padding(padding: const EdgeInsets.all(16), child: Text(context.l.business_periods_screen_empty)),
                    for (final period in state.businessPeriods) ...[
                      ListTile(
                        title: Text(period.name),
                        subtitle: Text(businessPeriodTimeRange(context, period)),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => GoRouter.of(context).push(BusinessPeriodRoutes.detail, extra: period),
                      ),
                      if (period != state.businessPeriods.last) const Divider(height: 1),
                    ],
                    ListTile(
                      leading: const Icon(Icons.add),
                      title: Text(context.l.business_periods_screen_add),
                      trailing: Text('${state.businessPeriods.length} / $_maxPeriods'),
                      enabled: state.businessPeriods.length < _maxPeriods,
                      onTap: state.businessPeriods.length < _maxPeriods
                          ? () => GoRouter.of(context).push(BusinessPeriodRoutes.detail)
                          : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
