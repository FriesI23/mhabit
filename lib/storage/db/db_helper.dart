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

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../assets/assets.dart';
import '../../common/async.dart';
import '../../common/consts.dart';
import '../../common/global.dart';
import '../../common/types.dart';
import '../../common/utils.dart';
import '../../logging/helper.dart';
import '../../logging/logger_stack.dart';
import '../../models/group.dart';
import '../../models/habit_scoring_mode.dart';
import '../../utils/app_path_provider.dart';
import '../utils.dart';
import 'handlers/habit.dart';
import 'handlers/record.dart';
import 'handlers/sync.dart';
import 'sql.dart';
import 'table.dart';

extension DBInitExtension on Database {
  Batch batchLines(String data, [Batch? batch]) {
    final lineBatch = batch ?? this.batch();
    const LineSplitter()
        .convert(data)
        .where((s) => s.isNotEmpty)
        .forEach(lineBatch.execute);
    return lineBatch;
  }
}

abstract interface class DBHelper implements AsyncInitialization {
  Database get db;

  factory DBHelper() => _DBHelper();

  @override
  Future init({bool reinit = false});

  void dispose();
}

class _DBHelper implements DBHelper {
  static const Set<TargetPlatform> useffiPlafroms = {
    TargetPlatform.linux,
    TargetPlatform.windows,
  };

  Database? _db;

  @override
  Database get db => _db!;

  _DBHelper();

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(await getSqlFromFile(Assets.sql.mhHabits));
    await db.execute(await getSqlFromFile(Assets.sql.mhRecords));
    await db.execute(await getSqlFromFile(Assets.sql.mhGroups));
    await db.execute(await getSqlFromFile(Assets.sql.mhSync));
    final indexesBatch = db.batch();
    await Future.wait([
          getSqlFromFile(Assets.sql.indexes),
          getSqlFromFile(Assets.sql.mhSyncIndexes),
        ])
        .then((dataList) {
          for (var data in dataList) {
            db.batchLines(data, indexesBatch);
          }
        })
        .whenComplete(indexesBatch.commit);
    await db.execute(CustomSql.autoUpdateHabitsModifyTimeTrigger);
    await db.execute(CustomSql.autoUpdateGroupsModifyTimeTrigger);
    await db.execute(CustomSql.autoUpdateRecordsModifyTimeTrigger);
    await db.execute(CustomSql.autoAddSortPostionWhenAddNewHabit);
    await db.execute(CustomSql.autoAddSortPostionWhenAddNewGroup);
    await db.execute(CustomSql.autoUpdateSyncModifyTimeTrigger);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      final tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.records})',
      );
      if (!tableInfo.any(
        (column) => column['name'] == RecordDBCellKey.reason,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.records} "
          "ADD COLUMN ${RecordDBCellKey.reason} TEXT NOT NULL DEFAULT ''",
        );
      }
    }
    if (oldVersion < 3) {
      final tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.habits})',
      );
      if (!tableInfo.any(
        (column) => column['name'] == HabitDBCellKey.dailyGoalExtra,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN ${HabitDBCellKey.dailyGoalExtra} REAL",
        );
      }
    }
    if (oldVersion < 4) {
      await db.execute(await getSqlFromFile(Assets.sql.mhSync));
      await db
          .batchLines(await getSqlFromFile(Assets.sql.mhSyncIndexes))
          .commit();
      await db.execute(CustomSql.autoUpdateSyncModifyTimeTrigger);
      await db
          .execute(CustomSql.rmAutoAddSortPostionWhenAddNewHabitTrigger)
          .then((_) => db.execute(CustomSql.autoAddSortPostionWhenAddNewHabit));
      final mh = DatabaseToV4MigrateHelper(db);
      await mh.reCalcHabitRecordUUIDs();
      await mh.initSyncTable();
    }
    if (oldVersion < 5) {
      final tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.habits})',
      );
      if (!tableInfo.any(
        (column) => column['name'] == HabitDBCellKey.customColor,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN ${HabitDBCellKey.customColor} INTEGER",
        );
      }
      if (!tableInfo.any(
        (column) => column['name'] == HabitDBCellKey.customColorTinted,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN ${HabitDBCellKey.customColorTinted} INTEGER",
        );
      }
    }
    if (oldVersion < 6) {
      final tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.habits})',
      );
      if (!tableInfo.any(
        (column) => column['name'] == HabitDBCellKey.syncExtras,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN ${HabitDBCellKey.syncExtras} TEXT",
        );
      }
    }
    if (oldVersion < 7) {
      // 1. ALTER mh_habits ADD group_id
      final habitsTableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.habits})',
      );
      if (!habitsTableInfo.any(
        (column) => column['name'] == HabitDBCellKey.groupId,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN ${HabitDBCellKey.groupId} TEXT",
        );
      }

      // 2. Create mh_groups table
      await db.execute(await getSqlFromFile(Assets.sql.mhGroups));
      await db.execute(CustomSql.autoUpdateGroupsModifyTimeTrigger);
      await db.execute(CustomSql.autoAddSortPostionWhenAddNewGroup);

      // 2a. ALTER mh_groups ADD tint columns (for DBs created before
      // custom_color / custom_color_tinted were added to mh_groups.sql)
      final groupsTableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.groups})',
      );
      if (!groupsTableInfo.any(
        (column) => column['name'] == GroupDBCellKey.customColor,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.groups} "
          "ADD COLUMN ${GroupDBCellKey.customColor} INTEGER",
        );
      }
      if (!groupsTableInfo.any(
        (column) => column['name'] == GroupDBCellKey.customColorTinted,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.groups} "
          "ADD COLUMN ${GroupDBCellKey.customColorTinted} INTEGER",
        );
      }

      // 3. ALTER mh_sync ADD group_uuid
      final syncTableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.sync})',
      );
      if (!syncTableInfo.any(
        (column) => column['name'] == SyncDbCellKey.groupUUID,
      )) {
        await db.execute(
          "ALTER TABLE ${TableName.sync} "
          "ADD COLUMN ${SyncDbCellKey.groupUUID} TEXT",
        );
      }
    }
    if (oldVersion < 8) {
      final columns = await db.rawQuery("PRAGMA table_info('mh_groups')");
      final hasSortPosition = columns.any((c) => c['name'] == 'sort_position');
      if (!hasSortPosition) {
        await db.execute(
          "ALTER TABLE mh_groups ADD COLUMN sort_position REAL NOT NULL DEFAULT 9e999",
        );
        // Backfill existing groups: sort_position ← id_
        await db.execute(
          "UPDATE mh_groups SET sort_position = id_ WHERE sort_position = 9e999",
        );
      }
      await db
          .execute(CustomSql.rmAutoAddSortPostionWhenAddNewGroupTrigger)
          .then((_) => db.execute(CustomSql.autoAddSortPostionWhenAddNewGroup));
    }
    if (oldVersion < 9) {
      for (final table in [TableName.groups, TableName.records]) {
        final columns = await db.rawQuery('PRAGMA table_info($table)');
        if (!columns.any((column) => column['name'] == 'sync_extras')) {
          await db.execute('ALTER TABLE $table ADD COLUMN sync_extras TEXT');
        }
      }
    }
    if (oldVersion < 10) {
      await DatabaseToV10MigrateHelper(db).migrate();
    }
    if (oldVersion < 11) {
      await _migrateHabitScoringMode(db);
    }
  }

  Future<void> _migrateHabitScoringMode(Database db) async {
    const key = HabitDBCellKey.keepScoringAfterGoal;
    final columns = await db.rawQuery('PRAGMA table_info(${TableName.habits})');
    if (columns.any((column) => column['name'] == key)) return;

    await db.execute(
      'ALTER TABLE ${TableName.habits} ADD COLUMN $key INTEGER NOT NULL '
      'DEFAULT ${HabitScoringMode.lockAtGoal.dbCode}',
    );
    final rows = await db.query(
      TableName.habits,
      columns: [HabitDBCellKey.uuid, HabitDBCellKey.syncExtras],
      where: '${HabitDBCellKey.syncExtras} IS NOT NULL',
    );
    final batch = db.batch();
    for (final row in rows) {
      final raw = row[HabitDBCellKey.syncExtras];
      if (raw is! String) continue;
      final Object? decoded;
      try {
        decoded = jsonDecode(raw);
      } on FormatException {
        continue;
      }
      if (decoded is! Map<String, dynamic>) continue;
      final value = decoded[key];
      if (value is! bool) continue;
      decoded.remove(key);
      batch.update(
        TableName.habits,
        {
          key: HabitScoringMode.fromKeepScoringAfterGoal(value).dbCode,
          HabitDBCellKey.syncExtras: decoded.isEmpty
              ? null
              : jsonEncode(decoded),
        },
        where: '${HabitDBCellKey.uuid} = ?',
        whereArgs: [row[HabitDBCellKey.uuid]],
      );
    }
    if (batch.length == 0) return;

    // sqflite runs onUpgrade in a transaction. Keep the original modification
    // timestamps when promoting a field received by an older sync client.
    await db.execute(CustomSql.rmAutoUpdateHabitsModifyTimeTrigger);
    await batch.commit(noResult: true);
    await db.execute(CustomSql.autoUpdateHabitsModifyTimeTrigger);
  }

  Future<Database> _openDB(String dbPath) async {
    return openDatabase(
      dbPath,
      version: appDBVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: (db) async {
        db.execute("PRAGMA foreign_keys = ON");
      },
      singleInstance: false,
    );
  }

  Future<void> _deleteBD(String dbPath) async {
    try {
      await deleteDatabase(dbPath);
      appLog.db.info("Delete db");
    } catch (e) {
      appLog.db.error(
        "error during delete db",
        error: e,
        stackTrace: LoggerStackTrace.from(StackTrace.current),
      );
    }
  }

  Future<void> migrateDatabaseToNewPath() async {
    final dbDirPath = await AppPathProvider().getDatabaseDirPath();
    final dbPath = path.join(dbDirPath, appDBName);
    final rand = Random();
    if (await File(dbPath).exists()) return;
    for (var oldPd in AppPathProvider.olderProviders()) {
      final oldDirPath = await oldPd.getDatabaseDirPath();
      final oldDbFile = File(path.join(oldDirPath, appDBName));
      final magicNum = rand.nextInt(2 << 15 - 1);
      appLog.db.info(
        "migrate db to new path",
        ex: [magicNum, oldDbFile.path, dbPath],
      );
      if (await oldDbFile.exists()) {
        final oldJoFile = File('${oldDbFile.path}-journal');
        await Future.wait<File?>([
              oldDbFile.copy(dbPath),
              oldJoFile.exists().then(
                (value) => value ? oldJoFile.copy('$dbPath-journal') : null,
              ),
            ])
            .then(
              (value) =>
                  appLog.db.info("migrate db to new path done", ex: [magicNum]),
            )
            .onError(
              (error, stackTrace) => appLog.db.fatal(
                "migrate db failed with error",
                ex: [magicNum],
                error: error,
                stackTrace: stackTrace,
              ),
            );
        break;
      }
    }
  }

  @override
  Future init({bool reinit = false}) async {
    if (!reinit && useffiPlafroms.contains(defaultTargetPlatform)) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    await migrateDatabaseToNewPath();
    final String dbPath = path.join(
      await AppPathProvider().getDatabaseDirPath(),
      appDBName,
    );

    Future initNew() async {
      appLog.db.info("local.$runtimeType.init", ex: ["processing"]);
      if (kDebugMode && debugClearDBWhenStart) await _deleteBD(dbPath);
      _db = await _openDB(dbPath);
      appLog.db.info("local.$runtimeType.init", ex: ["done", _db]);
    }

    Future initOld() async {
      appLog.db.info("local.$runtimeType.init", ex: ["re-init processing"]);
      await _db?.close();
      await _deleteBD(dbPath);
      _db = await _openDB(dbPath);
      appLog.db.info("local.$runtimeType.init", ex: ["re-init done"]);
    }

    await (reinit ? initOld() : initNew());
  }

  @override
  void dispose() {
    appLog.db.info("local.$runtimeType.dispose", ex: [_db]);
    final orginDB = _db;
    if (orginDB != null) {
      Future.delayed(const Duration(seconds: 1)).then((_) {
        appLog.db.info("local.$runtimeType.dispose", ex: ["close db", orginDB]);
        if (orginDB.isOpen) orginDB.close();
      });
    }
  }

  @override
  String toString() {
    return "local.$runtimeType(db=$_db)";
  }
}

class DatabaseToV4MigrateHelper {
  final Database db;

  const DatabaseToV4MigrateHelper(this.db);

  /// Add sync entries for all habits and records into sync table
  /// to ensure data enters the synchronization.
  Future<void> initSyncTable() async {
    final stopwatch = Stopwatch()..start();
    appLog.db.warn("DatabaseToV4MigrateHelper.initSyncTable");
    final batch = db.batch();
    final habitDirtyMap = <HabitUUID, int>{};
    await db
        .query(
          TableName.records,
          columns: const [RecordDBCellKey.uuid, RecordDBCellKey.parentUUID],
        )
        .then((result) {
          for (var cell in result.map(RecordDBCell.fromJson)) {
            batch.insert(
              TableName.sync,
              SyncDBCell.genFromRecord(cell).toJson(),
              conflictAlgorithm: ConflictAlgorithm.ignore,
            );
            final habitUUID = cell.parentUUID!;
            habitDirtyMap[habitUUID] = (habitDirtyMap[habitUUID] ?? 1) + 1;
          }
        });
    await db.query(TableName.habits, columns: const [HabitDBCellKey.uuid]).then(
      (result) {
        for (var cell in result.map(HabitDBCell.fromJson)) {
          batch.insert(
            TableName.sync,
            SyncDBCell.genFromHabit(cell)
                .copyWith(dirtyTotal: habitDirtyMap[cell.uuid] ?? 1)
                .toJson(),
            conflictAlgorithm: ConflictAlgorithm.ignore,
          );
        }
      },
    );
    await batch.commit(continueOnError: true, noResult: true);
    appLog.db.warn(
      "DatabaseToV4MigrateHelper.initSyncTable",
      ex: ['Done', (stopwatch..stop()).elapsed],
    );
  }

  /// Due to change in [genRecordUUID] method,
  /// all [HabitRecordUUID] need to be recalculated.
  Future<void> reCalcHabitRecordUUIDs() async {
    final stopwatch = Stopwatch()..start();
    appLog.db.warn("DatabaseToV4MigrateHelper.reCalcHabitRecordUUIDs");
    var updateCount = 0;
    var deleteCount = 0;
    final batch = db.batch();
    await db
        .query(
          TableName.records,
          columns: const [
            RecordDBCellKey.uuid,
            RecordDBCellKey.parentUUID,
            RecordDBCellKey.recordDate,
          ],
        )
        .then((results) {
          final uuidMap = Map<HabitRecordUUID, HabitRecordUUID>.fromEntries(
            results.map((result) {
              final uuid = result[RecordDBCellKey.uuid] as String;
              final habitUUID = result[RecordDBCellKey.parentUUID] as String;
              final recordDate = result[RecordDBCellKey.recordDate] as int?;
              final newRecorUUID = genRecordUUID(habitUUID, recordDate);
              appLog.db.info(
                "reCalcHabitRecordUUIDs.preChangeRecordUUID",
                ex: [habitUUID, recordDate, uuid, newRecorUUID],
              );
              return MapEntry(uuid, newRecorUUID);
            }),
          );
          final opList = processDuplicatedMap(uuidMap);
          for (var pair in opList.updateList) {
            final uuid = pair.key;
            final newUuid = pair.value;
            batch.update(
              TableName.records,
              {RecordDBCellKey.uuid: newUuid},
              where: "${RecordDBCellKey.uuid} = ?",
              whereArgs: [uuid],
            );
            appLog.db.info(
              "reCalcHabitRecordUUIDs.changeRecordUUID",
              ex: ['update', uuid, newUuid],
            );
            updateCount += 1;
          }
          for (var pair in opList.deleteList) {
            final uuid = pair.key;
            final newUuid = pair.value;
            batch.delete(
              TableName.records,
              where: "${RecordDBCellKey.uuid} = ?",
              whereArgs: [uuid],
            );
            appLog.db.info(
              "reCalcHabitRecordUUIDs.changeRecordUUID",
              ex: ['delete', uuid, '~', newUuid],
            );
            deleteCount += 1;
          }
        });
    await batch.commit(continueOnError: false, noResult: true);
    appLog.db.warn(
      "DatabaseToV4MigrateHelper.reCalcHabitRecordUUIDs",
      ex: ['Done', updateCount, deleteCount, (stopwatch..stop()).elapsed],
    );
  }
}

class DatabaseToV10MigrateHelper {
  final Database db;

  const DatabaseToV10MigrateHelper(this.db);

  Future<void> migrate() async {
    await _addRecordDeletionColumn();
    await _moveDeletionMarkersFromSyncExtras();
  }

  Future<void> _addRecordDeletionColumn() async {
    final columns = await db.rawQuery(
      'PRAGMA table_info(${TableName.records})',
    );
    if (columns.any((column) => column['name'] == RecordDBCellKey.isDeleted)) {
      return;
    }
    await db.execute(
      'ALTER TABLE ${TableName.records} '
      'ADD COLUMN ${RecordDBCellKey.isDeleted} INTEGER NOT NULL DEFAULT 0',
    );
  }

  Future<void> _moveDeletionMarkersFromSyncExtras() async {
    final rows = await db.rawQuery(
      'SELECT rowid AS migration_row_id, ${RecordDBCellKey.syncExtras} '
      'FROM ${TableName.records} '
      'WHERE ${RecordDBCellKey.syncExtras} IS NOT NULL',
    );
    for (final row in rows) {
      final raw = row[RecordDBCellKey.syncExtras] as String?;
      if (raw == null) continue;
      final Object? decoded;
      try {
        decoded = jsonDecode(raw);
      } catch (_) {
        continue;
      }
      if (decoded is! Map<String, dynamic>) continue;
      final marker = decoded[RecordDBCellKey.isDeleted];
      if (marker is! bool) continue;
      decoded.remove(RecordDBCellKey.isDeleted);
      await db.update(
        TableName.records,
        {
          RecordDBCellKey.isDeleted: const RecordDeletionCodec().encode(marker),
          RecordDBCellKey.syncExtras: decoded.isEmpty
              ? null
              : jsonEncode(decoded),
        },
        where: 'rowid = ?',
        whereArgs: [row['migration_row_id']],
      );
    }
  }
}

abstract class DBHelperHandler {
  final DBHelper helper;

  const DBHelperHandler(this.helper);

  Database get db => helper.db;
  String get table;
}
