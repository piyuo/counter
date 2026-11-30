import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'business_period_format.dart';

const _maxPeriods = 5;

class BusinessPeriodDetailScreen extends ConsumerWidget {
  const BusinessPeriodDetailScreen({this.period, super.key});

  final core_domain.BusinessPeriod? period;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(core_domain.appProvider);

    return appState.when(
      loading: () => feature_pip.PipScaffold(
        builder: (_) => const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) => feature_pip.PipScaffold(
        builder: (_) => Center(child: Text(error.toString())),
      ),
      data: (state) {
        final currentPeriod = period == null
            ? null
            : state.businessPeriods
                      .where((item) => item.id == period!.id)
                      .firstOrNull ??
                  period;
        return _BusinessPeriodForm(
          key: ValueKey(currentPeriod?.id ?? 'new'),
          period: currentPeriod,
          canAdd: state.businessPeriods.length < _maxPeriods,
        );
      },
    );
  }
}

class _BusinessPeriodForm extends ConsumerStatefulWidget {
  const _BusinessPeriodForm({
    required this.period,
    required this.canAdd,
    super.key,
  });

  final core_domain.BusinessPeriod? period;
  final bool canAdd;

  @override
  ConsumerState<_BusinessPeriodForm> createState() =>
      _BusinessPeriodFormState();
}

class _BusinessPeriodFormState extends ConsumerState<_BusinessPeriodForm> {
  late final TextEditingController _nameController;
  late int _startMinute;
  late int _endMinute;

  bool get _isValid =>
      _nameController.text.trim().isNotEmpty && _endMinute > _startMinute;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.period?.name ?? '');
    _startMinute = widget.period?.startMinute ?? 9 * 60;
    _endMinute = widget.period?.endMinute ?? 10 * 60;
    _nameController.addListener(_refresh);
  }

  @override
  void dispose() {
    _nameController
      ..removeListener(_refresh)
      ..dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  Future<void> _pickTime({required bool isStart}) async {
    final minute = isStart ? _startMinute : _endMinute;
    final initialMinute = minute == 1440 ? 23 * 60 + 55 : minute;
    final initialTime = TimeOfDay(
      hour: initialMinute ~/ 60,
      minute: (initialMinute % 60) ~/ 5 * 5,
    );
    final selectedMinute = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        var pickedTime = initialTime;
        var hasPickedTime = false;
        return AlertDialog(
          title: Text(
            MaterialLocalizations.of(dialogContext).timePickerDialHelpText,
          ),
          content: SizedBox(
            height: 216,
            child: CupertinoDatePicker(
              mode: CupertinoDatePickerMode.time,
              initialDateTime: DateTime(
                2000,
                1,
                1,
                initialTime.hour,
                initialTime.minute,
              ),
              minuteInterval: 5,
              use24hFormat: MediaQuery.of(dialogContext).alwaysUse24HourFormat,
              onDateTimeChanged: (dateTime) {
                pickedTime = TimeOfDay.fromDateTime(dateTime);
                hasPickedTime = true;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                MaterialLocalizations.of(dialogContext).cancelButtonLabel,
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(
                dialogContext,
                hasPickedTime ? pickedTime.hour * 60 + pickedTime.minute : null,
              ),
              child: Text(
                MaterialLocalizations.of(dialogContext).okButtonLabel,
              ),
            ),
          ],
        );
      },
    );
    if (selectedMinute == null) return;

    setState(() {
      if (isStart) {
        _startMinute = selectedMinute;
      } else {
        _endMinute = selectedMinute;
      }
    });
  }

  Future<void> _save() async {
    if (!_isValid) return;

    final currentPeriods = ref
        .read(core_domain.appProvider)
        .requireValue
        .businessPeriods;
    if (widget.period == null && currentPeriods.length >= _maxPeriods) return;
    final id = widget.period?.id ?? _nextAvailableId(currentPeriods);
    final updatedPeriod = core_domain.BusinessPeriod(
      id: id,
      name: _nameController.text.trim(),
      startMinute: _startMinute,
      endMinute: _endMinute,
    );
    final updatedPeriods = widget.period == null
        ? [...currentPeriods, updatedPeriod]
        : currentPeriods
              .map((item) => item.id == id ? updatedPeriod : item)
              .toList();

    await ref
        .read(core_domain.appProvider.notifier)
        .saveBusinessPeriods(updatedPeriods);
    if (mounted) context.pop();
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.period!.name),
        content: Text(context.l.business_periods_screen_delete_confirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(MaterialLocalizations.of(context).deleteButtonTooltip),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final currentPeriods = ref
        .read(core_domain.appProvider)
        .requireValue
        .businessPeriods;
    await ref
        .read(core_domain.appProvider.notifier)
        .saveBusinessPeriods(
          currentPeriods.where((item) => item.id != widget.period!.id).toList(),
        );
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.period != null;
    final rangeIsInvalid = _endMinute <= _startMinute;

    return feature_pip.PipScaffold(
      builder: (scrollController) => SingleChildScrollView(
        controller: scrollController,
        padding: const EdgeInsets.symmetric(
          vertical: feature_pip.kScrollContentAppbarPadding,
        ),
        child: Column(
          children: [
            feature_pip.PipHeader(
              icon: Icons.schedule,
              title:
                  widget.period?.name ?? context.l.business_periods_screen_add,
            ),
            feature_pip.PipPanel(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: context.l.business_periods_screen_name,
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.l.business_periods_screen_start_time),
                    trailing: Text(_formatMinute(context, _startMinute)),
                    onTap: () => _pickTime(isStart: true),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.l.business_periods_screen_end_time),
                    trailing: Text(_formatMinute(context, _endMinute)),
                    onTap: () => _pickTime(isStart: false),
                  ),
                  if (rangeIsInvalid)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        context.l.business_periods_screen_invalid_range,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed:
                          _isValid && (widget.period != null || widget.canAdd)
                          ? _save
                          : null,
                      child: Text(
                        MaterialLocalizations.of(context).saveButtonLabel,
                      ),
                    ),
                  ),
                  if (isEditing) ...[
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton.icon(
                        onPressed: _delete,
                        icon: const Icon(Icons.delete_outline),
                        label: Text(
                          MaterialLocalizations.of(context).deleteButtonTooltip,
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

int _nextAvailableId(List<core_domain.BusinessPeriod> periods) {
  final usedIds = periods.map((period) => period.id).toSet();
  var id = 0;
  while (usedIds.contains(id)) {
    id++;
  }
  return id;
}

String _formatMinute(BuildContext context, int minute) =>
    formatBusinessPeriodMinute(context, minute);
