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

import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoIcons, CupertinoMenuAnchor, CupertinoMenuItem;
import 'package:flutter/foundation.dart';
import 'package:mhabit_adaptive_ui/material.dart';
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart' show AdaptiveStyle;
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import '../../common/consts.dart';
import '../../common/types.dart';
import '../../extensions/context_extensions.dart';
import '../../extensions/num_extensions.dart';
import '../../l10n/localizations.dart';
import '../../logging/helper.dart';
import '../../models/habit_color.dart';
import '../../models/habit_daily_goal.dart';
import '../../models/habit_display.dart';
import '../../models/habit_form.dart';
import '../../models/habit_freq.dart';
import '../../models/habit_reminder.dart';
import '../../models/habit_scoring_mode.dart';
import '../../providers/app_ui/app_caches.dart';
import '../../providers/app_ui/app_developer.dart';
import '../../providers/app_ui/app_first_day.dart';
import '../../reminders/notification_channel.dart';
import '../../widgets/widgets.dart';
import '../common/debug.dart';
import '../common/widgets.dart';
import '_providers/habit_form.dart';
import 'widgets.dart';

/// Depend Providers
/// - Required for builder:
///   - [AppFirstDayViewModel]
///   - [AppDeveloperViewModel]
/// - Required for callback:
///   - [NotificationChannelData]
///   - [AppCachesViewModel]
class HabitEditPage extends StatelessWidget {
  final HabitForm? initForm;
  final bool showInFullscreenDialog;

  const HabitEditPage({
    super.key,
    this.initForm,
    this.showInFullscreenDialog = false,
  });

  @override
  Widget build(BuildContext context) {
    return PageProviders(
      initForm: initForm,
      child: _Page(
        initForm: initForm,
        showInFullscreenDialog: showInFullscreenDialog,
      ),
    );
  }
}

class _Page extends StatefulWidget {
  final HabitForm? initForm;
  final bool showInFullscreenDialog;

  const _Page({this.initForm, this.showInFullscreenDialog = false});

  @override
  State<StatefulWidget> createState() => _PageState();
}

class _PageState extends State<_Page> {
  late final PinnedAppbarScrollController _verticalScrollController;

  void _changeAppbarStatus(bool pinned) {
    final vm = context.maybeRead<HabitFormViewModel>();
    if (vm == null || !vm.mounted) return;
    pinned ? vm.pinAppbar() : vm.unpinAppbar();
  }

  @override
  void initState() {
    appLog.build.debug(context, ex: ["init"]);
    super.initState();
    _verticalScrollController = PinnedAppbarScrollController(
      onAppbarStatusChanged: _changeAppbarStatus,
    )..addChangeAppbarStatusListener();
  }

  @override
  void dispose() {
    appLog.build.debug(context, ex: ["dispose"], widget: widget);
    _verticalScrollController.dispose();
    super.dispose();
  }

  void _openColorPickerDialog(BuildContext context, HabitColor color) async {
    final result = await showHabitColorPickerDialog(
      context: context,
      color: color,
    );
    if (result == null || !context.mounted) return;
    context.read<HabitFormViewModel>().color = result;
  }

  void _openHabitTypePickerDialog() async {
    if (!mounted) return;
    final result = await showHabitTypSelectDialog(
      context: context,
      habitType: context.read<HabitFormViewModel>().habitType,
    );
    if (result == null || !mounted) return;
    context.read<HabitFormViewModel>().habitType = result;
  }

  void _openFrequencyPickerDialog(
    BuildContext context,
    HabitFrequency frequency,
  ) async {
    final result = await showHabitFrequencyPickerDialog(
      context: context,
      frequency: frequency,
    );
    appLog.navi.info("$runtimeType._openFrequencyPickerDialog", ex: [result]);
    if (result == null || !context.mounted) return;
    context.read<HabitFormViewModel>().frequency = result;
  }

  void _openDatePickerDialog(
    BuildContext context,
    DateTime startDate,
    HabitColor color,
  ) async {
    final result = await showHabitDatePickerDialog(
      context: context,
      date: startDate,
      color: color,
    );
    appLog.navi.info("$runtimeType._openDatePickerDialog", ex: [result]);
    if (result == null || !context.mounted) return;
    context.read<HabitFormViewModel>().startDate = HabitStartDate.dateTime(
      result,
    );
  }

  void _openTargetDaysPickerDialog(BuildContext context, int targetDays) async {
    final result = await showHabitTargetDaysPickerDialog(
      context: context,
      targetDays: targetDays,
      initialCustomTargetDays: context
          .read<AppCachesViewModel>()
          .habitEditTargetDaysInputFill,
    );
    if (result == null || !context.mounted) return;
    context.read<HabitFormViewModel>().targetDays = result.targetDays;
    if (result.isCustomDaysType) {
      context.read<AppCachesViewModel>().updateHabitEditTargetDaysInputFill(
        result.targetDays,
      );
    }
  }

  void _openReminderTypePickerDialog(
    BuildContext context,
    HabitReminder? reminder,
  ) async {
    if (!mounted) return;
    final color = context.read<HabitFormViewModel>().color;
    final result = await showHabitReminderTypePickerDialog(
      context: context,
      reminder: reminder ?? HabitReminder.dailyMidnight,
      color: color,
    );
    if (!context.mounted || result == null) return;
    context.read<HabitFormViewModel>().reminder = context
        .read<HabitFormViewModel>()
        .reminder
        ?.copyWith(type: result.type, extra: result.extra);
  }

  void _openTimerPickerDialog(
    BuildContext context,
    HabitReminder? reminder,
  ) async {
    final hasPermission = await context
        .read<HabitFormViewModel>()
        .requestReminderPermission();
    if (!context.mounted || !hasPermission) return;
    // TODO(mhabit-adaptive-dialog): Adapt the Material time picker separately;
    // preserve TimeOfDay/null handling and reminder form updates.
    final result = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (!context.mounted || result == null) return;
    final newReminder =
        (context.read<HabitFormViewModel>().reminder ??
                HabitReminder.dailyMidnight)
            .copyWith(time: result);
    context.read<HabitFormViewModel>().reminder = newReminder;
  }

  void _onReminderTimeTileCancelButtonPressed() async {
    if (!mounted) return;
    final l10n = L10n.of(context);
    final result = await showAdaptiveConfirmDialog(
      context: context,
      title: Text(l10n?.habitEdit_reminder_cancelDialogTitle ?? 'Confirm'),
      content: Text(l10n?.habitEdit_reminder_cancelDialogSubtitle ?? ''),
      confirmLabel: l10n?.habitEdit_reminder_cancelDialogConfirm ?? 'confirm',
      cancelLabel: l10n?.habitEdit_reminder_cancelDialogCancel ?? 'cancel',
    );
    if (!mounted || result != true) return;
    context.read<HabitFormViewModel>().reminder = null;
  }

  void _onSaveButtonPressed() async {
    HabitFormViewModel formvm;
    if (!mounted) return;
    formvm = context.read<HabitFormViewModel>();
    if (!formvm.canSaveHabit()) return;
    final result = await formvm.saveHabit();
    if (!mounted) return;
    // pop result
    Navigator.of(context).maybePop(result);
  }

  Widget _buildDebugInfo(BuildContext context) {
    return Consumer<HabitFormViewModel>(
      builder: (context, value, child) => ListTile(
        leading: Icon(Icons.error, color: Theme.of(context).colorScheme.error),
        isThreeLine: true,
        title: const Text('DEBUG'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${value.name}"),
            Text("Name: ${value.habitType}"),
            Text("UUID: ${value.uuid}"),
            Text("Color: ${value.color}"),
            Text("DailyGoal: ${value.dailyGoalValue} ${value.dailyGoalUnit}"),
            Text("Frequency: ${value.frequency}"),
            Text("StartDate: ${value.startDate}"),
            Text("TargetDays: ${value.targetDays}"),
            Text("Desc: ${value.desc}"),
            Text("Mode: ${value.editMode}"),
            Text("CreateT: ${value.createT}"),
            Text("ModifyT: ${value.modifyT}"),
          ],
        ),
      ),
    );
  }

  Widget _buildScrollablePlaceHolder(BuildContext context) {
    return SliverList(delegate: debugBuildSliverScrollDelegate(childCount: 0));
  }

  @override
  Widget build(BuildContext context) {
    appLog.build.debug(context, ex: [widget.initForm]);

    //#region private builders
    Widget buildColorField(BuildContext context) {
      return Selector<HabitFormViewModel, HabitColor>(
        selector: (context, formViewModel) => formViewModel.color,
        shouldRebuild: (previous, next) => previous != next,
        builder: (context, color, child) {
          appLog.build.debug(context, ex: [color], name: "$widget.ColorField");
          return HabitEditColorTile(
            color: color,
            onPressed: _openColorPickerDialog,
          );
        },
      );
    }

    Widget buildHabitTypeField(BuildContext context) {
      return Selector<HabitFormViewModel, HabitType>(
        selector: (context, formViewModel) => formViewModel.habitType,
        shouldRebuild: (previous, next) => previous != next,
        builder: (context, habitType, child) {
          appLog.build.debug(
            context,
            ex: [habitType],
            name: "$widget.HabitTypeField",
          );
          return HabitEditHabitTypeTile(
            habitType: habitType,
            onPressed: _openHabitTypePickerDialog,
          );
        },
      );
    }

    Widget buildFrequencyField(BuildContext context) {
      return Selector<HabitFormViewModel, HabitFrequency>(
        selector: (context, formViewModel) => formViewModel.frequency,
        shouldRebuild: (previous, next) => previous != next,
        builder: (context, frequency, child) {
          appLog.build.debug(
            context,
            ex: [frequency],
            name: "$widget.FrequencyField",
          );
          return HabitEditFrequencyTile(
            frequency: frequency,
            onPressed: _openFrequencyPickerDialog,
          );
        },
      );
    }

    Widget buildStartDateField(BuildContext context) {
      return Selector<HabitFormViewModel, Tuple2<HabitStartDate, HabitColor>>(
        selector: (context, formViewModel) =>
            Tuple2(formViewModel.startDate, formViewModel.color),
        shouldRebuild: (previous, next) => previous != next,
        builder: (context, data, child) {
          appLog.build.debug(
            context,
            ex: [data],
            name: "$widget.StartDateField",
          );
          final startDate = data.item1;
          final color = data.item2;
          return HabitEditStartDateTile(
            startDate: startDate,
            onPressed: (context, date) =>
                _openDatePickerDialog(context, date, color),
          );
        },
      );
    }

    Widget buildTargetDaysField(BuildContext context) {
      return Selector<HabitFormViewModel, int>(
        selector: (context, formViewModel) => formViewModel.targetDays,
        builder: (context, targetDays, child) {
          appLog.build.debug(
            context,
            ex: [targetDays],
            name: "$widget.TargetDaysField",
          );
          return HabitEditTargetDaysTile(
            targetDays: targetDays,
            onPressed: _openTargetDaysPickerDialog,
          );
        },
      );
    }

    Widget buildRemindarField(BuildContext context) {
      return Selector<HabitFormViewModel, HabitReminder?>(
        selector: (context, vm) => vm.reminder,
        shouldRebuild: (previous, next) => previous != next,
        builder: (context, reminder, child) => HabitReminderTiles(
          reminder: reminder,
          reminderQuest: context.read<HabitFormViewModel>().reminderQuest,
          onReminderTimeTilePressed: () =>
              _openTimerPickerDialog(context, reminder),
          onReminderTimeTileCancelButtonPressed:
              _onReminderTimeTileCancelButtonPressed,
          onReminderTypeTilePressed: () =>
              _openReminderTypePickerDialog(context, reminder),
          onReminderQuestTextChange: (value) {
            context.read<HabitFormViewModel>().reminderQuest = value;
          },
        ),
      );
    }

    Widget buildCreateAndModifyTimeField(BuildContext context) {
      return HabitEditCreateAndModifyTile(
        createT: context.read<HabitFormViewModel>().createT!,
        modifyT: context.read<HabitFormViewModel>().modifyT!,
      );
    }
    //#endregion

    //#engion build main
    final formvm = context.read<HabitFormViewModel>();
    return ColorfulNavibar(
      child: Scaffold(
        body: CustomScrollView(
          controller: _verticalScrollController,
          slivers: [
            _Appbar(
              showInFullscreenDialog: widget.showInFullscreenDialog,
              onSaveButtonPressed: _onSaveButtonPressed,
            ),
            _HabitEditSliverList(
              children: [
                buildColorField(context),
                kHabitDivider,
                ExperimentalFeatureGate.basic(
                  selector: (context, vm) => vm.habitGrouping,
                  enabledBuilder: (context) => const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [_GroupField(), kHabitDivider],
                  ),
                ),
                buildHabitTypeField(context),
                kHabitDivider,
                const _DailyGoalField(),
                kHabitDivider,
                const _DailyGoalUnitField(),
                kHabitDivider,
                const _DailyGoalExtraField(),
                kHabitDivider,
                buildFrequencyField(context),
                kHabitDivider,
                buildStartDateField(context),
                kHabitDivider,
                buildTargetDaysField(context),
                kHabitDivider,
                const _ScoringModeField(),
                kHabitDivider,
                buildRemindarField(context),
                kHabitDivider,
                const _DescField(),
                if (formvm.editMode == HabitDisplayEditMode.edit) ...[
                  kHabitDivider,
                  buildCreateAndModifyTimeField(context),
                ],
                Selector<AppDeveloperViewModel, bool>(
                  selector: (context, vm) => vm.isInDevelopMode,
                  builder: (context, isInDevelopMode, child) => isInDevelopMode
                      ? Column(
                          children: [kHabitDivider, _buildDebugInfo(context)],
                        )
                      : const SizedBox.shrink(),
                ),
                const FixedPagePlaceHolder(),
              ],
            ),
            if (kDebugMode) _buildScrollablePlaceHolder(context),
          ],
        ),
      ),
    );
  }
}

class _HabitEditSliverList extends StatelessWidget {
  final List<Widget> children;

  const _HabitEditSliverList({required this.children});

  @override
  Widget build(BuildContext context) {
    return EnhancedSafeArea.edgeToEdgeSafe(
      withSliver: true,
      child: SliverList(delegate: SliverChildListDelegate(children)),
    );
  }
}

final class _Appbar extends StatelessWidget {
  final bool showInFullscreenDialog;
  final VoidCallback? onSaveButtonPressed;

  const _Appbar({
    required this.showInFullscreenDialog,
    this.onSaveButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SingleTextFormInputField<HabitFormViewModel>(
      valueBuilder: (vm) => vm.name,
      builder: (context, controller, child) {
        final (name, color, pinned, canSave) = context
            .select<HabitFormViewModel, (String, HabitColor, bool, bool)>(
              (vm) => (vm.name, vm.color, vm.isAppbarPinned, vm.canSaveHabit()),
            );
        appLog.build.debug(
          context,
          ex: [name, color, pinned, canSave],
          name: "HabitEditPage.Appbar",
        );
        return HabitEditAppBar(
          name: name,
          color: color,
          controller: controller,
          scrolledUnderElevation: kHabitEditCommonEvalation,
          autofocus: name.isNotEmpty ? false : true,
          isAppbarPinned: pinned,
          showSaveButton: canSave,
          showInFullscreenDialog: showInFullscreenDialog,
          onNameChanged: (value) {
            final vm = context.read<HabitFormViewModel>();
            if (vm.mounted) vm.name = value;
          },
          onSaveButtonPressed: onSaveButtonPressed,
        );
      },
    );
  }
}

final class _ScoringModeField extends StatefulWidget {
  const _ScoringModeField();

  @override
  State<_ScoringModeField> createState() => _ScoringModeFieldState();
}

final class _ScoringModeFieldState extends State<_ScoringModeField> {
  AnimationStatus _menuStatus = AnimationStatus.dismissed;

  void _updateMenuStatus(AnimationStatus status) {
    _menuStatus = status;
  }

  @override
  Widget build(BuildContext context) {
    final mode = context.select<HabitFormViewModel, HabitScoringMode>(
      (vm) => vm.scoringMode,
    );
    final l10n = L10n.of(context);
    final labels = {
      HabitScoringMode.lockAtGoal: l10n?.habitEdit_scoringMode_keep ?? 'Keep',
      HabitScoringMode.continueAfterGoal:
          l10n?.habitEdit_scoringMode_continue ?? 'Continue',
    };
    final apple = AdaptiveStyle.of(context) == AdaptiveStyle.apple;
    final iconColor = Theme.of(context).colorScheme.outline;

    Widget buildMenuItem(MapEntry<HabitScoringMode, String> entry) {
      final selected = entry.key == mode;
      final leading = Opacity(
        opacity: selected ? 1 : 0,
        child: Icon(apple ? CupertinoIcons.check_mark : Icons.check),
      );
      final label = Semantics(selected: selected, child: Text(entry.value));
      void select() =>
          context.read<HabitFormViewModel>().scoringMode = entry.key;

      return apple
          ? CupertinoMenuItem(leading: leading, onPressed: select, child: label)
          : MenuItemButton(
              leadingIcon: leading,
              onPressed: select,
              child: label,
            );
    }

    final menuChildren = labels.entries.map(buildMenuItem).toList();

    Widget buildTile(
      BuildContext context,
      MenuController controller,
      Widget? child,
    ) {
      // The tap target fills the anchor, so both share local coordinates.
      Offset? tapPosition;
      return InkWell(
        onTapUp: (details) => tapPosition = details.localPosition,
        onTap: () {
          final position = tapPosition;
          tapPosition = null;
          // The overlay stays mounted while the menu is closing.
          if (controller.isOpen && _menuStatus.isForwardOrCompleted) {
            controller.close();
          } else {
            controller.open(position: position);
          }
        },
        child: ListTile(
          key: const ValueKey('habit-edit-scoring-mode'),
          leading: Icon(Icons.trending_up, color: iconColor),
          title: Text(labels[mode]!),
        ),
      );
    }

    return apple
        ? CupertinoMenuAnchor(
            constrainCrossAxis: true,
            enableSwipe: false,
            onAnimationStatusChanged: _updateMenuStatus,
            menuChildren: menuChildren,
            builder: buildTile,
          )
        : MenuAnchor(
            animated: true,
            onAnimationStatusChanged: _updateMenuStatus,
            menuChildren: menuChildren,
            builder: buildTile,
          );
  }
}

final class _DailyGoalField extends StatelessWidget {
  const _DailyGoalField();

  String? getTileErrorHint(
    HabitType type,
    HabitDailyGoal dailyGoal, [
    L10n? l10n,
  ]) {
    switch (type) {
      case HabitType.unknown:
      case HabitType.normal:
        if (dailyGoal <= minHabitDailyGoal) {
          return l10n?.habitEdit_habitDailyGoal_errorText01(minHabitDailyGoal);
        } else if (dailyGoal > maxHabitdailyGoal) {
          return l10n?.habitEdit_habitDailyGoal_errorText02(maxHabitdailyGoal);
        } else {
          return null;
        }
      case HabitType.negative:
        if (dailyGoal < minHabitDailyGoal) {
          return l10n?.habitEdit_habitDailyGoal_negativeErrorText01(
            minHabitDailyGoal,
          );
        } else if (dailyGoal > maxHabitdailyGoal) {
          return l10n?.habitEdit_habitDailyGoal_negativeErrorText02(
            minHabitDailyGoal,
          );
        } else {
          return null;
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final habitType = context.select<HabitFormViewModel, HabitType>(
      (vm) => vm.habitType,
    );
    return SingleTextFormInputField<HabitFormViewModel>(
      valueBuilder: (vm) => vm.dailyGoal.normalizedGoal.toSimpleString(),
      builder: (context, controller, child) {
        final (dailyGoal, defaultDailyGoal, isDailyGoalValid) = context
            .select<HabitFormViewModel, (HabitDailyGoal, HabitDailyGoal, bool)>(
              (vm) => (
                vm.dailyGoalValue,
                vm.dailyGoal.defaultDailyGoal,
                vm.isDailyGoalValueValid,
              ),
            );
        appLog.build.debug(
          context,
          ex: [habitType, dailyGoal],
          name: "HabitEditPage.DailyGoalField",
        );
        return HabitEditDailyGoalTile(
          errorHint: isDailyGoalValid
              ? null
              : getTileErrorHint(habitType, dailyGoal, l10n),
          habitType: habitType,
          defualtHabitDailyGoal: defaultDailyGoal,
          controller: controller,
          onChanged: (value) {
            final vm = context.read<HabitFormViewModel>();
            if (!vm.mounted) return;
            final newDailyGoal =
                HabitDailyGoal.tryParse(value) ?? vm.dailyGoal.defaultDailyGoal;
            vm.dailyGoalValue = onDailyGoalTextInputChanged(
              HabitDailyGoalContainer(
                type: vm.habitType,
                dailyGoal: newDailyGoal,
              ).normalizedGoal,
              controller: controller,
              allowInputZero: vm.allowZeroDailyGoal(),
            );
          },
          onSubmitted: (value) {
            final vm = context.read<HabitFormViewModel>();
            if (!vm.mounted) return;
            final dailyGoal = vm.dailyGoal.normalizedGoal;
            if (dailyGoal != vm.dailyGoalValue) vm.dailyGoalValue = dailyGoal;
            controller.text = dailyGoal.toSimpleString();
          },
        );
      },
    );
  }
}

final class _DailyGoalExtraField extends StatelessWidget {
  const _DailyGoalExtraField();

  @override
  Widget build(BuildContext context) {
    final habitType = context.select<HabitFormViewModel, HabitType>(
      (vm) => vm.habitType,
    );
    return SingleTextFormInputField<HabitFormViewModel>(
      valueBuilder: (vm) => vm.dailyGoalExtra?.toSimpleString() ?? '',
      builder: (context, controller, child) {
        final (dailyGoalExtra, dailyGoal, isDailyGoalExtraValid) = context
            .select<
              HabitFormViewModel,
              (HabitDailyGoal?, HabitDailyGoal, bool)
            >(
              (vm) => (
                vm.dailyGoalExtra,
                vm.dailyGoalValue,
                vm.isDailyGoalExtraValueValid,
              ),
            );
        return HabitEditDailyGoalExtraTile(
          isValid: isDailyGoalExtraValid,
          habitType: habitType,
          dailyGoal: dailyGoal,
          controller: controller,
          onChanged: (value) {
            final vm = context.read<HabitFormViewModel>();
            if (!vm.mounted) return;
            final newDailyGoalExtra = num.tryParse(value);
            vm.dailyGoalExtra = newDailyGoalExtra != null
                ? onDailyGoalTextInputChanged(
                    newDailyGoalExtra,
                    controller: controller,
                    maxValue: maxHabitdailyGoalExtra,
                    allowInputZero: true,
                  )
                : newDailyGoalExtra;
          },
          onSubmitted: (value) {
            final vm = context.read<HabitFormViewModel>();
            if (!vm.mounted) return;
            controller.text = vm.dailyGoalExtra != null
                ? vm.dailyGoalExtra.toString()
                : '';
          },
        );
      },
    );
  }
}

final class _DailyGoalUnitField extends StatelessWidget {
  const _DailyGoalUnitField();

  @override
  Widget build(BuildContext context) {
    return SingleTextFormInputField<HabitFormViewModel>(
      valueBuilder: (vm) => vm.dailyGoalUnit,
      builder: (context, controller, child) => HabitEditDailyGoalUnitTile(
        controller: controller,
        onChanged: (value) {
          final vm = context.read<HabitFormViewModel>();
          if (!vm.mounted) return;
          final String newValue;
          if (value.length <= minHabitDailyGoalUnitLength) {
            controller.text = '';
            newValue = defaultHabitDailyGoalUnit;
          } else if (value.length > maxHabitDailyGoalUnitLength) {
            newValue = value.substring(0, maxHabitDailyGoalUnitLength);
          } else {
            newValue = value;
          }
          vm.dailyGoalUnit = newValue;
        },
      ),
    );
  }
}

final class _DescField extends StatelessWidget {
  const _DescField();

  @override
  Widget build(BuildContext context) {
    return SingleTextFormInputField<HabitFormViewModel>(
      valueBuilder: (vm) => vm.desc,
      builder: (context, controller, child) => HabitEditDescTile(
        controller: controller,
        onDescChanged: (value) {
          final vm = context.read<HabitFormViewModel>();
          if (vm.mounted) vm.desc = value;
        },
      ),
    );
  }
}

final class _GroupField extends StatefulWidget {
  const _GroupField();

  @override
  State<_GroupField> createState() => _GroupFieldState();
}

class _GroupFieldState extends State<_GroupField> {
  @override
  Widget build(BuildContext context) {
    void onGroupSelected(String? id) {
      context.read<HabitFormViewModel>().groupId = id;
    }

    Future<String> createNewGroup(String name) async {
      final vm = context.read<HabitFormViewModel>();
      return vm.createGroup(name);
    }

    final (hasLoaded, groupId) = context
        .select<HabitFormViewModel, (bool, String?)>(
          (vm) => (vm.hasLoadedGroups, vm.groupState.groupId),
        );

    return HabitEditGroupTile(
      groups: context.read<HabitFormViewModel>().groups,
      currentGroupId: groupId,
      loading: !hasLoaded,
      onSelected: onGroupSelected,
      onCreateGroup: createNewGroup,
    );
  }
}
