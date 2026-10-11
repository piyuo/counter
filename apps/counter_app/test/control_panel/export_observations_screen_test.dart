import 'dart:convert';
import 'dart:typed_data';

import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/control_panel/export_observations_screen.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

void main() {
  late _FilePicker picker;

  setUp(() {
    final previous = FilePickerPlatform.instance;
    picker = _FilePicker();
    FilePickerPlatform.instance = picker;
    addTearDown(() => FilePickerPlatform.instance = previous);
  });

  Future<void> openScreen(WidgetTester tester, _AnalyticsService analytics) async {
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => const ExportObservationsScreen())],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [core_domain.analyticsServiceProvider.overrideWithValue(analytics)],
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('en'),
          localizationsDelegates: Localization.localizationsDelegates,
          supportedLocales: Localization.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the export subtitle', (tester) async {
    await openScreen(tester, _AnalyticsService([]));
    expect(
      find.text('Export raw traffic data for external analysis, custom reports, or use with AI tools.'),
      findsOneWidget,
    );
  });

  testWidgets('both date fields allow today and block later dates', (tester) async {
    await openScreen(tester, _AnalyticsService([]));
    final today = DateUtils.dateOnly(DateTime.now());

    await tester.tap(find.text('From'));
    await tester.pumpAndSettle();
    expect(tester.widget<DatePickerDialog>(find.byType(DatePickerDialog)).lastDate, today);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('To'));
    await tester.pumpAndSettle();
    final picker = tester.widget<DatePickerDialog>(find.byType(DatePickerDialog));
    expect(picker.firstDate, today);
    expect(picker.lastDate, today);
  });

  testWidgets('shows an empty-range message when nothing was saved', (tester) async {
    final analytics = _AnalyticsService([]);
    await openScreen(tester, analytics);
    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();

    final today = DateUtils.dateOnly(DateTime.now());
    expect(analytics.range, (from: today, to: today));
    expect(find.text('No observations found for this date range.'), findsOneWidget);
    expect(picker.fileName, isNull);
  });

  testWidgets('choosing CSV passes the file name and contents to the save dialog', (tester) async {
    final today = DateTime.now();
    picker.destination = Uri.file('/chosen/observations.csv');
    await openScreen(tester, _analyticsWithObservation(today));
    await tester.tap(find.text('JSON'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CSV').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();

    final date = today.toIso8601String().split('T').first;
    expect(picker.fileName, 'observations_${date}_$date.csv');
    expect(picker.mimeType, 'text/csv');
    final csv = utf8.decode(picker.bytes!);
    expect(csv, startsWith('schemaVersion,'));
    expect(csv, contains('\r\n1,'));
    expect(csv, contains('people,minutes5,'));
    expect(picker.extensionFilters, [
      ['csv'],
      ['csv'],
      ['csv'],
    ]);
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNotNull);
  });

  testWidgets('canceling a JSON save returns to the export form', (tester) async {
    await openScreen(tester, _analyticsWithObservation(DateTime.now()));
    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();

    expect(picker.fileName, endsWith('.json'));
    expect(picker.mimeType, 'application/json');
    final document = jsonDecode(utf8.decode(picker.bytes!)) as Map<String, dynamic>;
    expect(document['schemaVersion'], 1);
    final observations = document['observations'] as List<dynamic>;
    expect(observations.single, containsPair('target', 'people'));
    expect(find.text('Could not export observations. Try again.'), findsNothing);
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNotNull);
  });
}

_AnalyticsService _analyticsWithObservation(DateTime date) => _AnalyticsService([
  core_domain.Observation(
    target: core_domain.Target.people,
    year: date.year,
    month: date.month,
    day: date.day,
    hour: 0,
    minute: 0,
    areas: [],
    frameCount: 100,
  ),
]);

class _FilePicker extends FilePickerPlatform {
  Uri? destination;
  String? fileName;
  String? mimeType;
  Uint8List? bytes;
  List<List<String>?>? extensionFilters;

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    String? dialogTitle,
    String? initialDirectory,
    List<String>? allowedExtensions,
    void Function(FilePickerStatus)? onFileSaving,
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    this.fileName = fileName;
    this.mimeType = mimeType;
    this.bytes = bytes;
    extensionFilters = [darwinOptions.saveExtensions, windowsOptions.saveExtensions, linuxOptions.saveExtensions];
    return destination;
  }
}

class _AnalyticsService implements core_domain.AnalyticsService {
  _AnalyticsService(this.observations);

  final List<core_domain.Observation> observations;
  ({DateTime from, DateTime to})? range;

  @override
  Future<List<core_domain.Observation>> getObservationsForDateRange({
    required DateTime from,
    required DateTime to,
  }) async {
    range = (from: from, to: to);
    return observations;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
