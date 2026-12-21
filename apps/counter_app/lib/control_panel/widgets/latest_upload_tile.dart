import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/utils/upload_time.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

final _latestUploadLogProvider = StreamProvider.autoDispose<core_domain.UploadLogList?>(
  (ref) => ref.watch(core_domain.telemetryQueueProvider).watchLatestUploadLog(),
);

class LatestUploadTile extends ConsumerWidget {
  const LatestUploadTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final latestUpload = ref.watch(_latestUploadLogProvider);
    final nextUploadTime = ref.watch(core_domain.telemetryServiceProvider).nextUploadTimeListenable;
    final log = latestUpload.asData?.value;

    final title = switch (latestUpload) {
      AsyncData(value: final log?) =>
        '${context.l.main_screen_latest_upload} · '
            '${formatUploadTime(context, log.datetime, showDate: !DateUtils.isSameDay(log.datetime, DateTime.now()))}',
      AsyncData(value: null) => context.l.upload_screen_no_logs,
      AsyncError() => context.l.upload_screen_load_error,
      _ => context.l.main_screen_latest_upload,
    };

    return ListTile(
      leading: switch (log?.success) {
        true => Icon(Icons.check_circle, color: Colors.green, semanticLabel: context.l.upload_screen_success),
        false => Icon(Icons.error_outline, color: Colors.red, semanticLabel: context.l.upload_screen_failed),
        null => const Icon(Icons.timelapse),
      },
      title: Text(title),
      subtitle: ValueListenableBuilder<DateTime?>(
        valueListenable: nextUploadTime,
        builder: (context, nextUpload, child) => Text(nextUploadLabel(context, nextUpload)),
      ),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () => ref.push(const core_domain.OpenPayloads()),
    );
  }
}
