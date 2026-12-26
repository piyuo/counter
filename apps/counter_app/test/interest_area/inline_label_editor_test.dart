import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:counter_app/interest_area/inline_label_editor.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('caps pasted labels at a complete character before saving', (tester) async {
    final label = '界' * (core_domain.InterestArea.maxNameLength - 1);
    final committedLabels = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: InlineLabelEditor(color: Colors.blue, initialText: 'Entrance', onCommit: committedLabels.add),
      ),
    );

    final field = find.byType(TextField);
    await tester.enterText(field, '$label🚶');
    expect(tester.widget<TextField>(field).controller!.text, label);

    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(committedLabels, [label]);
  });
}
