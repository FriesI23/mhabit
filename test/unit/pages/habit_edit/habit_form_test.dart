// Copyright 2023 Fries_I23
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

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoMenuItem;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mhabit/common/consts.dart';
import 'package:mhabit/common/types.dart';
import 'package:mhabit/l10n/localizations.dart';
import 'package:mhabit/models/app_event.dart';
import 'package:mhabit/models/group.dart';
import 'package:mhabit/models/habit_color.dart';
import 'package:mhabit/models/habit_daily_goal.dart';
import 'package:mhabit/models/habit_date.dart';
import 'package:mhabit/models/habit_display.dart';
import 'package:mhabit/models/habit_form.dart';
import 'package:mhabit/models/habit_freq.dart';
import 'package:mhabit/models/habit_scoring_mode.dart';
import 'package:mhabit/pages/habit_edit/_providers/habit_form.dart';
import 'package:mhabit/pages/habit_edit/page.dart';
import 'package:mhabit/providers/app_ui/app_developer.dart';
import 'package:mhabit/providers/app_ui/app_experimental_feature.dart';
import 'package:mhabit/providers/app_ui/app_first_day.dart';
import 'package:mhabit/providers/support/global.dart';
import 'package:mhabit/providers/workflow/app_event.dart';
import 'package:mhabit/providers/workflow/group_manager.dart';
import 'package:mhabit/providers/workflow/habits_manager.dart';
import 'package:mhabit/storage/db/handlers/habit.dart';
import 'package:mhabit/theme/color.dart';
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart';
import 'package:provider/provider.dart';

final class _EmptyGroupManager extends GroupManager {
  @override
  Future<List<GroupDBCell>> loadAllActiveGroups() async => [];
}

final class _FakeHabitFormAccess implements HabitFormAccess {
  HabitDBCell? lastCreatedCell;
  HabitDBCell? lastUpdatedCell;
  int reminderPermissionRequests = 0;
  bool? requestReminderPermissionResult = true;

  @override
  Future<bool?> requestReminderPermission() async {
    reminderPermissionRequests += 1;
    return requestReminderPermissionResult;
  }

  @override
  Future<HabitDBCell?> saveNewHabitAndUpdateReminder(HabitDBCell cell) async {
    lastCreatedCell = cell;
    return cell;
  }

  @override
  Future<HabitDBCell?> updateExistHabitAndUpdateReminder(
    HabitDBCell cell, {
    bool withReminder = true,
  }) async {
    lastUpdatedCell = cell;
    return cell;
  }
}

void main() {
  for (final style in AdaptiveStyle.values) {
    testWidgets('habit edit scoring mode uses the ${style.name} menu', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      final access = _FakeHabitFormAccess();
      final form = HabitForm.empty()..name = 'Scoring habit';
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<HabitFormAccess>.value(value: access),
            Provider<GroupManager>(create: (_) => _EmptyGroupManager()),
            ChangeNotifierProvider(create: (_) => AppEventBus()),
            ChangeNotifierProvider(create: (_) => AppFirstDayViewModel()),
            ChangeNotifierProvider(
              create: (_) => AppExperimentalFeatureViewModel(),
            ),
            ChangeNotifierProvider(
              create: (_) => AppDeveloperViewModel(
                global: Global()..switchDevelopMode(false),
              ),
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: L10n.supportedLocales,
            locale: const Locale('en'),
            theme: ThemeData(extensions: [lightCustomColors]),
            builder: (context, child) => AppAdaptiveUiTheme(
              data: AppAdaptiveUiTheme.of(context).copyWith(style: style),
              child: child!,
            ),
            home: HabitEditPage(initForm: form),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final row = find.byKey(const ValueKey('habit-edit-scoring-mode'));
      await tester.scrollUntilVisible(
        row,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      final l10n = L10n.of(tester.element(row))!;
      final tile = tester.widget<ListTile>(row);
      expect(tile.subtitle, isNull);
      expect(tile.trailing, isNull);
      expect(find.text('Keep'), findsOneWidget);
      expect(form.scoringMode, HabitScoringMode.lockAtGoal);

      final menuItemType = style == AdaptiveStyle.apple
          ? CupertinoMenuItem
          : MenuItemButton;
      final keepOption = find.widgetWithText(menuItemType, 'Keep');
      final menuOption = find.widgetWithText(menuItemType, 'Continue');
      final bounds = tester.getRect(row);
      await tester.tapAt(Offset(bounds.left + 48, bounds.center.dy));
      await tester.pumpAndSettle();
      final leftMenu = tester.getRect(menuOption);
      await tester.tap(keepOption);
      await tester.pump(const Duration(milliseconds: 20));
      expect(menuOption, findsOneWidget);
      expect(menuOption.hitTestable(), findsNothing);

      await tester.tapAt(Offset(bounds.right - 52, bounds.center.dy));
      await tester.pumpAndSettle();
      expect(menuOption, findsOneWidget);
      expect(tester.getRect(menuOption).left, greaterThan(leftMenu.left + 40));
      expect(form.scoringMode, HabitScoringMode.lockAtGoal);
      await tester.tap(menuOption);
      await tester.pumpAndSettle();

      expect(menuOption, findsNothing);
      expect(
        find.descendant(of: row, matching: find.text('Continue')),
        findsOneWidget,
      );
      expect(form.scoringMode, HabitScoringMode.continueAfterGoal);
      expect(access.lastCreatedCell, isNull);
      await tester.tap(find.text(l10n.habitEdit_saveButton_text));
      await tester.pumpAndSettle();
      expect(
        access.lastCreatedCell?.scoringMode,
        HabitScoringMode.continueAfterGoal,
      );
    });
  }

  HabitFormViewModel getMockViewModel() {
    return HabitFormViewModel();
  }

  group("HabitFormViewModel:API", () {
    test('name', () {
      final provider = getMockViewModel();
      expect(provider.name, '');
      provider.addListener(() async {
        expect(provider.name, 'test');
      });
      provider.name = "test";
      provider.dispose();
    });
    test('color builtIn', () {
      final provider = getMockViewModel();
      expect(provider.color, const HabitColor.builtIn(defaultHabitColorType));
      provider.addListener(() async {
        expect(provider.color, const HabitColor.builtIn(HabitColorType.cc5));
      });
      provider.color = const HabitColor.builtIn(HabitColorType.cc5);
    });
    test('color custom', () {
      final provider = getMockViewModel();
      expect(provider.color, const HabitColor.builtIn(defaultHabitColorType));
      provider.addListener(() async {
        expect(provider.color, const CustomHabitColor(0xFF112233));
        expect(provider.color.dbCustomColor, 0xFF112233);
        expect(provider.color.dbCustomColorTinted, 1);
      });
      provider.color = const CustomHabitColor(0xFF112233);
    });
    test('dailyGoal', () {
      final provider = getMockViewModel();
      expect(provider.dailyGoalValue, defaultHabitDailyGoal);
      provider.addListener(() async {
        expect(provider.dailyGoalValue, 10.5);
      });
      provider.dailyGoalValue = 10.5;
    });
    test('isDailyGoalValueValid rejects positive exact minimum goal', () {
      final provider = getMockViewModel();

      provider.dailyGoalValue = minHabitDailyGoal;

      expect(provider.isDailyGoalValueValid, isFalse);
    });
    test('isDailyGoalValueValid accepts negative exact minimum goal', () {
      final provider = getMockViewModel();

      provider.habitType = HabitType.negative;
      provider.dailyGoalValue = minHabitDailyGoal;

      expect(provider.isDailyGoalValueValid, isTrue);
    });
    test('dailyGoalUnit', () {
      final provider = getMockViewModel();
      expect(provider.dailyGoalUnit, defaultHabitDailyGoalUnit);
      provider.addListener(() async {
        expect(provider.dailyGoalUnit, 'test');
      });
      provider.dailyGoalUnit = 'test';
    });
    test('dailyFrequency', () {
      final provider = getMockViewModel();
      expect(provider.frequency, HabitFrequency.daily);
      provider.addListener(() async {
        expect(
          provider.frequency,
          const HabitFrequency(type: HabitFrequencyType.monthly, freq: 10),
        );
      });
      provider.frequency = const HabitFrequency.monthly(freq: 10);
    });
    test('dailyStartDate', () {
      final provider = getMockViewModel();
      expect(
        provider.startDate == HabitStartDate.dateTime(DateTime.now()),
        true,
      );
      final newDate = HabitStartDate.dateTime(DateTime(2020, 1, 20));
      provider.addListener(() async {
        expect(provider.startDate == newDate, true);
      });
      provider.startDate = newDate;
    });
    test('dailyTargetDays', () {
      final provider = getMockViewModel();
      expect(provider.targetDays, defaultHabitTargetDays);
      provider.addListener(() async {
        expect(provider.targetDays, 300);
      });
      provider.targetDays = 300;
    });
    test('dailyDescribtion', () {
      final provider = getMockViewModel();
      expect(provider.desc, '');
      provider.addListener(() async {
        expect(provider.desc, 'test');
      });
      provider.desc = 'test';
    });
  });
  group('HabitFormViewModel:commands', () {
    test('requestReminderPermission blocks explicit denial', () async {
      final access = _FakeHabitFormAccess()
        ..requestReminderPermissionResult = false;
      final provider = HabitFormViewModel()..attachAccess(access);

      final result = await provider.requestReminderPermission();

      expect(result, isFalse);
      expect(access.reminderPermissionRequests, 1);

      provider.dispose();
    });

    test(
      'requestReminderPermission keeps nullable result permissive',
      () async {
        final access = _FakeHabitFormAccess()
          ..requestReminderPermissionResult = null;
        final provider = HabitFormViewModel()..attachAccess(access);

        final result = await provider.requestReminderPermission();

        expect(result, isTrue);
        expect(access.reminderPermissionRequests, 1);

        provider.dispose();
      },
    );

    test('saveHabit writes create path through commands', () async {
      final access = _FakeHabitFormAccess();
      final provider = HabitFormViewModel()..attachAccess(access);

      provider.name = 'New Habit';
      expect(provider.scoringMode, HabitScoringMode.lockAtGoal);
      provider.scoringMode = HabitScoringMode.continueAfterGoal;
      final saved = await provider.saveHabit();

      expect(saved, isNotNull);
      expect(access.lastCreatedCell, isNotNull);
      expect(access.lastCreatedCell?.name, 'New Habit');
      expect(access.lastCreatedCell?.keepScoringAfterGoal, 1);
      expect(access.lastUpdatedCell, isNull);

      provider.dispose();
    });

    test('saveHabit writes edit path through commands', () async {
      final access = _FakeHabitFormAccess();
      final provider = HabitFormViewModel(
        initForm: HabitForm(
          name: 'Existing Habit',
          type: HabitType.normal,
          color: const HabitColor.builtIn(defaultHabitColorType),
          dailyGoal: HabitDailyGoalData(type: HabitType.normal),
          frequency: HabitFrequency.daily,
          startDate: HabitStartDate.dateTime(DateTime(2020, 1, 20)),
          targetDays: defaultHabitTargetDays,
          desc: '',
          editMode: HabitDisplayEditMode.edit,
          editParams: HabitDisplayEditParams(
            uuid: '11111111-1111-4111-8111-111111111111',
            createT: DateTime(2020, 1, 20),
            modifyT: DateTime(2020, 1, 21),
          ),
        ),
      )..attachAccess(access);

      final saved = await provider.saveHabit();

      expect(saved, isNotNull);
      expect(access.lastUpdatedCell, isNotNull);
      expect(
        access.lastUpdatedCell?.uuid,
        '11111111-1111-4111-8111-111111111111',
      );
      expect(access.lastUpdatedCell?.name, 'Existing Habit');
      expect(access.lastCreatedCell, isNull);

      provider.dispose();
    });

    test(
      'saveHabit writes custom color to created cell (create mode)',
      () async {
        final access = _FakeHabitFormAccess();
        final provider = HabitFormViewModel()..attachAccess(access);

        provider.name = 'Custom Color Habit';
        provider.color = const CustomHabitColor(0xFFAABBCC);
        final saved = await provider.saveHabit();

        expect(saved, isNotNull);
        final cell = access.lastCreatedCell;
        expect(cell, isNotNull);
        expect(
          cell?.color,
          HabitColorType.cc1.dbCode,
          reason: 'CustomHabitColor dbColorType is cc1 placeholder',
        );
        expect(cell?.customColor, 0xFFAABBCC);
        expect(cell?.customColorTinted, 1, reason: 'tinted defaults to true');

        provider.dispose();
      },
    );

    test(
      'saveHabit writes customColorTinted: 0 for an untinted custom color',
      () async {
        final access = _FakeHabitFormAccess();
        final provider = HabitFormViewModel()..attachAccess(access);

        provider.name = 'Untinted Custom Color Habit';
        provider.color = const CustomHabitColor(0xFFAABBCC, tinted: false);
        final saved = await provider.saveHabit();

        expect(saved, isNotNull);
        final cell = access.lastCreatedCell;
        expect(cell?.customColor, 0xFFAABBCC);
        expect(cell?.customColorTinted, 0);

        provider.dispose();
      },
    );

    test('saveHabit writes custom color to updated cell (edit mode)', () async {
      final access = _FakeHabitFormAccess();
      final provider = HabitFormViewModel(
        initForm: HabitForm(
          name: 'Edit Custom',
          type: HabitType.normal,
          color: const HabitColor.builtIn(defaultHabitColorType),
          dailyGoal: HabitDailyGoalData(type: HabitType.normal),
          frequency: HabitFrequency.daily,
          startDate: HabitStartDate.dateTime(DateTime(2020, 1, 20)),
          targetDays: defaultHabitTargetDays,
          desc: '',
          editMode: HabitDisplayEditMode.edit,
          editParams: HabitDisplayEditParams(
            uuid: 'edit-custom-uuid',
            createT: DateTime(2020, 1, 20),
            modifyT: DateTime(2020, 1, 21),
          ),
        ),
      )..attachAccess(access);

      provider.color = const CustomHabitColor(0xFFDDEEFF);
      final saved = await provider.saveHabit();

      expect(saved, isNotNull);
      final cell = access.lastUpdatedCell;
      expect(cell, isNotNull);
      expect(cell?.uuid, 'edit-custom-uuid');
      expect(
        cell?.color,
        HabitColorType.cc1.dbCode,
        reason: 'CustomHabitColor dbColorType is cc1 placeholder',
      );
      expect(cell?.customColor, 0xFFDDEEFF);

      provider.dispose();
    });

    test(
      'saveHabit writes null customColor for built-in color (create mode)',
      () async {
        final access = _FakeHabitFormAccess();
        final provider = HabitFormViewModel()..attachAccess(access);

        provider.name = 'Built-in Color Habit';
        provider.color = const HabitColor.builtIn(HabitColorType.cc5);
        final saved = await provider.saveHabit();

        expect(saved, isNotNull);
        final cell = access.lastCreatedCell;
        expect(cell, isNotNull);
        expect(cell?.color, HabitColorType.cc5.dbCode);
        expect(
          cell?.customColor,
          isNull,
          reason:
              'built-in color should not leave a stale customColor in the cell',
        );

        provider.dispose();
      },
    );
  });

  group('HabitFormViewModel:event', () {
    test('receives external GroupChangedEvent and refreshes groups', () async {
      final bus = AppEventBus();
      final vm = HabitFormViewModel();
      vm.updateAppEvent(bus);
      addTearDown(() {
        vm.dispose();
        bus.dispose();
      });

      expect(vm.groupState.version, 0);

      bus.push(
        const GroupChangedEvent(
          uuidList: ['g1'],
          trace: {
            AppEventPageSource.habitDisplay: {
              AppEventFunctionSource.habitChanged,
            },
          },
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(vm.groupState.version, greaterThan(0));
    });

    test(
      'ignores self-originated GroupChangedEvent via shouldReceive',
      () async {
        final bus = AppEventBus();
        final vm = HabitFormViewModel();
        vm.updateAppEvent(bus);
        addTearDown(() {
          vm.dispose();
          bus.dispose();
        });

        expect(vm.groupState.version, 0);

        bus.push(
          const GroupChangedEvent(
            uuidList: ['g1'],
            trace: {
              AppEventPageSource.habitEdit: {
                AppEventFunctionSource.groupChanged,
              },
            },
          ),
        );
        await Future<void>.delayed(Duration.zero);

        expect(vm.groupState.version, 0);
      },
    );
  });

  group('HabitFormViewModel:exhaustiveness', () {
    test('handleEvent covers all sealed subtypes', () {
      final vm = HabitFormViewModel();
      addTearDown(vm.dispose);

      vm.handleEvent(const ReloadDataEvent(msg: 'r'));
      vm.handleEvent(
        const HabitStatusChangedEvent(
          uuidList: ['u1'],
          status: HabitStatus.activated,
        ),
      );
      vm.handleEvent(
        HabitRecordsChangedEvent(uuidList: ['u1'], dateList: [HabitDate.now()]),
      );
      vm.handleEvent(const GroupChangedEvent(uuidList: ['g1']));
    });
  });
}
