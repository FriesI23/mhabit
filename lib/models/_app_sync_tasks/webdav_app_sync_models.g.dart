// GENERATED CODE - DO NOT MODIFY BY HAND

// coverage: ignore-file

part of 'webdav_app_sync_models.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WebDavSyncRecordDataCWProxy {
  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields.
  ///
  /// Example:
  /// ```dart
  /// WebDavSyncRecordData(...).copyWith(id: 12, name: "My name")
  /// ```
  WebDavSyncRecordData call({
    int? recordDate,
    int? recordType,
    num? recordValue,
    int? createT,
    int? modifyT,
    HabitRecordUUID? uuid,
    HabitUUID? parentUUID,
    String? reason,
    bool isDeleted,
    String? sessionId,
    int? dirty,
    Map<String, dynamic>? unknown,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWebDavSyncRecordData.copyWith(...)`.
class _$WebDavSyncRecordDataCWProxyImpl
    implements _$WebDavSyncRecordDataCWProxy {
  const _$WebDavSyncRecordDataCWProxyImpl(this._value);

  final WebDavSyncRecordData _value;

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields.
  ///
  /// Example:
  /// ```dart
  /// WebDavSyncRecordData(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WebDavSyncRecordData call({
    Object? recordDate = const $CopyWithPlaceholder(),
    Object? recordType = const $CopyWithPlaceholder(),
    Object? recordValue = const $CopyWithPlaceholder(),
    Object? createT = const $CopyWithPlaceholder(),
    Object? modifyT = const $CopyWithPlaceholder(),
    Object? uuid = const $CopyWithPlaceholder(),
    Object? parentUUID = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? isDeleted = const $CopyWithPlaceholder(),
    Object? sessionId = const $CopyWithPlaceholder(),
    Object? dirty = const $CopyWithPlaceholder(),
    Object? unknown = const $CopyWithPlaceholder(),
  }) {
    return WebDavSyncRecordData(
      recordDate: recordDate == const $CopyWithPlaceholder()
          ? _value.recordDate
          // ignore: cast_nullable_to_non_nullable
          : recordDate as int?,
      recordType: recordType == const $CopyWithPlaceholder()
          ? _value.recordType
          // ignore: cast_nullable_to_non_nullable
          : recordType as int?,
      recordValue: recordValue == const $CopyWithPlaceholder()
          ? _value.recordValue
          // ignore: cast_nullable_to_non_nullable
          : recordValue as num?,
      createT: createT == const $CopyWithPlaceholder()
          ? _value.createT
          // ignore: cast_nullable_to_non_nullable
          : createT as int?,
      modifyT: modifyT == const $CopyWithPlaceholder()
          ? _value.modifyT
          // ignore: cast_nullable_to_non_nullable
          : modifyT as int?,
      uuid: uuid == const $CopyWithPlaceholder()
          ? _value.uuid
          // ignore: cast_nullable_to_non_nullable
          : uuid as HabitRecordUUID?,
      parentUUID: parentUUID == const $CopyWithPlaceholder()
          ? _value.parentUUID
          // ignore: cast_nullable_to_non_nullable
          : parentUUID as HabitUUID?,
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as String?,
      isDeleted: isDeleted == const $CopyWithPlaceholder() || isDeleted == null
          ? _value.isDeleted
          // ignore: cast_nullable_to_non_nullable
          : isDeleted as bool,
      sessionId: sessionId == const $CopyWithPlaceholder()
          ? _value.sessionId
          // ignore: cast_nullable_to_non_nullable
          : sessionId as String?,
      dirty: dirty == const $CopyWithPlaceholder()
          ? _value.dirty
          // ignore: cast_nullable_to_non_nullable
          : dirty as int?,
      unknown: unknown == const $CopyWithPlaceholder()
          ? _value.unknown
          // ignore: cast_nullable_to_non_nullable
          : unknown as Map<String, dynamic>?,
    );
  }
}

extension $WebDavSyncRecordDataCopyWith on WebDavSyncRecordData {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWebDavSyncRecordData.copyWith(...)`.
  // ignore: library_private_types_in_public_api
  _$WebDavSyncRecordDataCWProxy get copyWith =>
      _$WebDavSyncRecordDataCWProxyImpl(this);
}

abstract class _$WebDavSyncHabitDataCWProxy {
  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields.
  ///
  /// Example:
  /// ```dart
  /// WebDavSyncHabitData(...).copyWith(id: 12, name: "My name")
  /// ```
  WebDavSyncHabitData call({
    int schemaVersion,
    String? uuid,
    int? createT,
    int? modifyT,
    int? type,
    int? status,
    String? name,
    String? desc,
    int? color,
    int? customColor,
    int? customColorTinted,
    num? dailyGoal,
    String? dailyGoalUnit,
    num? dailyGoalExtra,
    int? freqType,
    String? freqCustom,
    String? reminder,
    String? reminderQuest,
    int? startDate,
    int? targetDays,
    bool? keepScoringAfterGoal,
    HabitSortPostion? sortPostion,
    String? groupId,
    String? sessionId,
    Map<HabitRecordUUID, WebDavSyncRecordData> records,
    String? etag,
    int? dirty,
    int? dirtyTotal,
    Map<String, dynamic>? unknown,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWebDavSyncHabitData.copyWith(...)`.
class _$WebDavSyncHabitDataCWProxyImpl implements _$WebDavSyncHabitDataCWProxy {
  const _$WebDavSyncHabitDataCWProxyImpl(this._value);

  final WebDavSyncHabitData _value;

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields.
  ///
  /// Example:
  /// ```dart
  /// WebDavSyncHabitData(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WebDavSyncHabitData call({
    Object? schemaVersion = const $CopyWithPlaceholder(),
    Object? uuid = const $CopyWithPlaceholder(),
    Object? createT = const $CopyWithPlaceholder(),
    Object? modifyT = const $CopyWithPlaceholder(),
    Object? type = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? desc = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
    Object? customColor = const $CopyWithPlaceholder(),
    Object? customColorTinted = const $CopyWithPlaceholder(),
    Object? dailyGoal = const $CopyWithPlaceholder(),
    Object? dailyGoalUnit = const $CopyWithPlaceholder(),
    Object? dailyGoalExtra = const $CopyWithPlaceholder(),
    Object? freqType = const $CopyWithPlaceholder(),
    Object? freqCustom = const $CopyWithPlaceholder(),
    Object? reminder = const $CopyWithPlaceholder(),
    Object? reminderQuest = const $CopyWithPlaceholder(),
    Object? startDate = const $CopyWithPlaceholder(),
    Object? targetDays = const $CopyWithPlaceholder(),
    Object? keepScoringAfterGoal = const $CopyWithPlaceholder(),
    Object? sortPostion = const $CopyWithPlaceholder(),
    Object? groupId = const $CopyWithPlaceholder(),
    Object? sessionId = const $CopyWithPlaceholder(),
    Object? records = const $CopyWithPlaceholder(),
    Object? etag = const $CopyWithPlaceholder(),
    Object? dirty = const $CopyWithPlaceholder(),
    Object? dirtyTotal = const $CopyWithPlaceholder(),
    Object? unknown = const $CopyWithPlaceholder(),
  }) {
    return WebDavSyncHabitData(
      schemaVersion:
          schemaVersion == const $CopyWithPlaceholder() || schemaVersion == null
          ? _value.schemaVersion
          // ignore: cast_nullable_to_non_nullable
          : schemaVersion as int,
      uuid: uuid == const $CopyWithPlaceholder()
          ? _value.uuid
          // ignore: cast_nullable_to_non_nullable
          : uuid as String?,
      createT: createT == const $CopyWithPlaceholder()
          ? _value.createT
          // ignore: cast_nullable_to_non_nullable
          : createT as int?,
      modifyT: modifyT == const $CopyWithPlaceholder()
          ? _value.modifyT
          // ignore: cast_nullable_to_non_nullable
          : modifyT as int?,
      type: type == const $CopyWithPlaceholder()
          ? _value.type
          // ignore: cast_nullable_to_non_nullable
          : type as int?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      desc: desc == const $CopyWithPlaceholder()
          ? _value.desc
          // ignore: cast_nullable_to_non_nullable
          : desc as String?,
      color: color == const $CopyWithPlaceholder()
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as int?,
      customColor: customColor == const $CopyWithPlaceholder()
          ? _value.customColor
          // ignore: cast_nullable_to_non_nullable
          : customColor as int?,
      customColorTinted: customColorTinted == const $CopyWithPlaceholder()
          ? _value.customColorTinted
          // ignore: cast_nullable_to_non_nullable
          : customColorTinted as int?,
      dailyGoal: dailyGoal == const $CopyWithPlaceholder()
          ? _value.dailyGoal
          // ignore: cast_nullable_to_non_nullable
          : dailyGoal as num?,
      dailyGoalUnit: dailyGoalUnit == const $CopyWithPlaceholder()
          ? _value.dailyGoalUnit
          // ignore: cast_nullable_to_non_nullable
          : dailyGoalUnit as String?,
      dailyGoalExtra: dailyGoalExtra == const $CopyWithPlaceholder()
          ? _value.dailyGoalExtra
          // ignore: cast_nullable_to_non_nullable
          : dailyGoalExtra as num?,
      freqType: freqType == const $CopyWithPlaceholder()
          ? _value.freqType
          // ignore: cast_nullable_to_non_nullable
          : freqType as int?,
      freqCustom: freqCustom == const $CopyWithPlaceholder()
          ? _value.freqCustom
          // ignore: cast_nullable_to_non_nullable
          : freqCustom as String?,
      reminder: reminder == const $CopyWithPlaceholder()
          ? _value.reminder
          // ignore: cast_nullable_to_non_nullable
          : reminder as String?,
      reminderQuest: reminderQuest == const $CopyWithPlaceholder()
          ? _value.reminderQuest
          // ignore: cast_nullable_to_non_nullable
          : reminderQuest as String?,
      startDate: startDate == const $CopyWithPlaceholder()
          ? _value.startDate
          // ignore: cast_nullable_to_non_nullable
          : startDate as int?,
      targetDays: targetDays == const $CopyWithPlaceholder()
          ? _value.targetDays
          // ignore: cast_nullable_to_non_nullable
          : targetDays as int?,
      keepScoringAfterGoal: keepScoringAfterGoal == const $CopyWithPlaceholder()
          ? _value.keepScoringAfterGoal
          // ignore: cast_nullable_to_non_nullable
          : keepScoringAfterGoal as bool?,
      sortPostion: sortPostion == const $CopyWithPlaceholder()
          ? _value.sortPostion
          // ignore: cast_nullable_to_non_nullable
          : sortPostion as HabitSortPostion?,
      groupId: groupId == const $CopyWithPlaceholder()
          ? _value.groupId
          // ignore: cast_nullable_to_non_nullable
          : groupId as String?,
      sessionId: sessionId == const $CopyWithPlaceholder()
          ? _value.sessionId
          // ignore: cast_nullable_to_non_nullable
          : sessionId as String?,
      records: records == const $CopyWithPlaceholder() || records == null
          ? _value.records
          // ignore: cast_nullable_to_non_nullable
          : records as Map<HabitRecordUUID, WebDavSyncRecordData>,
      etag: etag == const $CopyWithPlaceholder()
          ? _value.etag
          // ignore: cast_nullable_to_non_nullable
          : etag as String?,
      dirty: dirty == const $CopyWithPlaceholder()
          ? _value.dirty
          // ignore: cast_nullable_to_non_nullable
          : dirty as int?,
      dirtyTotal: dirtyTotal == const $CopyWithPlaceholder()
          ? _value.dirtyTotal
          // ignore: cast_nullable_to_non_nullable
          : dirtyTotal as int?,
      unknown: unknown == const $CopyWithPlaceholder()
          ? _value.unknown
          // ignore: cast_nullable_to_non_nullable
          : unknown as Map<String, dynamic>?,
    );
  }
}

extension $WebDavSyncHabitDataCopyWith on WebDavSyncHabitData {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWebDavSyncHabitData.copyWith(...)`.
  // ignore: library_private_types_in_public_api
  _$WebDavSyncHabitDataCWProxy get copyWith =>
      _$WebDavSyncHabitDataCWProxyImpl(this);
}

abstract class _$WebDavSyncGroupDataCWProxy {
  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields.
  ///
  /// Example:
  /// ```dart
  /// WebDavSyncGroupData(...).copyWith(id: 12, name: "My name")
  /// ```
  WebDavSyncGroupData call({
    int schemaVersion,
    String? uuid,
    int? createT,
    int? modifyT,
    String? name,
    String? desc,
    int? icon,
    int? color,
    int? customColor,
    int? customColorTinted,
    int? status,
    GroupSortPosition? sortPosition,
    String? sessionId,
    String? etag,
    int? dirty,
    int? dirtyTotal,
    Map<String, dynamic>? unknown,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWebDavSyncGroupData.copyWith(...)`.
class _$WebDavSyncGroupDataCWProxyImpl implements _$WebDavSyncGroupDataCWProxy {
  const _$WebDavSyncGroupDataCWProxyImpl(this._value);

  final WebDavSyncGroupData _value;

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields.
  ///
  /// Example:
  /// ```dart
  /// WebDavSyncGroupData(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WebDavSyncGroupData call({
    Object? schemaVersion = const $CopyWithPlaceholder(),
    Object? uuid = const $CopyWithPlaceholder(),
    Object? createT = const $CopyWithPlaceholder(),
    Object? modifyT = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? desc = const $CopyWithPlaceholder(),
    Object? icon = const $CopyWithPlaceholder(),
    Object? color = const $CopyWithPlaceholder(),
    Object? customColor = const $CopyWithPlaceholder(),
    Object? customColorTinted = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? sortPosition = const $CopyWithPlaceholder(),
    Object? sessionId = const $CopyWithPlaceholder(),
    Object? etag = const $CopyWithPlaceholder(),
    Object? dirty = const $CopyWithPlaceholder(),
    Object? dirtyTotal = const $CopyWithPlaceholder(),
    Object? unknown = const $CopyWithPlaceholder(),
  }) {
    return WebDavSyncGroupData(
      schemaVersion:
          schemaVersion == const $CopyWithPlaceholder() || schemaVersion == null
          ? _value.schemaVersion
          // ignore: cast_nullable_to_non_nullable
          : schemaVersion as int,
      uuid: uuid == const $CopyWithPlaceholder()
          ? _value.uuid
          // ignore: cast_nullable_to_non_nullable
          : uuid as String?,
      createT: createT == const $CopyWithPlaceholder()
          ? _value.createT
          // ignore: cast_nullable_to_non_nullable
          : createT as int?,
      modifyT: modifyT == const $CopyWithPlaceholder()
          ? _value.modifyT
          // ignore: cast_nullable_to_non_nullable
          : modifyT as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      desc: desc == const $CopyWithPlaceholder()
          ? _value.desc
          // ignore: cast_nullable_to_non_nullable
          : desc as String?,
      icon: icon == const $CopyWithPlaceholder()
          ? _value.icon
          // ignore: cast_nullable_to_non_nullable
          : icon as int?,
      color: color == const $CopyWithPlaceholder()
          ? _value.color
          // ignore: cast_nullable_to_non_nullable
          : color as int?,
      customColor: customColor == const $CopyWithPlaceholder()
          ? _value.customColor
          // ignore: cast_nullable_to_non_nullable
          : customColor as int?,
      customColorTinted: customColorTinted == const $CopyWithPlaceholder()
          ? _value.customColorTinted
          // ignore: cast_nullable_to_non_nullable
          : customColorTinted as int?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as int?,
      sortPosition: sortPosition == const $CopyWithPlaceholder()
          ? _value.sortPosition
          // ignore: cast_nullable_to_non_nullable
          : sortPosition as GroupSortPosition?,
      sessionId: sessionId == const $CopyWithPlaceholder()
          ? _value.sessionId
          // ignore: cast_nullable_to_non_nullable
          : sessionId as String?,
      etag: etag == const $CopyWithPlaceholder()
          ? _value.etag
          // ignore: cast_nullable_to_non_nullable
          : etag as String?,
      dirty: dirty == const $CopyWithPlaceholder()
          ? _value.dirty
          // ignore: cast_nullable_to_non_nullable
          : dirty as int?,
      dirtyTotal: dirtyTotal == const $CopyWithPlaceholder()
          ? _value.dirtyTotal
          // ignore: cast_nullable_to_non_nullable
          : dirtyTotal as int?,
      unknown: unknown == const $CopyWithPlaceholder()
          ? _value.unknown
          // ignore: cast_nullable_to_non_nullable
          : unknown as Map<String, dynamic>?,
    );
  }
}

extension $WebDavSyncGroupDataCopyWith on WebDavSyncGroupData {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWebDavSyncGroupData.copyWith(...)`.
  // ignore: library_private_types_in_public_api
  _$WebDavSyncGroupDataCWProxy get copyWith =>
      _$WebDavSyncGroupDataCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WebDavSyncRecordData _$WebDavSyncRecordDataFromJson(
  Map<String, dynamic> json,
) => WebDavSyncRecordData(
  recordDate: (json['record_date'] as num?)?.toInt(),
  recordType: (json['record_type'] as num?)?.toInt(),
  recordValue: json['record_value'] as num?,
  createT: (json['create_t'] as num?)?.toInt(),
  modifyT: (json['modify_t'] as num?)?.toInt(),
  uuid: json['uuid'] as HabitRecordUUID?,
  parentUUID: json['parent_uuid'] as HabitUUID?,
  reason: json['reason'] as String?,
  isDeleted: json['is_deleted'] as bool? ?? false,
  sessionId: json['sessionId'] as String?,
);

Map<String, dynamic> _$WebDavSyncRecordDataToJson(
  WebDavSyncRecordData instance,
) => <String, dynamic>{
  'record_date': instance.recordDate,
  'record_type': instance.recordType,
  'record_value': instance.recordValue,
  'create_t': instance.createT,
  'modify_t': instance.modifyT,
  'uuid': instance.uuid,
  'parent_uuid': instance.parentUUID,
  'reason': instance.reason,
  'is_deleted': instance.isDeleted,
  'sessionId': instance.sessionId,
};

WebDavSyncHabitData _$WebDavSyncHabitDataFromJson(Map<String, dynamic> json) =>
    WebDavSyncHabitData(
      schemaVersion: (json['_schema_version'] as num?)?.toInt() ?? 1,
      uuid: json['uuid'] as String?,
      createT: (json['create_t'] as num?)?.toInt(),
      modifyT: (json['modify_t'] as num?)?.toInt(),
      type: (json['type'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      name: json['name'] as String?,
      desc: json['desc'] as String?,
      color: (json['color'] as num?)?.toInt(),
      customColor: (json['custom_color'] as num?)?.toInt(),
      customColorTinted: (json['custom_color_tinted'] as num?)?.toInt(),
      dailyGoal: json['daily_goal'] as num?,
      dailyGoalUnit: json['daily_goal_unit'] as String?,
      dailyGoalExtra: json['daily_goal_extra'] as num?,
      freqType: (json['freq_type'] as num?)?.toInt(),
      freqCustom: json['freq_custom'] as String?,
      reminder: json['reminder'] as String?,
      reminderQuest: json['reminder_quest'] as String?,
      startDate: (json['start_date'] as num?)?.toInt(),
      targetDays: (json['target_days'] as num?)?.toInt(),
      keepScoringAfterGoal: json['keep_scoring_after_goal'] as bool?,
      sortPostion: json['sort_position'] as HabitSortPostion?,
      groupId: json['group_id'] as String?,
      sessionId: json['sessionId'] as String?,
      records: json['records'] == null
          ? const {}
          : WebDavSyncHabitData._recordsFromJson(json['records'] as List),
    );

Map<String, dynamic> _$WebDavSyncHabitDataToJson(
  WebDavSyncHabitData instance,
) => <String, dynamic>{
  '_schema_version': instance.schemaVersion,
  'uuid': instance.uuid,
  'create_t': instance.createT,
  'modify_t': instance.modifyT,
  'type': instance.type,
  'status': instance.status,
  'name': instance.name,
  'desc': instance.desc,
  'color': instance.color,
  'custom_color': instance.customColor,
  'custom_color_tinted': instance.customColorTinted,
  'daily_goal': instance.dailyGoal,
  'daily_goal_unit': instance.dailyGoalUnit,
  'daily_goal_extra': instance.dailyGoalExtra,
  'freq_type': instance.freqType,
  'freq_custom': instance.freqCustom,
  'reminder': instance.reminder,
  'reminder_quest': instance.reminderQuest,
  'start_date': instance.startDate,
  'target_days': instance.targetDays,
  'keep_scoring_after_goal': ?instance.keepScoringAfterGoal,
  'sort_position': instance.sortPostion,
  'group_id': instance.groupId,
  'sessionId': instance.sessionId,
  'records': WebDavSyncHabitData._recordsToJson(instance.records),
};

WebDavSyncGroupData _$WebDavSyncGroupDataFromJson(Map<String, dynamic> json) =>
    WebDavSyncGroupData(
      schemaVersion: (json['_schema_version'] as num?)?.toInt() ?? 1,
      uuid: json['uuid'] as String?,
      createT: (json['create_t'] as num?)?.toInt(),
      modifyT: (json['modify_t'] as num?)?.toInt(),
      name: json['name'] as String?,
      desc: json['desc'] as String?,
      icon: (json['icon'] as num?)?.toInt(),
      color: (json['color'] as num?)?.toInt(),
      customColor: (json['custom_color'] as num?)?.toInt(),
      customColorTinted: (json['custom_color_tinted'] as num?)?.toInt(),
      status: (json['status'] as num?)?.toInt(),
      sortPosition: json['sort_position'] as GroupSortPosition?,
      sessionId: json['sessionId'] as String?,
    );

Map<String, dynamic> _$WebDavSyncGroupDataToJson(
  WebDavSyncGroupData instance,
) => <String, dynamic>{
  '_schema_version': instance.schemaVersion,
  'uuid': instance.uuid,
  'create_t': instance.createT,
  'modify_t': instance.modifyT,
  'name': instance.name,
  'desc': instance.desc,
  'icon': instance.icon,
  'color': instance.color,
  'custom_color': instance.customColor,
  'custom_color_tinted': instance.customColorTinted,
  'status': instance.status,
  'sort_position': instance.sortPosition,
  'sessionId': instance.sessionId,
};

// **************************************************************************
// ProxyGenerator
// **************************************************************************

class _$HttpClientForWebDavProxy implements HttpClient {
  final HttpClient _base;

  _$HttpClientForWebDavProxy(this._base);

  @override
  Future<HttpClientRequest> open(
    String method,
    String host,
    int port,
    String path,
  ) => _base.open(method, host, port, path);

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) =>
      _base.openUrl(method, url);

  @override
  Future<HttpClientRequest> get(String host, int port, String path) =>
      _base.get(host, port, path);

  @override
  Future<HttpClientRequest> getUrl(Uri url) => _base.getUrl(url);

  @override
  Future<HttpClientRequest> post(String host, int port, String path) =>
      _base.post(host, port, path);

  @override
  Future<HttpClientRequest> postUrl(Uri url) => _base.postUrl(url);

  @override
  Future<HttpClientRequest> put(String host, int port, String path) =>
      _base.put(host, port, path);

  @override
  Future<HttpClientRequest> putUrl(Uri url) => _base.putUrl(url);

  @override
  Future<HttpClientRequest> delete(String host, int port, String path) =>
      _base.delete(host, port, path);

  @override
  Future<HttpClientRequest> deleteUrl(Uri url) => _base.deleteUrl(url);

  @override
  Future<HttpClientRequest> patch(String host, int port, String path) =>
      _base.patch(host, port, path);

  @override
  Future<HttpClientRequest> patchUrl(Uri url) => _base.patchUrl(url);

  @override
  Future<HttpClientRequest> head(String host, int port, String path) =>
      _base.head(host, port, path);

  @override
  Future<HttpClientRequest> headUrl(Uri url) => _base.headUrl(url);

  @override
  void addCredentials(
    Uri url,
    String realm,
    HttpClientCredentials credentials,
  ) => _base.addCredentials(url, realm, credentials);

  @override
  void addProxyCredentials(
    String host,
    int port,
    String realm,
    HttpClientCredentials credentials,
  ) => _base.addProxyCredentials(host, port, realm, credentials);

  @override
  void close({bool force = false}) => _base.close(force: force);

  @override
  String toString() => _base.toString();

  @override
  dynamic noSuchMethod(Invocation invocation) => _base.noSuchMethod(invocation);

  @override
  Duration get idleTimeout => _base.idleTimeout;

  @override
  Duration? get connectionTimeout => _base.connectionTimeout;

  @override
  int? get maxConnectionsPerHost => _base.maxConnectionsPerHost;

  @override
  bool get autoUncompress => _base.autoUncompress;

  @override
  String? get userAgent => _base.userAgent;

  @override
  set idleTimeout(Duration value) => _base.idleTimeout = value;

  @override
  set connectionTimeout(Duration? value) => _base.connectionTimeout = value;

  @override
  set maxConnectionsPerHost(int? value) => _base.maxConnectionsPerHost = value;

  @override
  set autoUncompress(bool value) => _base.autoUncompress = value;

  @override
  set userAgent(String? value) => _base.userAgent = value;

  @override
  set authenticate(Future<bool> Function(Uri, String, String?)? value) =>
      _base.authenticate = value;

  @override
  set connectionFactory(
    Future<ConnectionTask<Socket>> Function(Uri, String?, int?)? value,
  ) => _base.connectionFactory = value;

  @override
  set findProxy(String Function(Uri)? value) => _base.findProxy = value;

  @override
  set authenticateProxy(
    Future<bool> Function(String, int, String, String?)? value,
  ) => _base.authenticateProxy = value;

  @override
  set badCertificateCallback(
    bool Function(X509Certificate, String, int)? value,
  ) => _base.badCertificateCallback = value;

  @override
  set keyLog(dynamic Function(String)? value) => _base.keyLog = value;
}

class _$HttpClientRequestWebDavProxy implements HttpClientRequest {
  final HttpClientRequest _base;

  _$HttpClientRequestWebDavProxy(this._base);

  @override
  Future<HttpClientResponse> close() => _base.close();

  @override
  void abort([Object? exception, StackTrace? stackTrace]) =>
      _base.abort(exception, stackTrace);

  @override
  String toString() => _base.toString();

  @override
  dynamic noSuchMethod(Invocation invocation) => _base.noSuchMethod(invocation);

  @override
  void add(List<int> data) => _base.add(data);

  @override
  void write(Object? object) => _base.write(object);

  @override
  void writeAll(Iterable<dynamic> objects, [String separator = ""]) =>
      _base.writeAll(objects, separator);

  @override
  void writeln([Object? object = ""]) => _base.writeln(object);

  @override
  void writeCharCode(int charCode) => _base.writeCharCode(charCode);

  @override
  void addError(Object error, [StackTrace? stackTrace]) =>
      _base.addError(error, stackTrace);

  @override
  Future<dynamic> addStream(Stream<List<int>> stream) =>
      _base.addStream(stream);

  @override
  Future<dynamic> flush() => _base.flush();

  @override
  bool get persistentConnection => _base.persistentConnection;

  @override
  bool get followRedirects => _base.followRedirects;

  @override
  int get maxRedirects => _base.maxRedirects;

  @override
  String get method => _base.method;

  @override
  Uri get uri => _base.uri;

  @override
  int get contentLength => _base.contentLength;

  @override
  bool get bufferOutput => _base.bufferOutput;

  @override
  HttpHeaders get headers => _base.headers;

  @override
  List<Cookie> get cookies => _base.cookies;

  @override
  Future<HttpClientResponse> get done => _base.done;

  @override
  HttpConnectionInfo? get connectionInfo => _base.connectionInfo;

  @override
  set persistentConnection(bool value) => _base.persistentConnection = value;

  @override
  set followRedirects(bool value) => _base.followRedirects = value;

  @override
  set maxRedirects(int value) => _base.maxRedirects = value;

  @override
  set contentLength(int value) => _base.contentLength = value;

  @override
  set bufferOutput(bool value) => _base.bufferOutput = value;
}
