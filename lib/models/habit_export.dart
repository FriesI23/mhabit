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

import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

import '../common/types.dart';
import '../storage/db/handlers/habit.dart';
import '../storage/db/handlers/record.dart';
import 'common.dart';
import 'habit_scoring_mode.dart';

part 'habit_export.g.dart';

class RecordExportDataKey {
  static const String recordDate = 'record_date';
  static const String recordType = 'record_type';
  static const String recordValue = 'record_value';
  static const String createT = 'create_t';
  static const String modifyT = 'modify_t';
  static const String reason = 'reason';
  static const String isDeleted = 'is_deleted';
}

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
@CopyWith(skipFields: true)
class RecordExportData implements JsonAdaptor {
  @JsonKey(name: RecordExportDataKey.recordDate)
  final int? recordDate;
  @JsonKey(name: RecordExportDataKey.recordType)
  final int? recordType;
  @JsonKey(name: RecordExportDataKey.recordValue)
  final num? recordValue;
  @JsonKey(name: RecordExportDataKey.createT)
  final int? createT;
  @JsonKey(name: RecordExportDataKey.modifyT)
  final int? modifyT;
  @JsonKey(name: RecordExportDataKey.reason)
  final String? reason;
  @JsonKey(name: RecordExportDataKey.isDeleted, defaultValue: false)
  final bool isDeleted;

  const RecordExportData({
    this.recordDate,
    this.recordType,
    this.recordValue,
    this.createT,
    this.modifyT,
    this.reason,
    this.isDeleted = false,
  });

  RecordExportData.fromHabitDBCell(RecordDBCell cell)
    : recordDate = cell.recordDate,
      recordType = cell.recordType,
      recordValue = cell.recordValue,
      createT = cell.createT,
      modifyT = cell.modifyT,
      reason = cell.reason,
      isDeleted = cell.deleted;

  factory RecordExportData.fromJson(dynamic json) =>
      _$RecordExportDataFromJson(json);

  RecordDBCell toRecordDBCell() => RecordDBCell(
    recordDate: recordDate,
    recordType: recordType,
    recordValue: recordValue,
    createT: createT,
    modifyT: modifyT,
    reason: reason,
    isDeleted: const RecordDeletionCodec().encode(isDeleted),
  );

  @override
  Map<String, dynamic> toJson() => _$RecordExportDataToJson(this);
}

/// Local JSON backup export/import keys. Mirrors color-related entries in
/// [HabitDBCellKey] (`lib/storage/db/handlers/habit.dart`) and
/// `WebDavSyncHabitKey`
/// (`lib/models/_app_sync_tasks/webdav_app_sync_models.dart`).
///
/// {@macro habit_color_keys_relationship}
class HabitExportDataKey {
  static const String createT = 'create_t';
  static const String modifyT = 'modify_t';
  static const String type = 'type';
  static const String status = 'status';
  static const String name = 'name';
  static const String desc = 'desc';
  static const String color = 'color';
  static const String customColor = 'custom_color';
  static const String customColorTinted = 'custom_color_tinted';
  static const String dailyGoal = 'daily_goal';
  static const String dailyGoalUnit = 'daily_goal_unit';
  static const String dailyGoalExtra = 'daily_goal_extra';
  static const String freqType = 'freq_type';
  static const String freqCustom = 'freq_custom';
  static const String reminder = 'reminder';
  static const String reminderQuest = 'reminder_quest';
  static const String startDate = 'start_date';
  static const String targetDays = 'target_days';
  static const String keepScoringAfterGoal = 'keep_scoring_after_goal';
  static const String sortPosition = 'sort_position';
  static const String groupId = 'group_id';
  static const String records = 'records';
}

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
@CopyWith(skipFields: true)
class HabitExportData implements JsonAdaptor {
  @JsonKey(name: HabitExportDataKey.createT)
  final int? createT;
  @JsonKey(name: HabitExportDataKey.modifyT)
  final int? modifyT;
  @JsonKey(name: HabitExportDataKey.type)
  final int? type;
  @JsonKey(name: HabitExportDataKey.status)
  final int? status;
  @JsonKey(name: HabitExportDataKey.name)
  final String? name;
  @JsonKey(name: HabitExportDataKey.desc)
  final String? desc;
  @JsonKey(name: HabitExportDataKey.color)
  final int? color;
  @JsonKey(name: HabitExportDataKey.customColor)
  final int? customColor;
  @JsonKey(name: HabitExportDataKey.customColorTinted)
  final int? customColorTinted;
  @JsonKey(name: HabitExportDataKey.dailyGoal)
  final num? dailyGoal;
  @JsonKey(name: HabitExportDataKey.dailyGoalUnit)
  final String? dailyGoalUnit;
  @JsonKey(name: HabitExportDataKey.dailyGoalExtra)
  final num? dailyGoalExtra;
  @JsonKey(name: HabitExportDataKey.freqType)
  final int? freqType;
  @JsonKey(name: HabitExportDataKey.freqCustom)
  final String? freqCustom;
  @JsonKey(name: HabitExportDataKey.reminder)
  final String? reminder;
  @JsonKey(name: HabitExportDataKey.reminderQuest)
  final String? reminderQuest;
  @JsonKey(name: HabitExportDataKey.startDate)
  final int? startDate;
  @JsonKey(name: HabitExportDataKey.targetDays)
  final int? targetDays;
  @JsonKey(name: HabitExportDataKey.keepScoringAfterGoal, defaultValue: false)
  final bool keepScoringAfterGoal;
  @JsonKey(name: HabitExportDataKey.groupId)
  final String? groupId;
  @JsonKey(name: HabitExportDataKey.records, toJson: _recordsToJson)
  final List<RecordExportData> records;

  const HabitExportData({
    this.createT,
    this.modifyT,
    this.type,
    this.status,
    this.name,
    this.desc,
    this.color,
    this.customColor,
    this.customColorTinted,
    this.dailyGoal,
    this.dailyGoalUnit,
    this.dailyGoalExtra,
    this.freqType,
    this.freqCustom,
    this.reminder,
    this.reminderQuest,
    this.startDate,
    this.targetDays,
    this.keepScoringAfterGoal = false,
    this.groupId,
    this.records = const [],
  });

  HabitExportData.fromHabitDBCell(HabitDBCell cell, {this.records = const []})
    : createT = cell.createT,
      modifyT = cell.modifyT,
      type = cell.type,
      status = cell.status,
      name = cell.name,
      desc = cell.desc,
      color = cell.color,
      customColor = cell.customColor,
      customColorTinted = cell.customColorTinted,
      dailyGoal = cell.dailyGoal,
      dailyGoalUnit = cell.dailyGoalUnit,
      dailyGoalExtra = cell.dailyGoalExtra,
      freqType = cell.freqType,
      freqCustom = cell.freqCustom,
      reminder = cell.remindCustom,
      reminderQuest = cell.remindQuestion,
      startDate = cell.startDate,
      targetDays = cell.targetDays,
      keepScoringAfterGoal = cell.scoringMode.keepsScoringAfterGoal,
      groupId = cell.groupId;

  factory HabitExportData.fromJson(dynamic json) =>
      _$HabitExportDataFromJson(json);

  HabitDBCell toHabitDBCell() => HabitDBCell(
    createT: createT,
    modifyT: modifyT,
    type: type,
    status: status,
    name: name,
    desc: desc,
    color: color,
    customColor: customColor,
    customColorTinted: customColorTinted,
    dailyGoal: dailyGoal,
    dailyGoalUnit: dailyGoalUnit,
    dailyGoalExtra: dailyGoalExtra,
    freqType: freqType,
    freqCustom: freqCustom,
    remindCustom: reminder,
    remindQuestion: reminderQuest,
    startDate: startDate,
    targetDays: targetDays,
    keepScoringAfterGoal: HabitScoringMode.fromKeepScoringAfterGoal(
      keepScoringAfterGoal,
    ).dbCode,
    groupId: groupId,
  );

  @override
  Map<String, dynamic> toJson() => _$HabitExportDataToJson(this);

  Iterable<RecordDBCell> getRecordDBCells() =>
      records.map((e) => e.toRecordDBCell());

  static List<Map<String, dynamic>> _recordsToJson(
    List<RecordExportData> records,
  ) {
    return records.map((e) => e.toJson()).toList();
  }
}

abstract class HabitExporter {
  Future<Iterable<HabitExportData>> exportData({bool withRecords = true});

  factory HabitExporter(
    HabitDBHelper helper,
    RecordDBHelper recordDBHelper, {
    List<HabitUUID>? uuidList,
  }) {
    if (uuidList != null) {
      return HabitExporterImpl(helper, recordDBHelper, uuidList: uuidList);
    }
    return HabitExportAll(helper, recordDBHelper);
  }
}

mixin HabitExporterMixin {
  Map<DBID, HabitExportData> buildExportDataMap(
    Iterable<HabitDBCell> habits,
    Iterable<RecordDBCell> records,
  ) {
    final results = <DBID, HabitExportData>{};

    for (var cell in habits) {
      final habit = HabitExportData.fromHabitDBCell(cell, records: []);
      if (cell.id != null) results[cell.id!] = habit;
    }

    for (var cell in records) {
      final record = RecordExportData.fromHabitDBCell(cell);
      if (results.containsKey(cell.parentId)) {
        results[cell.parentId]?.records.add(record);
      }
    }

    return results;
  }
}

class HabitExporterImpl with HabitExporterMixin implements HabitExporter {
  final List<HabitUUID> uuidList;
  final HabitDBHelper helper;
  final RecordDBHelper recordDBHelper;

  const HabitExporterImpl(
    this.helper,
    this.recordDBHelper, {
    this.uuidList = const [],
  });

  @override
  Future<Iterable<HabitExportData>> exportData({
    bool withRecords = true,
  }) async {
    final loadHabitsTask = helper.loadHabitsExportData(uuidList);
    final loadRecordsTask = withRecords
        ? recordDBHelper.loadRecordsExportData(uuidList)
        : Future.value(const <RecordDBCell>[]);
    final habits = await loadHabitsTask;
    final records = await loadRecordsTask;
    return buildExportDataMap(habits, records).values;
  }
}

class HabitExportAll with HabitExporterMixin implements HabitExporter {
  final HabitDBHelper helper;
  final RecordDBHelper recordDBHelper;

  const HabitExportAll(this.helper, this.recordDBHelper);

  @override
  Future<Iterable<HabitExportData>> exportData({
    bool withRecords = true,
  }) async {
    final loadHabitsTask = helper.loadAllHabitExportData();
    final loadRecordsTask = withRecords
        ? recordDBHelper.loadAllRecordsExportData()
        : Future.value(const <RecordDBCell>[]);
    final habits = await loadHabitsTask;
    final records = await loadRecordsTask;

    return buildExportDataMap(habits, records).values;
  }
}
