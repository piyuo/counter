#!/usr/bin/env dart

// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';

/// Script to convert l10n.csv to ARB files
///
/// Usage: dart build_translation.dart [csv_file_path] [output_directory]
///
/// Default:
/// - csv_file_path: ../lib/l10n/l10n.csv
/// - output_directory: ../lib/l10n/src/
void main(List<String> args) {
  String csvFilePath = args.isNotEmpty ? args[0] : '../lib/l10n/l10n.csv';

  String outputDir = args.length > 1 ? args[1] : '../lib/l10n/src/';

  // Handle absolute vs relative paths
  File csvFile;
  Directory outputDirectory;

  if (csvFilePath.startsWith('/')) {
    // Absolute path
    csvFile = File(csvFilePath);
  } else {
    // Relative path - resolve from script directory
    final scriptDir = File(Platform.script.toFilePath()).parent;
    csvFile = File('${scriptDir.path}/$csvFilePath');
  }

  if (outputDir.startsWith('/')) {
    // Absolute path
    outputDirectory = Directory(outputDir);
  } else {
    // Relative path - resolve from script directory
    final scriptDir = File(Platform.script.toFilePath()).parent;
    outputDirectory = Directory('${scriptDir.path}/$outputDir');
  }

  if (!csvFile.existsSync()) {
    print('Error: CSV file not found: ${csvFile.path}');
    exit(1);
  }

  if (!outputDirectory.existsSync()) {
    print('Error: Output directory not found: ${outputDirectory.path}');
    exit(1);
  }

  try {
    convertCsvToArb(csvFile, outputDirectory);
    print('✅ Successfully converted CSV to ARB files!');
  } on FormatException catch (error) {
    stderr.writeln('Translation build stopped. Fix ${csvFile.path} and rerun.');
    stderr.writeln(error.message);
    exit(1);
  } catch (e) {
    print('❌ Error converting CSV to ARB: $e');
    exit(1);
  }
}

void convertCsvToArb(File csvFile, Directory outputDir) {
  final rows = _parseCsv(csvFile.readAsStringSync());
  final header = rows.first;
  if (header.first.toLowerCase() != 'key') {
    throw const FormatException('Line 1 must start with the "Key" column.');
  }

  // Extract locale identifiers (remove "app_" prefix if present)
  final locales = <String>[];
  for (int i = 1; i < header.length; i++) {
    String locale = header[i];
    if (locale.startsWith('app_')) {
      locale = locale.substring(4); // Remove "app_" prefix
    }
    locales.add(locale);
  }

  // Initialize translation maps for each locale
  final translations = <String, Map<String, String>>{};
  for (final locale in locales) {
    translations[locale] = <String, String>{};
  }

  // Process each data row
  for (final values in rows.skip(1)) {
    final key = values[0];
    if (key.isEmpty) continue;

    // Add translations for each locale
    for (int i = 1; i < values.length; i++) {
      final locale = locales[i - 1];
      final translation = values[i];

      if (translation.isNotEmpty) {
        translations[locale]![key] = translation;
      }
    }
  }

  // Generate ARB files
  for (final locale in locales) {
    final arbData = translations[locale]!;
    if (arbData.isNotEmpty) {
      final arbFile = File('${outputDir.path}/app_$locale.arb');
      writeArbFile(arbFile, arbData);
      print('📝 Generated: ${arbFile.path} (${arbData.length} translations)');
    }
  }
}

List<List<String>> _parseCsv(String csv) {
  if (csv.isEmpty) throw const FormatException('CSV file is empty.');

  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var inQuotes = false;
  var quoteClosed = false;
  var line = 1;
  var rowStartLine = 1;

  void finishField() {
    row.add(field.toString());
    field.clear();
    quoteClosed = false;
  }

  void finishRow() {
    finishField();
    if (rows.isNotEmpty && row.length != rows.first.length) {
      throw FormatException(
        'Row starting on line $rowStartLine must match the header. '
        'Expected ${rows.first.length} columns, found ${row.length}. '
        'Wrap values containing commas in double quotes and keep commas for '
        'empty cells.',
      );
    }
    rows.add(row);
    row = <String>[];
  }

  for (var i = 0; i < csv.length; i++) {
    var char = csv[i];
    final isLineBreak = char == '\r' || char == '\n';
    if (char == '\r' && i + 1 < csv.length && csv[i + 1] == '\n') {
      char = '\r\n';
      i++;
    }

    if (inQuotes) {
      if (char == '"' && i + 1 < csv.length && csv[i + 1] == '"') {
        field.write('"');
        i++;
      } else if (char == '"') {
        inQuotes = false;
        quoteClosed = true;
      } else {
        field.write(char);
      }
    } else if (isLineBreak) {
      finishRow();
      rowStartLine = line + 1;
    } else if (char == ',') {
      finishField();
    } else if (quoteClosed) {
      throw FormatException(
        'Line $line, field ${row.length + 1} has text after a closing quote. '
        'Double any quotes inside a quoted value.',
      );
    } else if (char == '"') {
      if (field.isNotEmpty) {
        throw FormatException(
          'Line $line, field ${row.length + 1} has a quote in an unquoted '
          'value. Wrap the value in double quotes and double any quotes inside.',
        );
      }
      inQuotes = true;
    } else {
      field.write(char);
    }

    if (isLineBreak) line++;
  }

  if (inQuotes) {
    throw FormatException(
      'Row starting on line $rowStartLine, field ${row.length + 1} '
      'has an unclosed quoted value.',
    );
  }
  if (row.isNotEmpty || quoteClosed || field.isNotEmpty) {
    finishRow();
  }
  return rows;
}

void writeArbFile(File arbFile, Map<String, String> translations) {
  // Create a properly formatted JSON object
  final sortedKeys = translations.keys.toList()..sort();
  final jsonMap = <String, String>{};

  for (final key in sortedKeys) {
    jsonMap[key] = translations[key]!;
  }

  // Generate formatted JSON
  const encoder = JsonEncoder.withIndent('  ');
  final jsonString = encoder.convert(jsonMap);

  arbFile.writeAsStringSync('$jsonString\n');
}
