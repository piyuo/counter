// TOC:
// - RecentScreen: grouped telemetry payload history by date -> hour with selection + resend

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/widgets/payloads_screen_helper.dart';
import 'package:counter_app/control_panel/widgets/selection_checkbox.dart';
import 'package:counter_app/providers/recent_payloads_provider.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:shared_l10n/shared_l10n.dart';

class PayloadsRecentScreen extends ConsumerStatefulWidget {
  const PayloadsRecentScreen({super.key});

  @override
  ConsumerState<PayloadsRecentScreen> createState() => _RecentScreenState();
}

class _RecentScreenState extends ConsumerState<PayloadsRecentScreen> {
  final Set<core_domain.DeliveryDateKey> _selectedDays = <core_domain.DeliveryDateKey>{};
  final Set<core_domain.DeliveryHourKey> _selectedHours = <core_domain.DeliveryHourKey>{};
  bool _isResending = false;

  Widget _buildDayCheckbox(core_domain.DeliveryDateGroup dateGroup) {
    return SelectionCheckbox(
      value: _dayCheckboxValue(dateGroup),
      tristate: true,
      onChanged: (value) => _toggleDaySelection(dateGroup, value == true),
    );
  }

  Widget _buildHourCheckbox(core_domain.DeliveryHourGroup hourGroup) {
    return SelectionCheckbox(
      value: _isHourSelected(hourGroup),
      onChanged: (value) => _toggleHourSelection(hourGroup, value == true),
    );
  }

  bool _isDaySelected(core_domain.DeliveryDateGroup day) => _selectedDays.contains(day.dateKey);

  bool _isHourSelected(core_domain.DeliveryHourGroup hour) => _selectedHours.contains(hour.hourKey);

  bool? _dayCheckboxValue(core_domain.DeliveryDateGroup dateGroup) {
    final daySelected = _isDaySelected(dateGroup);
    if (daySelected) return true;
    final anyHourSelected = dateGroup.hours.any(_isHourSelected);
    return anyHourSelected ? null : false;
  }

  void _toggleDaySelection(core_domain.DeliveryDateGroup dateGroup, bool selected) {
    setState(() {
      final dayKey = dateGroup.dateKey;
      if (selected) {
        _selectedDays.add(dayKey);
      } else {
        _selectedDays.remove(dayKey);
      }
    });
  }

  void _toggleHourSelection(core_domain.DeliveryHourGroup hourGroup, bool selected) {
    setState(() {
      if (selected) {
        _selectedHours.add(hourGroup.hourKey);
      } else {
        _selectedHours.remove(hourGroup.hourKey);
      }
    });
  }

  int _selectionCount(List<core_domain.DeliveryDateGroup> dateGroups) {
    var count = 0;
    for (final day in dateGroups) {
      if (_isDaySelected(day)) {
        count += day.hours.length;
        continue;
      }
      count += day.hours.where(_isHourSelected).length;
    }
    return count;
  }

  Future<void> _resendSelection(List<core_domain.DeliveryDateGroup> dateGroups) async {
    final selectedPayloads = core_domain.collectSelectedPayloads(
      dateGroups,
      isDaySelected: _isDaySelected,
      isHourSelected: _isHourSelected,
    );

    setState(() {
      _isResending = true;
    });

    try {
      final resent = await resendQueuedObservations(
        context: context,
        telemetryService: ref.read(core_domain.telemetryServiceProvider),
        observations: selectedPayloads,
        emptySelectionMessage: context.l.payloads_screen_select_first,
      );
      if (!mounted || !resent) return;

      setState(() {
        _selectedDays.clear();
        _selectedHours.clear();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = ref.watch(core_domain.appProvider).asData?.value;
    if (appState == null) {
      return const SizedBox.shrink();
    }
    final payloadsAsync = ref.watch(recentPayloadsProvider);
    final dateGroups = payloadsAsync.maybeWhen(
      data: core_domain.groupByDeliveryDate,
      orElse: () => const <core_domain.DeliveryDateGroup>[],
    );
    final locale = Localizations.localeOf(context).toString();
    final dayFmt = DateFormat.yMMMMd(locale);
    final hourFmt = DateFormat.jm(locale);
    final selectedGroupCount = _selectionCount(dateGroups);

    return feature_pip.PipScaffold(
      action: appState.isLocalDeviceOnly
          ? null
          : feature_pip.PipActionButton(
              label: context.l.payloads_screen_resend,
              onPressed: (_isResending || dateGroups.isEmpty || selectedGroupCount == 0)
                  ? null
                  : () => _resendSelection(dateGroups),
            ),
      builder: (scrollController) => payloadsAsync.when(
        loading: () => const Center(child: GlassProgressIndicator.circular(strokeWidth: 2.5, color: Colors.white)),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('${context.l.payloads_screen_failed_load} $error', textAlign: TextAlign.center),
          ),
        ),
        data: (payloads) {
          final dateGroups = core_domain.groupByDeliveryDate(payloads);
          if (dateGroups.isEmpty) {
            return Center(child: Text(context.l.payloads_screen_no_payloads));
          }

          return SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(vertical: feature_pip.kScrollContentAppbarPadding),
            child: Column(
              children: [
                feature_pip.PipHeader(
                  icon: Icons.bar_chart,
                  title: context.l.payloads_screen_title,
                  subtitle: context.l.payloads_screen_subtitle,
                ),
                for (var i = 0; i < dateGroups.length; i++) ...[
                  feature_pip.PipPanel(
                    child: ExpansionTile(
                      iconColor: Colors.white70,
                      collapsedIconColor: Colors.white70,
                      maintainState: true,
                      initiallyExpanded: i == 0,
                      leading: _buildDayCheckbox(dateGroups[i]),
                      title: Text(dayFmt.format(dateGroups[i].datetime)),
                      subtitle: Text(dayDeliveryStatusDescription(context, dateGroups[i])),
                      children: [
                        for (final hourGroup in dateGroups[i].hours)
                          ListTile(
                            contentPadding: const EdgeInsets.only(left: 42, right: 16),
                            leading: _buildHourCheckbox(hourGroup),
                            title: Text(hourFmt.format(hourGroup.datetime)),
                            subtitle: Text(hourDeliveryStatusDescription(context, hourGroup)),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () {
                              ref.push(
                                core_domain.OpenPayloadsHour(
                                  year: hourGroup.year,
                                  month: hourGroup.month,
                                  day: hourGroup.day,
                                  hour: hourGroup.hour,
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
