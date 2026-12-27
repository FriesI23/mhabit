// Copyright 2026 Fries_I23
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mhabit/common/consts.dart';
import 'package:mhabit/l10n/localizations.dart';
import 'package:mhabit/models/habit_daily_record_form.dart';
import 'package:mhabit/models/habit_form.dart';
import 'package:mhabit/pages/common/_widgets/habit_record_number_picker.dart';

void main() {
  for (final (name, initial, edits, expected) in [
    ('type decimal comma', 5, ['2', ',', '3'], 2.3),
    ('paste decimal comma', 5, ['2,35'], 2.35),
    ('paste decimal point', 5, ['2.35'], 2.35),
    ('reject grouping', 5, ['1,234'], 5),
    ('reject mixed separators', 5, ['1,234.56'], 5),
    ('backspace a stored value', 1.2345, ['1.234'], 1.23),
  ]) {
    testWidgets('record value: $name', (tester) async {
      num? saved;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: L10n.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                saved = await showHabitRecordCustomNumberPickerDialog(
                  context: context,
                  recordForm: HabitDailyRecordForm.getImp(
                    type: HabitType.normal,
                    value: initial,
                    targetValue: 10,
                  ),
                  recordStatus: HabitRecordStatus.done,
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      final field = find.byType(TextField);
      final controller = tester.widget<TextField>(field).controller!;
      await tester.enterText(field, edits.first);
      for (final edit in edits.skip(1)) {
        await tester.enterText(field, controller.text + edit);
      }
      final l10n = L10n.of(tester.element(field))!;
      await tester.tap(find.text(l10n.habitDetail_changeGoal_saveText));
      await tester.pumpAndSettle();
      expect(saved, expected);
    });
  }
}
