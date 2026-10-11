import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../../scripts/build_translation.dart';

void main() {
  late Directory directory;
  late File csv;
  late Directory output;

  setUp(() {
    directory = Directory.systemTemp.createTempSync('build_translation_test_');
    csv = File('${directory.path}/l10n.csv');
    output = Directory('${directory.path}/generated')..createSync();
  });

  tearDown(() => directory.deleteSync(recursive: true));

  test('converts quoted commas, doubled quotes, newlines, and empty cells', () {
    csv.writeAsStringSync(
      '\uFEFFKey,app_en,app_es\r\n'
      'greeting,"Hello, ""world""","Hola, mundo"\r\n'
      'multiline,"First line\r\nSecond line",\r\n'
      'empty,"",',
    );

    convertCsvToArb(csv, output);

    expect(jsonDecode(File('${output.path}/app_en.arb').readAsStringSync()), {
      'greeting': 'Hello, "world"',
      'multiline': 'First line\r\nSecond line',
    });
    expect(jsonDecode(File('${output.path}/app_es.arb').readAsStringSync()), {
      'greeting': 'Hola, mundo',
    });
  });

  const invalidRows = {
    'extra column': (
      'greeting,Hello, world,Hola',
      'Expected 3 columns, found 4',
    ),
    'missing column': ('greeting,Hello', 'Expected 3 columns, found 2'),
    'blank row': ('\n', 'Expected 3 columns, found 1'),
    'quote in unquoted value': (
      'greeting,Hel"lo",Hola',
      'in an unquoted value',
    ),
    'text after closing quote': (
      'greeting,"Hello"x,Hola',
      'after a closing quote',
    ),
    'unclosed quote': ('greeting,"Hello,Hola', 'unclosed quoted value'),
  };

  for (final MapEntry(key: name, value: (row, message))
      in invalidRows.entries) {
    test('reports $name before writing ARB files', () {
      csv.writeAsStringSync('Key,app_en,app_es\nvalid,Hello,Hola\n$row');
      final existingArb = File('${output.path}/app_en.arb')
        ..writeAsStringSync('{"existing":"Keep this"}');

      expect(
        () => convertCsvToArb(csv, output),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            allOf(contains(RegExp('[Ll]ine 3')), contains(message)),
          ),
        ),
      );
      expect(existingArb.readAsStringSync(), '{"existing":"Keep this"}');
      expect(File('${output.path}/app_es.arb').existsSync(), isFalse);
    });
  }

  test('validates header quoting', () {
    csv.writeAsStringSync('Key,"app_en"x,app_es\ngreeting,Hello,Hola\n');

    expect(
      () => convertCsvToArb(csv, output),
      throwsA(
        isA<FormatException>().having(
          (error) => error.message,
          'message',
          contains('Line 1, field 2'),
        ),
      ),
    );
    expect(output.listSync(), isEmpty);
  });
}
