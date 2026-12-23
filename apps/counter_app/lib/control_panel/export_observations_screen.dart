import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_appkit/flutter_appkit.dart' as appkit;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'observation_export_format.dart';

class ExportObservationsScreen extends ConsumerStatefulWidget {
  const ExportObservationsScreen({super.key});

  @override
  ConsumerState<ExportObservationsScreen> createState() => _ExportObservationsScreenState();
}

class _ExportObservationsScreenState extends ConsumerState<ExportObservationsScreen> {
  late DateTime _from;
  late DateTime _to;
  var _format = ObservationExportFormat.json;
  var _exporting = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    _from = _to = DateUtils.dateOnly(DateTime.now());
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final firstDate = isFrom || _from.isAfter(today) ? DateTime(1000) : _from;
    final lastDate = isFrom && _to.isBefore(today) ? _to : today;
    final current = isFrom ? _from : _to;
    final date = await showDatePicker(
      context: context,
      helpText: isFrom ? context.l.export_observations_from : context.l.export_observations_to,
      initialDate: current.isAfter(lastDate) ? lastDate : current,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (date == null || !mounted) return;
    setState(() {
      if (isFrom) {
        _from = date;
      } else {
        _to = date;
      }
      _message = null;
    });
  }

  Future<void> _export() async {
    if (_exporting) return;
    final format = _format;
    setState(() {
      _exporting = true;
      _message = null;
    });
    try {
      final observations = await ref
          .read(core_domain.analyticsServiceProvider)
          .getObservationsForDateRange(from: _from, to: _to);
      if (!mounted) return;
      if (observations.isEmpty) {
        setState(() => _message = context.l.export_observations_empty);
        return;
      }

      final from = _from.toIso8601String().split('T').first;
      final to = _to.toIso8601String().split('T').first;
      final extensions = [format.name];
      await FilePicker.saveFile(
        dialogTitle: context.l.export_observations_title,
        fileName: 'observations_${from}_$to.${format.name}',
        bytes: format.encode(observations),
        mimeType: format.mimeType,
        darwinOptions: DarwinOptions(saveExtensions: extensions),
        windowsOptions: WindowsOptions(saveExtensions: extensions),
        linuxOptions: LinuxOptions(saveExtensions: extensions),
      );
    } catch (error) {
      appkit.logDebug('[ExportObservationsScreen] Export failed: $error');
      if (mounted) setState(() => _message = context.l.export_observations_failed);
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.l;
    final dates = MaterialLocalizations.of(context);
    return feature_pip.PipScaffold(
      builder: (scrollController) => ListView(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(vertical: feature_pip.kScrollContentAppbarPadding),
        children: [
          feature_pip.PipHeader(
            icon: Icons.save_alt,
            title: strings.export_observations_title,
            subtitle: strings.export_observations_subtitle,
          ),
          feature_pip.PipPanel(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(strings.export_observations_from),
                  subtitle: Text(dates.formatCompactDate(_from)),
                  enabled: !_exporting,
                  onTap: _exporting ? null : () => _pickDate(isFrom: true),
                ),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(strings.export_observations_to),
                  subtitle: Text(dates.formatCompactDate(_to)),
                  enabled: !_exporting,
                  onTap: _exporting ? null : () => _pickDate(isFrom: false),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: DropdownButtonFormField<ObservationExportFormat>(
                    decoration: InputDecoration(labelText: strings.export_observations_format),
                    initialValue: _format,
                    items: [
                      for (final format in ObservationExportFormat.values)
                        DropdownMenuItem(value: format, child: Text(format.name.toUpperCase())),
                    ],
                    onChanged: _exporting
                        ? null
                        : (format) {
                            if (format == null) return;
                            setState(() {
                              _format = format;
                              _message = null;
                            });
                          },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton.icon(
                  onPressed: _exporting ? null : _export,
                  icon: _exporting
                      ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.save_alt),
                  label: Text(strings.export_observations_action),
                ),
                if (_message case final message?)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Semantics(liveRegion: true, child: Text(message)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
