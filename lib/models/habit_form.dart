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

import 'dart:convert';

import 'package:flutter/widgets.dart' show IconData;
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:json_annotation/json_annotation.dart';

import '../common/consts.dart';
import '../common/enums.dart';
import '../common/types.dart';
import '../l10n/localizations.dart';
import '../storage/db/handlers/habit.dart';
import '../utils/app_clock.dart';
import 'habit_color.dart';
import 'habit_color_type.dart';
import 'habit_daily_goal.dart';
import 'habit_display.dart';
import 'habit_freq.dart';
import 'habit_reminder.dart';
import 'habit_scoring_mode.dart';

export 'habit_color_type.dart';

@JsonEnum(valueField: 'code')
enum HabitType implements EnumWithDBCode {
  unknown(code: 0),
  normal(code: 1),
  negative(code: 2);

  final int code;

  const HabitType({required this.code});

  @override
  int get dbCode => code;

  static HabitType? getFromDBCode(
    int dbCode, {
    HabitType? withDefault = HabitType.unknown,
  }) => HabitType.values.byDBCode(dbCode, withDefault: withDefault);

  static String getHabitTypeName(HabitType type, [L10n? l10n]) {
    switch (type) {
      case HabitType.unknown:
        return '';
      case HabitType.normal:
        return l10n?.habitEdit_habitType_positiveText ?? "Positive";
      case HabitType.negative:
        return l10n?.habitEdit_habitType_negativeText ?? "Negative";
    }
  }

  static IconData getHabitTypeFlagIcon(HabitType type) {
    switch (type) {
      case HabitType.unknown:
      case HabitType.normal:
        return MdiIcons.circleOutline;
      case HabitType.negative:
        return MdiIcons.circleOffOutline;
    }
  }

  String getTypeName([L10n? l10n]) => HabitType.getHabitTypeName(this, l10n);

  IconData get icon => HabitType.getHabitTypeFlagIcon(this);
}

@JsonEnum(valueField: 'code')
enum HabitStatus implements EnumWithDBCode<HabitStatus> {
  unknown(code: 0),
  activated(code: 1),
  deleted(code: 2),
  archived(code: 3);

  final int code;

  const HabitStatus({required this.code});

  @override
  int get dbCode => code;

  static HabitStatus? getFromDBCode(
    int dbCode, {
    HabitStatus? withDefault = HabitStatus.unknown,
  }) => HabitStatus.values.byDBCode(dbCode, withDefault: withDefault);
}

@JsonEnum(valueField: 'code')
enum HabitFrequencyType implements EnumWithDBCode<HabitRecordStatus> {
  unknown(code: 0),
  weekly(code: 1),
  monthly(code: 2),
  custom(code: 3);

  final int code;

  const HabitFrequencyType({required this.code});

  @override
  int get dbCode => code;

  static HabitFrequencyType? getFromDBCode(
    int dbCode, {
    HabitFrequencyType? withDefault = HabitFrequencyType.unknown,
  }) => HabitFrequencyType.values.byDBCode(dbCode, withDefault: withDefault);
}

@JsonEnum(valueField: 'code')
enum HabitRecordStatus implements EnumWithDBCode<HabitRecordStatus> {
  unknown(code: 0),
  done(code: 1),
  skip(code: 2);

  final int code;

  const HabitRecordStatus({required this.code});

  @override
  int get dbCode => code;

  static HabitRecordStatus? getFromDBCode(
    int dbCode, {
    HabitRecordStatus? withDefault = HabitRecordStatus.unknown,
  }) => HabitRecordStatus.values.byDBCode(dbCode, withDefault: withDefault);
}

enum HabitDailyComplateStatus { zero, ok, goodjob, tryhard, noeffect }

class HabitForm {
  String name;
  HabitType type;

  /// The only color property on this model. There is no separate
  /// `colorType`/`customColor` pair here: those are raw persistence fields
  /// owned by `HabitDBCell`, and only [HabitColor.fromRaw]/the
  /// `dbColorType`/`dbCustomColor` getters are allowed to unpack [color]
  /// back into that shape, at the DB conversion boundary.
  HabitColor color;
  HabitDailyGoalData dailyGoal;
  HabitFrequency frequency;
  HabitStartDate startDate;
  int targetDays;
  HabitScoringMode scoringMode;
  String? desc;
  HabitReminder? reminder;
  String? reminderQuest;
  String? groupId;
  final HabitDisplayEditMode editMode;
  final HabitDisplayEditParams? editParams;

  HabitForm({
    required this.name,
    required this.type,
    required this.color,
    required this.dailyGoal,
    required this.frequency,
    required this.startDate,
    required this.targetDays,
    this.scoringMode = HabitScoringMode.lockAtGoal,
    this.desc,
    this.reminder,
    this.reminderQuest,
    this.groupId,
    this.editMode = HabitDisplayEditMode.create,
    this.editParams,
  });

  HabitForm._fromHabitDBCell({
    required this.name,
    required this.type,
    required this.color,
    required this.dailyGoal,
    required this.frequency,
    required this.startDate,
    required this.targetDays,
    required this.scoringMode,
    this.desc,
    this.reminder,
    this.reminderQuest,
    this.groupId,
    required this.editMode,
    required this.editParams,
  });

  HabitForm.empty({
    HabitType type = defaultHabitType,
    HabitColorType colorType = defaultHabitColorType,
  }) : this(
         name: '',
         type: type,
         color: HabitColor.builtIn(colorType),
         startDate: HabitStartDate.dateTime(AppClock().now()),
         frequency: HabitFrequency.daily,
         dailyGoal: HabitDailyGoalData(type: type),
         targetDays: defaultHabitTargetDays,
         desc: '',
       );

  factory HabitForm.fromHabitDBCell(
    HabitDBCell cell, {
    required HabitDisplayEditMode editMode,
    HabitDisplayEditParams? editParams,
  }) {
    assert(
      cell.name != null &&
          cell.type != null &&
          cell.color != null &&
          cell.freqCustom != null &&
          cell.startDate != null,
    );
    final name = cell.name!;
    final type = HabitType.getFromDBCode(cell.type!)!;
    final dailyGoal = HabitDailyGoalData(
      type: type,
      dailyGoal: cell.dailyGoal,
      dailyGoalUnit: cell.dailyGoalUnit,
      dailyGoalExtra: cell.dailyGoalExtra,
    );
    final frequency = HabitFrequency.fromJson({
      "type": cell.freqType,
      "args": jsonDecode(cell.freqCustom!),
    });
    final startDate = HabitStartDate.fromEpochDay(cell.startDate!);
    final targetDays = cell.targetDays!;
    final reminder = cell.remindCustom != null
        ? HabitReminder.fromJson(jsonDecode(cell.remindCustom!))
        : null;
    return HabitForm._fromHabitDBCell(
      name: name,
      type: type,
      color: HabitColor.fromRaw(
        colorType: HabitColorType.getFromDBCode(cell.color!)!,
        customColor: cell.customColor,
        customColorTinted: cell.customColorTinted,
      ),
      dailyGoal: dailyGoal,
      frequency: frequency,
      startDate: startDate,
      targetDays: targetDays,
      scoringMode: cell.scoringMode,
      desc: cell.desc,
      reminder: reminder,
      reminderQuest: cell.remindQuestion,
      groupId: cell.groupId,
      editMode: editMode,
      editParams: editParams,
    );
  }

  @override
  String toString() {
    return 'HabitForm(name=$name,type=$type,color=$color,'
        'dailyGoal=$dailyGoal,frequency=$frequency,'
        'startDate=$startDate,targetDays=$targetDays,desc=$desc,'
        'reminder=$reminder,reminderQuest=$reminderQuest,editMode=$editMode,'
        'editParams=$editParams)';
  }
}
