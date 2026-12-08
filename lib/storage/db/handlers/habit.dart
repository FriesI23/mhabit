// Copyright 2024 Fries_I23
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import 'package:collection/collection.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:sqflite/sqflite.dart';

import '../../../common/consts.dart';
import '../../../common/types.dart';
import '../../../models/habit_form.dart';
import '../../../models/habit_scoring_mode.dart';
import '../db_cell.dart';
import '../db_helper.dart';
import '../sql.dart';
import '../table.dart';
import 'sync.dart';

part 'habit.g.dart';

/// DB column keys. Mirrored by `HabitExportDataKey`
/// (`lib/models/habit_export.dart`, local JSON backup) and
/// `WebDavSyncHabitKey`
/// (`lib/models/_app_sync_tasks/webdav_app_sync_models.dart`, WebDAV sync).
///
/// {@template habit_color_keys_relationship}
/// These three key sets mirror each other's `color`/`customColor`/
/// `customColorTinted` entries but deliberately do not reference one
/// another — coupling them just because the values happen to match today
/// would tie unrelated wire formats together. When adding, renaming, or
/// removing a color-related field in one, check the other two too.
/// {@endtemplate}
///
/// [colorKeys]/[nullableColorKeys] below are the shared lists the DB-layer
/// call sites spread instead of repeating this trio.
class HabitDBCellKey {
  static const String id = 'id_';
  static const String type = 'type_';
  static const String createT = 'create_t';
  static const String modifyT = 'modify_t';
  static const String uuid = 'uuid';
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
  static const String startDate = 'start_date';
  static const String targetDays = 'target_days';
  static const String keepScoringAfterGoal = 'keep_scoring_after_goal';
  static const String remindCustom = 'remind_cutsom';
  static const String remindQuestion = 'remind_question';
  static const String sortPosition = 'sort_position';
  static const String syncExtras = 'sync_extras';
  static const String groupId = 'group_id';

  /// `color`/`customColor`/`customColorTinted` always travel together as one
  /// semantic unit: a habit's color is either a built-in `color` code, or a
  /// `customColor` ARGB value (with `customColorTinted` as its only
  /// modifier). Any "which columns" list should spread this constant instead
  /// of listing the three keys individually, so a future color-related field
  /// only needs to be added here.
  static const List<String> colorKeys = [color, customColor, customColorTinted];

  /// Subset of [colorKeys]: only the nullable fields that must be explicitly
  /// cleared when switching back to a built-in color. Used for
  /// `updateExistHabit`'s `includeNullKeys` — `color` itself doesn't belong
  /// here, since it's legitimately left null/unprovided when an update only
  /// touches unrelated fields.
  static const List<String> nullableColorKeys = [
    customColor,
    customColorTinted,
  ];
}

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
@CopyWith(skipFields: true)
class HabitDBCell with DBCell {
  @JsonKey(name: HabitDBCellKey.id)
  final DBID? id;
  @JsonKey(name: HabitDBCellKey.type)
  final int? type;
  @JsonKey(name: HabitDBCellKey.createT)
  final int? createT;
  @JsonKey(name: HabitDBCellKey.modifyT)
  final int? modifyT;
  @JsonKey(name: HabitDBCellKey.uuid)
  final HabitUUID? uuid;
  @JsonKey(name: HabitDBCellKey.status)
  final int? status;
  @JsonKey(name: HabitDBCellKey.name)
  final String? name;
  @JsonKey(name: HabitDBCellKey.desc)
  final String? desc;
  @JsonKey(name: HabitDBCellKey.color)
  final int? color;
  @JsonKey(name: HabitDBCellKey.customColor)
  final int? customColor;
  @JsonKey(name: HabitDBCellKey.customColorTinted)
  final int? customColorTinted;
  @JsonKey(name: HabitDBCellKey.dailyGoal)
  final num? dailyGoal;
  @JsonKey(name: HabitDBCellKey.dailyGoalUnit)
  final String? dailyGoalUnit;
  @JsonKey(name: HabitDBCellKey.dailyGoalExtra)
  final num? dailyGoalExtra;
  @JsonKey(name: HabitDBCellKey.freqType)
  final int? freqType;
  @JsonKey(name: HabitDBCellKey.freqCustom)
  final String? freqCustom;
  @JsonKey(name: HabitDBCellKey.startDate)
  final int? startDate;
  @JsonKey(name: HabitDBCellKey.targetDays)
  final int? targetDays;
  @JsonKey(name: HabitDBCellKey.keepScoringAfterGoal)
  final int? keepScoringAfterGoal;
  @JsonKey(name: HabitDBCellKey.remindCustom)
  final String? remindCustom;
  @JsonKey(name: HabitDBCellKey.remindQuestion)
  final String? remindQuestion;
  @JsonKey(name: HabitDBCellKey.sortPosition)
  final HabitSortPostion? sortPosition;
  @JsonKey(name: HabitDBCellKey.syncExtras)
  final String? syncExtras;
  @JsonKey(name: HabitDBCellKey.groupId)
  final String? groupId;

  const HabitDBCell({
    this.id,
    this.type,
    this.createT,
    this.modifyT,
    this.uuid,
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
    this.startDate,
    this.targetDays,
    this.keepScoringAfterGoal,
    this.remindCustom,
    this.remindQuestion,
    this.sortPosition,
    this.syncExtras,
    this.groupId,
  });

  factory HabitDBCell.fromJson(Map<String, Object?> cell) =>
      _$HabitDBCellFromJson(cell);

  @override
  Map<String, Object?> toJson() => _$HabitDBCellToJson(this);
}

extension HabitDBCellScoringMode on HabitDBCell {
  HabitScoringMode get scoringMode =>
      HabitScoringMode.fromDBCode(keepScoringAfterGoal);
}

class HabitDBHelper extends DBHelperHandler {
  const HabitDBHelper(super.helper);

  @override
  String get table => TableName.habits;

  String get syncTable => TableName.sync;

  Future<int> insertNewHabit(HabitDBCell habit) {
    assert(habit.uuid != null);

    return db.transaction((db) async {
      final result = await db.insert(table, habit.toJson());
      if (result > 0) {
        await db.insert(
          syncTable,
          SyncDBCell.genFromHabit(habit).toJson(),
          conflictAlgorithm: ConflictAlgorithm.rollback,
        );
      }
      return result;
    });
  }

  Future<int> updateExistHabit(
    HabitDBCell habit, {
    List includeNullKeys = const [],
  }) async {
    assert(habit.uuid != null);

    final habitUUID = habit.uuid!;
    final dbMap = habit.toJson();
    for (var key in includeNullKeys) {
      if (!dbMap.containsKey(key)) dbMap[key] = null;
    }

    return db.transaction((db) async {
      final result = await db.update(
        table,
        dbMap,
        where: "${HabitDBCellKey.uuid} = ?",
        whereArgs: [habitUUID],
      );
      await db.rawUpdate(
        CustomSql.increaseHabitSyncDirtySql(
          conflictAlgorithm: ConflictAlgorithm.rollback,
        ),
        [habitUUID],
      );
      return result;
    });
  }

  Future<void> updateSelectedHabitsSortPostion(
    List<HabitUUID> uuidList,
    List<num> posList,
  ) async {
    assert(uuidList.length == posList.length, true);

    db.transaction((db) async {
      final batch = db.batch();
      uuidList.forEachIndexed((index, uuid) {
        batch.update(
          table,
          {HabitDBCellKey.sortPosition: posList[index]},
          where: "${HabitDBCellKey.uuid} = ?",
          whereArgs: [uuid],
          conflictAlgorithm: ConflictAlgorithm.rollback,
        );
      });
      batch.rawUpdate(
        CustomSql.increaseMultiHabitsSyncDirtySql(
          count: uuidList.length,
          conflictAlgorithm: ConflictAlgorithm.rollback,
        ),
        uuidList,
      );
      await batch.commit();
    }, exclusive: true);
  }

  Future<void> updateSelectedHabitsGroupId(
    List<HabitUUID> uuidList,
    List<String?> groupIdList,
  ) async {
    assert(uuidList.length == groupIdList.length, true);

    db.transaction((db) async {
      final batch = db.batch();
      uuidList.forEachIndexed((index, uuid) {
        batch.update(
          table,
          {HabitDBCellKey.groupId: groupIdList[index]},
          where: "${HabitDBCellKey.uuid} = ?",
          whereArgs: [uuid],
          conflictAlgorithm: ConflictAlgorithm.rollback,
        );
      });
      batch.rawUpdate(
        CustomSql.increaseMultiHabitsSyncDirtySql(
          count: uuidList.length,
          conflictAlgorithm: ConflictAlgorithm.rollback,
        ),
        uuidList,
      );
      await batch.commit();
    }, exclusive: true);
  }

  Future<int> updateSelectedHabitStatus(
    List<HabitUUID> uuidList,
    HabitStatus newStatus,
  ) {
    return db.transaction((db) async {
      final result = await db.update(
        table,
        {HabitDBCellKey.status: newStatus.dbCode},
        where:
            "${HabitDBCellKey.uuid} "
            "IN (${uuidList.map((e) => '?').join(', ')})",
        whereArgs: uuidList,
      );
      if (result > 0) {
        await db.rawUpdate(
          CustomSql.increaseMultiHabitsSyncDirtySql(
            count: uuidList.length,
            conflictAlgorithm: ConflictAlgorithm.rollback,
          ),
          uuidList,
        );
      }
      return result;
    });
  }

  Future<HabitDBCell?> queryHabitByDBID(DBID dbid) {
    return db
        .query(
          table,
          where: "${HabitDBCellKey.id} = ?",
          whereArgs: [dbid],
          limit: 1,
        )
        .then((value) => value.isEmpty ? null : HabitDBCell.fromJson(value[0]));
  }

  Future<HabitDBCell?> queryHabitByUUID(HabitUUID uuid) {
    return db
        .query(
          table,
          where: "${HabitDBCellKey.uuid} = ?",
          whereArgs: [uuid],
          limit: 1,
        )
        .then((value) => value.isEmpty ? null : HabitDBCell.fromJson(value[0]));
  }

  static const _loadHabitDetailColums = [
    HabitDBCellKey.id,
    HabitDBCellKey.uuid,
    HabitDBCellKey.type,
    HabitDBCellKey.name,
    HabitDBCellKey.desc,
    ...HabitDBCellKey.colorKeys,
    HabitDBCellKey.dailyGoal,
    HabitDBCellKey.dailyGoalUnit,
    HabitDBCellKey.dailyGoalExtra,
    HabitDBCellKey.targetDays,
    HabitDBCellKey.keepScoringAfterGoal,
    HabitDBCellKey.freqType,
    HabitDBCellKey.freqCustom,
    HabitDBCellKey.startDate,
    HabitDBCellKey.status,
    HabitDBCellKey.remindCustom,
    HabitDBCellKey.remindQuestion,
    HabitDBCellKey.sortPosition,
    HabitDBCellKey.createT,
    HabitDBCellKey.modifyT,
    HabitDBCellKey.groupId,
  ];

  Future<HabitDBCell?> loadHabitDetail(HabitUUID uuid) async {
    final results = await db.query(
      table,
      columns: _loadHabitDetailColums,
      where: "${HabitDBCellKey.uuid} = ?",
      whereArgs: [uuid],
      limit: 1,
    );
    return results.isEmpty ? null : HabitDBCell.fromJson(results[0]);
  }

  static const _loadHabitAboutDataCollectionColumns = [
    HabitDBCellKey.id,
    HabitDBCellKey.uuid,
    HabitDBCellKey.type,
    HabitDBCellKey.name,
    ...HabitDBCellKey.colorKeys,
    HabitDBCellKey.dailyGoal,
    HabitDBCellKey.dailyGoalExtra,
    HabitDBCellKey.targetDays,
    HabitDBCellKey.keepScoringAfterGoal,
    HabitDBCellKey.freqType,
    HabitDBCellKey.freqCustom,
    HabitDBCellKey.startDate,
    HabitDBCellKey.remindCustom,
    HabitDBCellKey.remindQuestion,
    HabitDBCellKey.status,
    HabitDBCellKey.sortPosition,
    HabitDBCellKey.createT,
    HabitDBCellKey.groupId,
  ];

  Future<Iterable<HabitDBCell>> loadHabitAboutDataCollection({
    List<HabitUUID>? uuidFilter,
    List<String>? columns,
  }) async {
    final statusList = loadedHabitStatus.map((e) => e.dbCode).toList();

    final whereClauses = [
      "${HabitDBCellKey.status} IN (${statusList.map((e) => '?').join(', ')})",
    ];
    final whereArgs = <dynamic>[...statusList];

    if (uuidFilter != null && uuidFilter.isNotEmpty) {
      whereClauses.add(
        "${HabitDBCellKey.uuid} IN (${uuidFilter.map((e) => '?').join(', ')})",
      );
      whereArgs.addAll(uuidFilter);
    }

    final result = await db.query(
      table,
      columns: columns ?? _loadHabitAboutDataCollectionColumns,
      where: whereClauses.join(' AND '),
      whereArgs: whereArgs,
    );

    return result.map(HabitDBCell.fromJson);
  }

  Future<Iterable<HabitDBCell>> loadHabitsExportData(
    List<HabitUUID> uuidList,
  ) async {
    if (uuidList.isEmpty) return const [];

    final results = await db.query(
      table,
      where:
          "${HabitDBCellKey.uuid} "
          "IN (${uuidList.map((e) => '?').join(', ')}) ",
      whereArgs: uuidList,
      orderBy: HabitDBCellKey.sortPosition,
    );
    return results.map(HabitDBCell.fromJson);
  }

  Future<Iterable<HabitDBCell>> loadAllHabitExportData() async {
    final results = await db.query(table, orderBy: HabitDBCellKey.sortPosition);
    return results.map(HabitDBCell.fromJson);
  }
}
