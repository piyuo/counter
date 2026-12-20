import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/core_runtime.dart' as core_runtime;
import 'package:counter_app/control_panel/insights/insight_display.dart';
import 'package:counter_app/control_panel/utils/video_source_name.dart';
import 'package:feature_pip/feature_pip.dart' as feature_pip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vision/flutter_vision.dart' as vision;
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';
import 'package:universal_platform/universal_platform.dart';

import '../providers/app_version_provider.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(core_domain.appProvider).asData?.value;
    if (appState == null) {
      return const SizedBox.shrink();
    }

    final appVersion = ref.watch(appVersionProvider).asData?.value ?? '';
    final areaState = ref.watch(core_runtime.interestAreaProvider);
    final interestAreaHelpText = areaState.areas.isEmpty
        ? context.l.main_screen_interest_area_empty
        : areaState.areas.length.toString();

    final serverTitle = switch (appState.dataServerSelection) {
      core_domain.DataServerSelection.unspecified => '',
      core_domain.DataServerSelection.noDataServer => '',
      core_domain.DataServerSelection.businessPiyuo => appState.businessPiyuoServer?.projectName ?? '???',
      core_domain.DataServerSelection.businessCustom => appState.businessCustomServer?.projectName ?? '???',
      core_domain.DataServerSelection.personalPiyuo => context.l.main_screen_server_personal,
      core_domain.DataServerSelection.personalCustom => context.l.main_screen_server_personal,
    };

    final serverSubTitle = switch (appState.dataServerSelection) {
      core_domain.DataServerSelection.unspecified => '',
      core_domain.DataServerSelection.noDataServer => context.l.main_screen_server_none,
      core_domain.DataServerSelection.personalPiyuo => appState.personalPiyuoServer?.url ?? '',
      core_domain.DataServerSelection.personalCustom => appState.personalCustomServer?.url ?? '',
      core_domain.DataServerSelection.businessPiyuo => appState.businessPiyuoServer?.assignedName ?? '',
      core_domain.DataServerSelection.businessCustom => appState.businessCustomServer?.assignedName ?? '',
    };

    return feature_pip.PipScaffold(
      builder: (scrollController) {
        return SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 20),
          child: Column(
            children: [
              // Header with app icon, name, and description
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 6, 0, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Image(image: AssetImage('assets/icon/icon.png'), width: 24, height: 24),
                    const SizedBox(width: 8),
                    Text(
                      'Piyuo Counter',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 19),
                    ),
                  ],
                ),
              ),
              InsightDisplay(),
              feature_pip.PipPanel(
                margin: EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        appState.target == core_domain.Target.people ? Icons.directions_walk : Icons.directions_car,
                      ),
                      title: Text(context.l.main_screen_target),
                      trailing: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            appState.target == core_domain.Target.people
                                ? context.l.detection_type_people
                                : context.l.detection_type_vehicle,
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_ios),
                        ],
                      ),
                      onTap: () {
                        ref.push(const core_domain.OpenTarget());
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.video_camera_back),
                      title: Text(context.l.main_screen_video_sources),
                      trailing: Wrap(
                        children: [
                          Text(buildVideoSourceShortName(context, appState.videoSource)),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_ios),
                        ],
                      ),
                      onTap: () {
                        ref.push(const core_domain.OpenVideoSources());
                      },
                    ),
                    // Interest Area ---
                    ListTile(
                      leading: Icon(Icons.crop_square),
                      title: Text(context.l.main_screen_interest_areas),
                      trailing: Wrap(
                        children: [Text(interestAreaHelpText), SizedBox(width: 10), Icon(Icons.arrow_forward_ios)],
                      ),
                      onTap: () {
                        final interestAreaController = ref.read(core_runtime.interestAreaProvider.notifier);
                        final visionState = ref.read(vision.visionProvider);
                        interestAreaController.startEditing(
                          videoWidth: visionState.videoWidth,
                          videoHeight: visionState.videoHeight,
                        );

                        ref.push(const core_domain.OpenInterestAreas());
                      },
                    ),
                    if (appState.hasDataServer)
                      ListTile(
                        leading: Icon(Icons.timelapse),
                        title: Text(context.l.main_screen_upload_logs),
                        trailing: Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          ref.push(const core_domain.OpenUploadLogs());
                        },
                      ),
                    ListTile(
                      leading: Icon(Icons.bar_chart),
                      title: Text(context.l.payloads_screen_title),
                      trailing: Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        ref.push(const core_domain.OpenPayloads());
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text(context.l.main_screen_settings),
                      trailing: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [SizedBox(width: 10), Icon(Icons.arrow_forward_ios)],
                      ),
                      onTap: () {
                        ref.push(const core_domain.OpenSettings());
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.info),
                      title: Text(context.l.main_screen_about),
                      trailing: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [Text(appVersion), SizedBox(width: 10), Icon(Icons.arrow_forward_ios)],
                      ),

                      onTap: () {
                        ref.push(const core_domain.OpenAbout());
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: UniversalPlatform.isMobile ? 60 : 20),
            ],
          ),
        );
      },
    );
  }
}
