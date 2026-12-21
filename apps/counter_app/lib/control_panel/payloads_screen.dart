import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/utils/telemetry_error_code_helper.dart';
import 'package:counter_app/control_panel/utils/upload_time.dart';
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

  List<core_domain.QueuedObservation> _payloadsForDate(core_domain.DeliveryDateGroup dateGroup) {
    return dateGroup.hours.expand((hour) => hour.payloads).toList(growable: false);
  }

  int _selectionCount(List<core_domain.DeliveryDateGroup> dateGroups) {
    return dateGroups
        .expand(_payloadsForDate)
        .where((observation) => _selectedPayloadIds.contains(observation.observation.id))
        .length;
  }

  Future<void> _resendSelection(List<core_domain.DeliveryDateGroup> dateGroups) async {
    final selectedPayloads = dateGroups
        .expand(_payloadsForDate)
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
    final hourFmt = DateFormat('HH:mm', locale);
    final selectedGroupCount = _selectionCount(dateGroups);
    final showUploadStatus = appState.hasDataServerSelectionMade && appState.hasDataServer;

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
          if (dateGroups.isEmpty && !showUploadStatus) {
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
                if (showUploadStatus) _PayloadUploadStatus(dataServer: appState.currentDataServer),
                if (dateGroups.isEmpty)
                  Padding(padding: const EdgeInsets.all(16), child: Text(context.l.payloads_screen_no_payloads)),
                for (var i = 0; i < dateGroups.length; i++) ...[
                  feature_pip.PipPanel(
                    child: ExpansionTile(
                      controlAffinity: ListTileControlAffinity.leading,
                      iconColor: Colors.white70,
                      collapsedIconColor: Colors.white70,
                      maintainState: true,
                      initiallyExpanded: i == 0,
                      title: Row(
                        children: [
                          SelectionCheckbox(
                            value: _checkboxValue(_payloadsForDate(dateGroups[i])),
                            tristate: true,
                            onChanged: (value) => _togglePayloads(_payloadsForDate(dateGroups[i]), value == true),
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(dayFmt.format(dateGroups[i].datetime))),
                        ],
                      ),
                      subtitle: Text(dayDeliveryStatusDescription(context, dateGroups[i])),
                      children: _payloadRows(_payloadsForDate(dateGroups[i]), hourFmt),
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

  List<Widget> _payloadRows(List<core_domain.QueuedObservation> payloads, DateFormat timeFmt) {
    final sortedPayloads = [...payloads]
      ..sort((a, b) => a.observation.businessDateTime.compareTo(b.observation.businessDateTime));
    return [
      for (var payloadIndex = 0; payloadIndex < sortedPayloads.length; payloadIndex++) ...[
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          title: Row(
            children: [
              const SizedBox(width: 40),
              SelectionCheckbox(
                value: _selectedPayloadIds.contains(sortedPayloads[payloadIndex].observation.id),
                onChanged: (value) => _togglePayloads([sortedPayloads[payloadIndex]], value == true),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(formatObservationWindow(sortedPayloads[payloadIndex].observation, timeFmt))),
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (sortedPayloads[payloadIndex].isUploaded) ...[const Icon(Icons.check), const SizedBox(width: 8)],
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
          onTap: () {
            ref.push(core_domain.OpenPayloadDetail(payloadId: sortedPayloads[payloadIndex].observation.id.toString()));
          },
        ),
        if (payloadIndex < sortedPayloads.length - 1) const Divider(height: 1),
      ],
    ];
  }
}

class _PayloadUploadStatus extends ConsumerWidget {
  const _PayloadUploadStatus({required this.dataServer});

  final core_domain.DataServer? dataServer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final latestUpload = ref.watch(latestUploadLogProvider);
    final nextUploadTime = ref.watch(core_domain.telemetryServiceProvider).nextUploadTimeListenable;
    final server = dataServer;
    final remoteUrl = server == null ? null : core_domain.getUrlFromDataServer(server)?.trim();
    final title = switch (latestUpload) {
      AsyncData(value: final log?) => [
        context.l.main_screen_latest_upload,
        formatUploadTime(context, log.datetime, showDate: !DateUtils.isSameDay(log.datetime.toLocal(), DateTime.now())),
        log.success ? context.l.upload_screen_success : context.l.upload_screen_failed,
      ].join(' · '),
      AsyncData(value: null) => context.l.upload_screen_no_logs,
      AsyncError() => context.l.upload_screen_load_error,
      _ => context.l.main_screen_latest_upload,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text(title),
            if (remoteUrl != null && remoteUrl.isNotEmpty) Text(remoteUrl),
            if (latestUpload case AsyncData(value: final log?) when !log.success)
              Text(localizedUploadFailure(context, log.error)),
            ValueListenableBuilder<DateTime?>(
              valueListenable: nextUploadTime,
              builder: (context, nextUpload, child) => Text(nextUploadLabel(context, nextUpload)),
            ),
          ],
        ),
      ),
    );
  }
}
