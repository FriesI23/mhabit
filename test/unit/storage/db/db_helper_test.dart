// Copyright 2026 Fries_I23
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

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhabit/common/consts.dart';
import 'package:mhabit/storage/db/sql.dart';
import 'package:mhabit/storage/db/table.dart';
import 'package:mhabit/storage/db_helper_provider.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _v4CreateHabitsTable =
    '''
CREATE TABLE IF NOT EXISTS ${TableName.habits} (
    id_ INTEGER PRIMARY KEY AUTOINCREMENT,
    type_ INTEGER NOT NULL,
    create_t INTEGER NOT NULL DEFAULT (cast(strftime('%s','now') as int)),
    modify_t INTEGER NOT NULL DEFAULT (cast(strftime('%s','now') as int)),
    uuid TEXT NOT NULL UNIQUE,
    status INTEGER NOT NULL,
    name TEXT,
    desc TEXT,
    color INTEGER,
    daily_goal REAL NOT NULL,
    daily_goal_unit TEXT NOT NULL,
    daily_goal_extra REAL,
    freq_type INTEGER,
    freq_custom TEXT,
    start_date INTEGER NOT NULL,
    target_days INTEGER,
    remind_cutsom TEXT,
    remind_question TEXT,
    sort_position REAL NOT NULL DEFAULT 9e999
)
''';

Future<void> _createLegacyHabitsTableWithSyncExtras(Database db) async {
  await db.execute(_v4CreateHabitsTable);
  await db.execute(
    'ALTER TABLE ${TableName.habits} ADD COLUMN sync_extras TEXT',
  );
}

Future<void> _deleteTempDir(Directory dir) async {
  try {
    if (await dir.exists()) await dir.delete(recursive: true);
  } on FileSystemException {
    // DB disposal is asynchronous in current implementation; cleanup is best effort.
  }
}

void main() {
  group('DBHelper database path', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
    });

    test('DBHelperViewModel uses the current databaseFactory path', () async {
      final helper = DBHelperViewModel();
      final expectedPath = path.join(
        await databaseFactory.getDatabasesPath(),
        appDBName,
      );

      addTearDown(helper.dispose);

      await helper.init();

      expect(helper.local.db.path, expectedPath);
      expect(await File(expectedPath).exists(), isTrue);
    });

    test(
      'DBHelperViewModel keeps the current databaseFactory path on reload',
      () async {
        final helper = DBHelperViewModel();
        final expectedPath = path.join(
          await databaseFactory.getDatabasesPath(),
          appDBName,
        );

        addTearDown(helper.dispose);

        await helper.init();
        final initialPath = helper.local.db.path;

        await helper.reload();

        expect(initialPath, expectedPath);
        expect(helper.local.db.path, initialPath);
      },
    );

    test('DBHelperViewModel picks up a changed databaseFactory path for new helpers', () async {
      final overrideDir = await Directory.systemTemp.createTemp(
        'mhabit_db_helper_override_',
      );
      final firstHelper = DBHelperViewModel();
      final firstExpectedPath = path.join(
        await databaseFactory.getDatabasesPath(),
        appDBName,
      );

      addTearDown(() async {
        firstHelper.dispose();
        await _deleteTempDir(overrideDir);
      });

      await firstHelper.init();
      await databaseFactory.setDatabasesPath(overrideDir.path);

      final secondHelper = DBHelperViewModel();
      final secondExpectedPath = path.join(overrideDir.path, appDBName);

      addTearDown(secondHelper.dispose);

      await secondHelper.init();

      expect(firstHelper.local.db.path, firstExpectedPath);
      expect(secondHelper.local.db.path, secondExpectedPath);
      expect(firstHelper.local.db.path, isNot(secondHelper.local.db.path));
    });
  });

  group('DB v4→v5 migration — custom_color + custom_color_tinted columns', () {
    test('ALTER TABLE adds both columns', () async {
      final db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 4,
          onCreate: (db, version) async {
            await db.execute(_v4CreateHabitsTable);
          },
        ),
      );
      addTearDown(db.close);

      // Verify v4 schema has neither column
      var tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.habits})',
      );
      expect(
        tableInfo.any((col) => col['name'] == 'custom_color'),
        isFalse,
        reason: 'v4 schema should not have custom_color column',
      );
      expect(
        tableInfo.any((col) => col['name'] == 'custom_color_tinted'),
        isFalse,
        reason: 'v4 schema should not have custom_color_tinted column',
      );

      // Apply v5 migration (same logic as _onUpgrade)
      tableInfo = await db.rawQuery('PRAGMA table_info(${TableName.habits})');
      if (!tableInfo.any((col) => col['name'] == 'custom_color')) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN custom_color INTEGER",
        );
      }
      if (!tableInfo.any((col) => col['name'] == 'custom_color_tinted')) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN custom_color_tinted INTEGER",
        );
      }

      // Verify both columns now exist
      tableInfo = await db.rawQuery('PRAGMA table_info(${TableName.habits})');
      for (final name in ['custom_color', 'custom_color_tinted']) {
        expect(
          tableInfo.any((col) => col['name'] == name),
          isTrue,
          reason: 'after v5 migration, $name column should exist',
        );
        final col = tableInfo.firstWhere((col) => col['name'] == name);
        expect(col['type'], 'INTEGER');
        expect(col['notnull'], 0, reason: 'column should be nullable');
      }
    });

    test('reapplying migration is safe (PRAGMA guard)', () async {
      final db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 4,
          onCreate: (db, version) async {
            await db.execute(_v4CreateHabitsTable);
          },
        ),
      );
      addTearDown(db.close);

      Future<void> applyMigration() async {
        final tableInfo = await db.rawQuery(
          'PRAGMA table_info(${TableName.habits})',
        );
        if (!tableInfo.any((col) => col['name'] == 'custom_color')) {
          await db.execute(
            "ALTER TABLE ${TableName.habits} "
            "ADD COLUMN custom_color INTEGER",
          );
        }
        if (!tableInfo.any((col) => col['name'] == 'custom_color_tinted')) {
          await db.execute(
            "ALTER TABLE ${TableName.habits} "
            "ADD COLUMN custom_color_tinted INTEGER",
          );
        }
      }

      // Apply once, then again — the PRAGMA check should skip the ALTERs.
      await applyMigration();
      await expectLater(
        applyMigration,
        returnsNormally,
        reason: 'second migration pass should be a no-op, not throw duplicate column',
      );
    });

    test('existing data survives migration', () async {
      final db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 4,
          onCreate: (db, version) async {
            await db.execute(_v4CreateHabitsTable);
          },
        ),
      );
      addTearDown(db.close);

      // Insert a habit in v4 schema
      await db.insert(TableName.habits, {
        'type_': 1,
        'uuid': 'test-uuid-001',
        'status': 1,
        'name': 'Legacy Habit',
        'desc': '',
        'color': 1,
        'daily_goal': 1,
        'daily_goal_unit': 'times',
        'freq_type': 1,
        'freq_custom': '{}',
        'start_date': 20000,
        'target_days': 30,
        'sort_position': 1,
      });

      // Apply v5 migration
      final tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.habits})',
      );
      if (!tableInfo.any((col) => col['name'] == 'custom_color')) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN custom_color INTEGER",
        );
      }
      if (!tableInfo.any((col) => col['name'] == 'custom_color_tinted')) {
        await db.execute(
          "ALTER TABLE ${TableName.habits} "
          "ADD COLUMN custom_color_tinted INTEGER",
        );
      }

      // Insert a new habit with custom_color + custom_color_tinted
      await db.insert(TableName.habits, {
        'type_': 1,
        'uuid': 'test-uuid-002',
        'status': 1,
        'name': 'Custom Color Habit',
        'desc': '',
        'color': 1,
        'custom_color': 0xFF123456,
        'custom_color_tinted': 0,
        'daily_goal': 1,
        'daily_goal_unit': 'times',
        'freq_type': 1,
        'freq_custom': '{}',
        'start_date': 20000,
        'target_days': 30,
        'sort_position': 2,
      });

      // Query both habits back
      final rows = await db.query(
        TableName.habits,
        orderBy: 'sort_position ASC',
      );
      expect(rows.length, 2);

      // Legacy habit: both new columns are null
      expect(rows[0]['name'], 'Legacy Habit');
      expect(rows[0]['custom_color'], isNull);
      expect(rows[0]['custom_color_tinted'], isNull);

      // New habit: both columns are preserved
      expect(rows[1]['name'], 'Custom Color Habit');
      expect(rows[1]['custom_color'], 0xFF123456);
      expect(rows[1]['custom_color_tinted'], 0);
    });
  });

  group('DB v7→v8 migration — sort_position column', () {
    const v7CreateGroupsTable =
        '''
CREATE TABLE IF NOT EXISTS ${TableName.groups} (
    id_ INTEGER PRIMARY KEY AUTOINCREMENT,
    create_t INTEGER NOT NULL DEFAULT (cast(strftime('%s','now') as int)),
    modify_t INTEGER NOT NULL DEFAULT (cast(strftime('%s','now') as int)),
    uuid TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    desc TEXT,
    icon INTEGER,
    color INTEGER,
    custom_color INTEGER,
    custom_color_tinted INTEGER,
    status INTEGER NOT NULL DEFAULT 1
)
''';

    test('ALTER TABLE adds sort_position column', () async {
      final db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 7,
          onCreate: (db, version) async {
            await db.execute(v7CreateGroupsTable);
          },
        ),
      );
      addTearDown(db.close);

      // Verify v7 schema does not have sort_position
      var tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.groups})',
      );
      expect(
        tableInfo.any((col) => col['name'] == 'sort_position'),
        isFalse,
        reason: 'v7 schema should not have sort_position column',
      );

      // Apply v8 migration
      tableInfo = await db.rawQuery('PRAGMA table_info(${TableName.groups})');
      if (!tableInfo.any((col) => col['name'] == 'sort_position')) {
        await db.execute('ALTER TABLE mh_groups ADD COLUMN sort_position REAL');
      }

      // Verify column now exists
      tableInfo = await db.rawQuery('PRAGMA table_info(${TableName.groups})');
      final sortPosCol = tableInfo.firstWhere(
        (col) => col['name'] == 'sort_position',
      );
      expect(sortPosCol['type'], 'REAL');
      expect(sortPosCol['notnull'], 0, reason: 'column should be nullable');
    });

    test('reapplying migration is safe (PRAGMA guard)', () async {
      final db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 7,
          onCreate: (db, version) async {
            await db.execute(v7CreateGroupsTable);
          },
        ),
      );
      addTearDown(db.close);

      Future<void> applyMigration() async {
        final tableInfo = await db.rawQuery(
          'PRAGMA table_info(${TableName.groups})',
        );
        if (!tableInfo.any((col) => col['name'] == 'sort_position')) {
          await db.execute(
            'ALTER TABLE mh_groups ADD COLUMN sort_position REAL',
          );
        }
      }

      await applyMigration();
      await expectLater(
        applyMigration,
        returnsNormally,
        reason: 'second migration pass should be a no-op, not throw duplicate column',
      );
    });

    test('existing data survives migration', () async {
      final db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: 7,
          onCreate: (db, version) async {
            await db.execute(v7CreateGroupsTable);
          },
        ),
      );
      addTearDown(db.close);

      // Insert a group in v7 schema
      await db.insert(TableName.groups, {
        'uuid': 'legacy-group-001',
        'name': 'Legacy Group',
        'desc': 'Created before sort_position existed',
        'status': 1,
      });

      // Apply v8 migration
      final tableInfo = await db.rawQuery(
        'PRAGMA table_info(${TableName.groups})',
      );
      if (!tableInfo.any((col) => col['name'] == 'sort_position')) {
        await db.execute('ALTER TABLE mh_groups ADD COLUMN sort_position REAL');
      }

      // Insert a new group with sort_position
      await db.insert(TableName.groups, {
        'uuid': 'new-group-002',
        'name': 'New Group',
        'status': 1,
        'sort_position': 2.5,
      });

      // Query both groups back
      final rows = await db.query(TableName.groups, orderBy: 'uuid ASC');
      expect(rows.length, 2);

      // Legacy group: sort_position is null
      expect(rows[0]['name'], 'Legacy Group');
      expect(rows[0]['sort_position'], isNull);

      // New group: sort_position is preserved
      expect(rows[1]['name'], 'New Group');
      expect(rows[1]['sort_position'], 2.5);
    });
  });

  group('DB v8→v10 migration — group and record sync extras', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
    });

    test('opens a v8 database and preserves existing rows', () async {
      final originalPath = await databaseFactory.getDatabasesPath();
      final tempDir = await Directory.systemTemp.createTemp('mhabit_db_v9_');
      await databaseFactory.setDatabasesPath(tempDir.path);
      final dbPath = path.join(tempDir.path, appDBName);
      final oldDb = await databaseFactory.openDatabase(
        dbPath,
        options: OpenDatabaseOptions(
          version: 8,
          onCreate: (db, version) async {
            await _createLegacyHabitsTableWithSyncExtras(db);
            await db.execute(
              'CREATE TABLE mh_groups (uuid TEXT PRIMARY KEY, name TEXT)',
            );
            await db.execute(
              'CREATE TABLE mh_records '
              '(uuid TEXT PRIMARY KEY, record_type INTEGER)',
            );
          },
        ),
      );
      await oldDb.insert(TableName.groups, {
        'uuid': 'old-group',
        'name': 'Existing group',
      });
      await oldDb.insert(TableName.records, {
        'uuid': 'old-record',
        'record_type': 2,
      });
      await oldDb.close();

      final helper = DBHelperViewModel();
      addTearDown(() async {
        helper.dispose();
        await databaseFactory.setDatabasesPath(originalPath);
        await _deleteTempDir(tempDir);
      });
      await helper.init();

      for (final table in [TableName.groups, TableName.records]) {
        final columns = await helper.local.db.rawQuery(
          'PRAGMA table_info($table)',
        );
        expect(
          columns.any((column) => column['name'] == 'sync_extras'),
          isTrue,
        );
      }
      final groups = await helper.local.db.query(TableName.groups);
      final records = await helper.local.db.query(TableName.records);
      expect(groups.single['name'], 'Existing group');
      expect(groups.single['sync_extras'], isNull);
      expect(records.single['record_type'], 2);
      expect(records.single['sync_extras'], isNull);
      expect(await helper.local.db.getVersion(), appDBVersion);
    });

    test('fresh database has both sync extras columns', () async {
      final originalPath = await databaseFactory.getDatabasesPath();
      final tempDir = await Directory.systemTemp.createTemp(
        'mhabit_db_v9_new_',
      );
      await databaseFactory.setDatabasesPath(tempDir.path);
      final helper = DBHelperViewModel();
      addTearDown(() async {
        helper.dispose();
        await databaseFactory.setDatabasesPath(originalPath);
        await _deleteTempDir(tempDir);
      });
      await helper.init();

      for (final table in [TableName.groups, TableName.records]) {
        final columns = await helper.local.db.rawQuery(
          'PRAGMA table_info($table)',
        );
        expect(
          columns.any((column) => column['name'] == 'sync_extras'),
          isTrue,
        );
      }
    });
  });

  group('DB v9→v10 migration — record deletion marker', () {
    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
    });

    test('moves preserved deletion marker out of sync_extras', () async {
      final originalPath = await databaseFactory.getDatabasesPath();
      final tempDir = await Directory.systemTemp.createTemp('mhabit_db_v10_');
      await databaseFactory.setDatabasesPath(tempDir.path);
      final dbPath = path.join(tempDir.path, appDBName);
      final oldDb = await databaseFactory.openDatabase(
        dbPath,
        options: OpenDatabaseOptions(
          version: 9,
          onCreate: (db, _) async {
            await _createLegacyHabitsTableWithSyncExtras(db);
            await db.execute(
              'CREATE TABLE mh_records '
              '(id_ INTEGER PRIMARY KEY, uuid TEXT, sync_extras TEXT)',
            );
          },
        ),
      );
      await oldDb.insert(TableName.records, {
        'uuid': 'deleted-record',
        'sync_extras': '{"is_deleted":true,"future_field":42}',
      });
      await oldDb.insert(TableName.records, {'uuid': 'active-record'});
      await oldDb.close();

      final helper = DBHelperViewModel();
      addTearDown(() async {
        helper.dispose();
        await databaseFactory.setDatabasesPath(originalPath);
        await _deleteTempDir(tempDir);
      });
      await helper.init();

      final rows = await helper.local.db.query(
        TableName.records,
        orderBy: 'uuid ASC',
      );
      expect(rows[0]['uuid'], 'active-record');
      expect(rows[0]['is_deleted'], 0);
      expect(rows[1]['uuid'], 'deleted-record');
      expect(rows[1]['is_deleted'], 1);
      expect(rows[1]['sync_extras'], '{"future_field":42}');
      expect(await helper.local.db.getVersion(), appDBVersion);
    });
  });

  test(
    'v10 upgrades scoring mode without changing habit or sync timestamps',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final dbPath = path.join(
        await databaseFactory.getDatabasesPath(),
        appDBName,
      );
      final oldDb = await databaseFactory.openDatabase(
        dbPath,
        options: OpenDatabaseOptions(
          version: 10,
          onCreate: (db, _) async {
            await _createLegacyHabitsTableWithSyncExtras(db);
            await db.execute(CustomSql.autoUpdateHabitsModifyTimeTrigger);
            await db.execute(
              'CREATE TABLE mh_sync (habit_uuid TEXT, dirty INTEGER)',
            );
          },
        ),
      );
      const legacyExtras = {
        'no-setting': null,
        'enabled': '{"keep_scoring_after_goal":true,"future_field":42}',
        'disabled': '{"keep_scoring_after_goal":false}',
        'invalid': 'invalid JSON',
      };
      for (final entry in legacyExtras.entries) {
        await oldDb.insert(TableName.habits, {
          'uuid': entry.key,
          'type_': 1,
          'status': 1,
          'daily_goal': 1,
          'daily_goal_unit': '',
          'start_date': 42,
          'modify_t': 123,
          'sync_extras': entry.value,
        });
      }
      await oldDb.insert(TableName.sync, {'habit_uuid': 'enabled', 'dirty': 3});
      await oldDb.close();

      final helper = DBHelperViewModel();
      addTearDown(helper.dispose);
      await helper.init();
      final db = helper.local.db;
      final habits = {
        for (final row in await db.query(TableName.habits)) row['uuid']: row,
      };
      expect(habits['no-setting']!['keep_scoring_after_goal'], 0);
      expect(habits['enabled']!['keep_scoring_after_goal'], 1);
      expect(habits['enabled']!['sync_extras'], '{"future_field":42}');
      expect(habits['disabled']!['keep_scoring_after_goal'], 0);
      expect(habits['disabled']!['sync_extras'], isNull);
      expect(habits['invalid']!['keep_scoring_after_goal'], 0);
      expect(habits['invalid']!['sync_extras'], 'invalid JSON');
      expect(habits.values.map((row) => row['modify_t']), everyElement(123));
      expect((await db.query(TableName.sync)).single['dirty'], 3);
      expect(await db.getVersion(), 11);

      await db.update(TableName.habits, {'name': 'Edited'});
      final edited = await db.query(TableName.habits, columns: ['modify_t']);
      expect(
        edited.map((row) => row['modify_t']),
        everyElement(greaterThan(123)),
      );
    },
  );
}
