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

import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart'
    show WidgetsBinding, WidgetsFlutterBinding, runApp;
import 'package:intl/date_symbol_data_local.dart';
import 'package:mhabit_desktop_window_chrome/mhabit_desktop_window_chrome.dart'
    show DesktopWindowChrome, DesktopWindowTitleBar;
import 'package:native_natural_sort/native_natural_sort.dart';
import 'package:provider/provider.dart';

import 'common/app_info.dart';
import 'common/consts.dart';
import 'entries/app/entry.dart';
import 'entries/app/privacy_notice.dart';
import 'entries/habit_widget/entry.dart';
import 'logging/logger_manager.dart';
import 'providers/app_ui/app_privacy.dart';
import 'reminders/notification_service.dart';
import 'storage/desktop_window_persistence.dart';
import 'storage/privacy_consent_persistence.dart';
import 'theme/linux_bundled_font.dart';
import 'utils/local_timezone.dart';
import 'widgets/bingding.dart';

/// Invoked by the native widget action engine without mounting the app UI.
@pragma('vm:entry-point')
Future<void> habitWidgetBackgroundMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await runHabitWidgetBackground();
}

Future<void> main() async {
  if (Platform.isIOS) {
    FixedIos26FlutterBinding.ensureInitialized();
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }

  // Load standard date data before eo to support DateFormat without a locale.
  await initializeDateFormatting();
  final hasPolicy = AppPrivacyViewModel.buildPolicy != null;
  final allowsDiagnostics = hasPolicy ? await _runPrivacyNotice() : true;
  await loadLinuxBundledFont();
  await AppLoggerMananger(
    // For channels with a policy, wait for the explicit log switch in the profile.
    t: hasPolicy ? AppLoggerHandlerType.normal : AppLoggerHandlerType.debugging,
  ).init();
  await AppInfo().init(includeDeviceInfo: allowsDiagnostics);
  await NotificationService().init();
  await LocalTimeZoneManager().init();
  await DesktopWindowPersistence().init();

  await NativeSort().config(
    SortOptions(
      windows: SortOptionsWindows.ffi(onLoadFailed: WindowsSort.pigeon),
    ),
  );

  if (Platform.isMacOS) {
    await _runMacOSApp();
  } else if (Platform.isWindows || Platform.isLinux) {
    await _runAppWithNativeTitleBar();
  } else {
    runApp(const AppEntry());
  }
}

Future<bool> _runPrivacyNotice() async {
  final saved = await PrivacyConsentPersistence().init();
  if (saved != null) return saved;

  final choice = Completer<bool>();
  runApp(PrivacyNoticeEntry(onFirstChoice: choice.complete));
  return choice.future;
}

Future<void> _runMacOSApp() async {
  final chrome = DesktopWindowChrome(minimumSize: appDesktopWindowMinimumSize);
  await chrome.initialize();
  runApp(
    ChangeNotifierProvider(create: (_) => chrome, child: const AppEntry()),
  );
  await WidgetsBinding.instance.endOfFrame;
  await chrome.show();
}

Future<void> _runAppWithNativeTitleBar() async {
  final titleBar = DesktopWindowTitleBar();
  await titleBar.initialize(minimumSize: appDesktopWindowMinimumSize);
  runApp(
    Provider<DesktopWindowTitleBar>(
      create: (_) => titleBar,
      dispose: (_, owner) => unawaited(owner.dispose()),
      child: const AppEntry(),
    ),
  );
  await WidgetsBinding.instance.waitUntilFirstFrameRasterized;
  await titleBar.show();
}
