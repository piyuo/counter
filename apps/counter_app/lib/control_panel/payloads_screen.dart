import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/widgets/payloads_screen_helper.dart';
import 'package:counter_app/control_panel/widgets/selection_checkbox.dart';
import 'package:counter_app/providers/payloads_provider.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

class PayloadsScreen extends ConsumerStatefulWidget {
  const PayloadsScreen({super.key});

  @override
  ConsumerState<PayloadsScreen> createState() => _PayloadsScreenState();
}

class _PayloadsScreenState extends ConsumerState<PayloadsScreen> {
  final Set<int> _selectedPayloadIds = <int>{};
  bool _isResending = false;

  bool? _checkboxValue(Iterable<core_domain.QueuedObservation> observations) {
    var selectedCount = 0;
    var totalCount = 0;
    for (final observation in observations) {
      totalCount++;
      if (_selectedPayloadIds.contains(observation.observation.id)) {
        selectedCount++;
      }
    }
    if (selectedCount == 0) return false;
    if (selectedCount == totalCount) return true;
    return null;
  }

  void _togglePayloads(Iterable<core_domain.QueuedObservation> observations, bool selected) {
    setState(() {
      for (final observation in observations) {
        if (selected) {
          _selectedPayloadIds.add(observation.observation.id);
        } else {
          _selectedPayloadIds.remove(observation.observation.id);
        }
      }
    });
  }

  int _selectionCount(List<core_domain.DeliveryDateGroup> dateGroups) {
    return dateGroups
        .expand((day) => day.hours)
        .expand((hour) => hour.payloads)
        .where((observation) => _selectedPayloadIds.contains(observation.observation.id))
        .length;
  }

  Future<void> _resendSelection(List<core_domain.DeliveryDateGroup> dateGroups) async {
    final selectedPayloads = dateGroups
        .expand((day) => day.hours)
        .expand((hour) => hour.payloads)
        .where((observation) => _selectedPayloadIds.contains(observation.observation.id))
        .toList(growable: false);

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
        _selectedPayloadIds.clear();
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
    final payloadsAsync = ref.watch(payloadsProvider);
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
                      leading: SelectionCheckbox(
                        value: _checkboxValue(dateGroups[i].hours.expand((hour) => hour.payloads)),
                        tristate: true,
                        onChanged: (value) =>
                            _togglePayloads(dateGroups[i].hours.expand((hour) => hour.payloads), value == true),
                      ),
                      title: Text(dayFmt.format(dateGroups[i].datetime)),
                      subtitle: Text(dayDeliveryStatusDescription(context, dateGroups[i])),
                      children: [
                        for (var hourIndex = 0; hourIndex < dateGroups[i].hours.length; hourIndex++)
                          Builder(
                            builder: (context) {
                              final hourGroup = dateGroups[i].hours[hourIndex];
                              return ExpansionTile(
                                tilePadding: const EdgeInsets.only(left: 42, right: 16),
                                iconColor: Colors.white70,
                                collapsedIconColor: Colors.white70,
                                maintainState: true,
                                initiallyExpanded: i == 0 && hourIndex == 0,
                                leading: SelectionCheckbox(
                                  value: _checkboxValue(hourGroup.payloads),
                                  tristate: true,
                                  onChanged: (value) => _togglePayloads(hourGroup.payloads, value == true),
                                ),
                                title: Text(hourFmt.format(hourGroup.datetime)),
                                subtitle: Text(hourDeliveryStatusDescription(context, hourGroup)),
                                children: [
                                  for (
                                    var payloadIndex = 0;
                                    payloadIndex < hourGroup.payloads.length;
                                    payloadIndex++
                                  ) ...[
                                    ListTile(
                                      contentPadding: const EdgeInsets.only(left: 64, right: 16),
                                      leading: SelectionCheckbox(
                                        value: _selectedPayloadIds.contains(
                                          hourGroup.payloads[payloadIndex].observation.id,
                                        ),
                                        onChanged: (value) =>
                                            _togglePayloads([hourGroup.payloads[payloadIndex]], value == true),
                                      ),
                                      title: Text(
                                        formatObservationWindow(hourGroup.payloads[payloadIndex].observation, hourFmt),
                                      ),
                                      subtitle: Text(
                                        payloadDeliveryStatusDescription(
                                          context,
                                          hourGroup.payloads[payloadIndex],
                                          hourFmt,
                                        ),
                                      ),
                                      trailing: const Icon(Icons.arrow_forward_ios),
                                      onTap: () {
                                        ref.push(
                                          core_domain.OpenPayloadDetail(
                                            payloadId: hourGroup.payloads[payloadIndex].observation.id.toString(),
                                          ),
                                        );
                                      },
                                    ),
                                    if (payloadIndex < hourGroup.payloads.length - 1) const Divider(height: 1),
                                  ],
                                ],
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
