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

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../common/app_info.dart';
import '../../common/global.dart';
import '../../l10n/localizations.dart';
import '../../logging/helper.dart';
import '../../logging/level.dart';
import '../../logging/logger_manager.dart';
import '../../reminders/notification_channel.dart';
import '../../reminders/notification_data.dart';
import '../../reminders/notification_id_range.dart';
import '../../reminders/notification_service.dart';
import '../../storage/profile/handlers.dart';
import '../../storage/profile_provider.dart';
import '../../utils/app_clock.dart';
import '../../utils/debug_info.dart';
import '../support/commons.dart';
import 'app_privacy.dart';

class AppDebuggerViewModel
    with
        ChangeNotifier,
        ProfileHandlerLoadedMixin,
        NotificationChannelDataMixin {
  CollectLogswitcherProfileHandler? _collectLogsSwitcher;
  LoggingLevelProfileHandler? _loggingLevel;
  final NotificationService _notificationService;

  final AppPrivacyViewModel _privacy;
  final AppLoggerMananger _logger;

  AppDebuggerViewModel({
    NotificationService? notificationService,
    required this._privacy,
    AppLoggerMananger? logger,
  }) : _notificationService = notificationService ?? NotificationService(),
       _logger = logger ?? appLog {
    _privacy.addListener(_onPrivacyChanged);
  }

  @override
  void dispose() {
    _privacy.removeListener(_onPrivacyChanged);
    super.dispose();
  }

  void _onPrivacyChanged() {
    if (!_privacy.allowsDiagnostics) {
      _updateLoggerProcesser();
      if (_collectLogsSwitcher?.get() == true) {
        unawaited(_collectLogsSwitcher?.set(false));
        processDebuggingNotification();
      }
    }
    notifyListeners();
  }

  @override
  void updateProfile(ProfileViewModel newProfile) {
    super.updateProfile(newProfile);
    _collectLogsSwitcher = newProfile
        .getHandler<CollectLogswitcherProfileHandler>();
    _loggingLevel = newProfile.getHandler<LoggingLevelProfileHandler>();
    if (!_privacy.allowsDiagnostics && _collectLogsSwitcher?.get() == true) {
      unawaited(_collectLogsSwitcher?.set(false));
    }
    isCollectLogs
        ? kAppLogLevel = _loggingLevel?.get() ?? kAppLogLevel
        : _loggingLevel?.remove();
    _updateLoggerProcesser();
  }

  bool get isCollectLogs =>
      _privacy.allowsDiagnostics && (_collectLogsSwitcher?.get() ?? false);

  Future<String> buildDebugInfo() => AppInfo().generateAppDebugInfo(
    includeDetails: _privacy.allowsDiagnostics,
    distribution: _privacy.distribution,
  );

  Future<String> buildDebugBundle() => generateZippedDebugInfo(
    includeDetails: _privacy.allowsDiagnostics,
    distribution: _privacy.distribution,
  );

  Future<void> setCollectLogsSatus(bool newStatus) async {
    if (newStatus && !_privacy.allowsDiagnostics) return;
    if (newStatus != isCollectLogs) {
      Future<String>? appDebugInfo;
      // Avoid copying a device snapshot into a log that outlives consent.
      if (newStatus) {
        appDebugInfo = AppInfo().generateAppDebugInfo(
          includeDetails: _privacy.policy == null,
          distribution: _privacy.distribution,
        );
      }
      await _collectLogsSwitcher?.set(newStatus);
      _updateLoggerProcesser();
      await _syncLoggingLevelToProfile(newStatus ? kAppLogLevel : null);
      final report = await appDebugInfo;
      if (report != null && isCollectLogs) _logger.debugger.info(report);
      notifyListeners();
    }
  }

  LogLevel get loggingLevel => kAppLogLevel;

  Future<void> updateLoggingLevel(LogLevel newLevel) async {
    if (kAppLogLevel != newLevel) {
      kAppLogLevel = newLevel;
      await _syncLoggingLevelToProfile(newLevel);
      notifyListeners();
    }
  }

  Future<bool>? _syncLoggingLevelToProfile(LogLevel? newLevel) =>
      newLevel != null ? _loggingLevel?.set(newLevel) : _loggingLevel?.remove();

  void _updateLoggerProcesser() => _logger.changeLoggerByType(
    isCollectLogs
        ? AppLoggerHandlerType.debugging
        : AppLoggerHandlerType.normal,
  );

  Future<List<ActiveNotification>> loadActiveNotifications() =>
      _notificationService.getActiveNotifications();

  Future<List<PendingNotificationRequest>> loadPendingNotificationRequests() =>
      _notificationService.pendingNotificationRequests();

  Future<void> showDemoNotification({DateTime? at}) async {
    final now = at ?? AppClock().now();
    await _notificationService.show(
      id: getRandomDebugId(),
      type: NotificationDataType.debug,
      title: 'debug only',
      body: 'timestamp: $now',
      channelId: NotificationChannelId.debug,
      details: channelData.debug,
    );
  }

  void processDebuggingNotification([L10n? l10n]) {
    if (isCollectLogs) {
      _notificationService.show(
        id: appDebuggerNotifyId,
        title:
            l10n?.debug_debuggerInfo_notificationTitle ??
            "Collecting App's Info...",
        // body: "Tap to view details.",
        type: NotificationDataType.appDebugger,
        channelId: NotificationChannelId.appDebugger,
        details: channelData.appDebugger,
      );
    } else {
      _notificationService.cancel(id: appDebuggerNotifyId);
    }
  }
}
