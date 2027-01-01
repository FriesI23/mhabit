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

import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' hide appFlavor;
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart'
    show AppleSystemVersion;
import 'package:package_info_plus/package_info_plus.dart';

import '../utils/app_path_provider.dart';
import 'async.dart';
import 'distribution.dart';
import 'flavor.dart';

enum LinuxPlatformArchitecture { x86_64, aarch64 }

const _rectangularIPhoneMachineIdentifiers = <String>{
  'iPhone8,1',
  'iPhone8,2',
  'iPhone8,4',
  'iPhone9,1',
  'iPhone9,2',
  'iPhone9,3',
  'iPhone9,4',
  'iPhone10,1',
  'iPhone10,2',
  'iPhone10,4',
  'iPhone10,5',
  'iPhone12,8',
  'iPhone14,6',
};

/// Whether [machineIdentifier] belongs to an iPhone with a rectangular screen.
///
/// The list starts at the application's iOS 15 deployment target and includes
/// the later second- and third-generation iPhone SE models.
bool isRectangularIPhoneMachineIdentifier(String machineIdentifier) =>
    _rectangularIPhoneMachineIdentifiers.contains(machineIdentifier);

class AppInfo implements AsyncInitialization {
  static final AppInfo _singleton = AppInfo._internal();

  AndroidBuildVersion? _androidBuildVersion;
  String? _iosMachineIdentifier;
  AppleSystemVersion? _appleSystemVersion;
  LinuxPlatformArchitecture? _linuxArchitecture;
  late String _packageName;
  late String _appName;
  late String _appVersion;
  PackageInfo? _packageInfo;

  factory AppInfo() {
    return _singleton;
  }

  AppInfo._internal();

  String get packageName => _packageName;

  String get appName => _appName;

  String get appVersion => _appVersion;

  /// The version in `"<version>+<buildNumber>"` format, with any leading
  /// `v`/`V` stripped, suitable for comparing with CHANGELOG.md headings.
  /// Falls back to parsing [appVersion] when [init] has not completed.
  String get changelogVersion {
    if (_packageInfo != null) {
      final v = _packageInfo!.version.replaceFirst(RegExp(r'^[vV]'), '');
      return '$v+${_packageInfo!.buildNumber}';
    }
    return _appVersion
        .replaceFirst(': ', '+')
        .replaceFirst(RegExp(r'^[vV]'), '');
  }

  LinuxPlatformArchitecture? get linuxArchitecture => _linuxArchitecture;

  /// The current iOS, iPadOS, or macOS version, when initialized successfully.
  AppleSystemVersion? get appleSystemVersion => _appleSystemVersion;

  /// Whether the current device is a known rectangular-screen iPhone.
  bool get usesRectangularIPhoneDisplay =>
      _iosMachineIdentifier != null &&
      isRectangularIPhoneMachineIdentifier(_iosMachineIdentifier!);

  /// Whether the current device is a known iPhone Duo.
  bool get isIPhoneDuo => _iosMachineIdentifier == 'iPhone19,4';

  @override
  Future<void> init({bool includeDeviceInfo = true}) async {
    _appleSystemVersion = null;
    final deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      _androidBuildVersion = includeDeviceInfo
          ? (await deviceInfo.androidInfo).version
          : null;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      _iosMachineIdentifier = iosInfo.utsname.machine;
      _appleSystemVersion = AppleSystemVersion.tryParse(iosInfo.systemVersion);
    } else if (Platform.isMacOS) {
      try {
        final macOsInfo = await deviceInfo.macOsInfo;
        _appleSystemVersion = AppleSystemVersion(
          macOsInfo.majorVersion,
          macOsInfo.minorVersion,
          macOsInfo.patchVersion,
        );
      } on MissingPluginException {
        _appleSystemVersion = AppleSystemVersion.tryParseOperatingSystemVersion(
          Platform.operatingSystemVersion,
        );
      }
    } else if (Platform.isLinux) {
      final result = await Process.run('uname', ['-m']);
      _linuxArchitecture = result.stdout.toString().contains('aarch64')
          ? LinuxPlatformArchitecture.aarch64
          : LinuxPlatformArchitecture.x86_64;
    }

    final packageInfo = await PackageInfo.fromPlatform();
    _packageInfo = packageInfo;
    _packageName = packageInfo.packageName;
    _appName = packageInfo.appName;
    _appVersion = "${packageInfo.version}: ${packageInfo.buildNumber}";

    if (isAndroidAndAdaptToFullScreen()) {
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  bool isAndroidAndAdaptToFullScreen() {
    return Platform.isAndroid && (_androidBuildVersion?.sdkInt ?? 0) >= 29;
  }

  /// [Flutter / Supporting predictive back](https://docs.flutter.dev/release/breaking-changes/android-predictive-back#supporting-predictive-back)
  bool shouldEnablePredictBackPage() {
    return Platform.isAndroid && (_androidBuildVersion?.sdkInt ?? 0) >= 34;
  }

  bool shouldHideDonate() => false;

  /// File logging may request a smaller report, even with consent.
  Future<String> generateAppDebugInfo({
    required bool includeDetails,
    AppDistribution? distribution,
  }) => _AppDebugInfoBuilder().build(
    includeDeviceInfo: includeDetails,
    distribution: distribution ?? defaultAppDistribution,
  );
}

final class _AppDebugInfoBuilder {
  late final DeviceInfoPlugin devicePlugin;

  _AppDebugInfoBuilder({DeviceInfoPlugin? devicePlugin}) {
    this.devicePlugin = devicePlugin ?? DeviceInfoPlugin();
  }

  void _buildInfoByMap(
    StringBuffer buffer,
    Map<String, dynamic> data, {
    int intent = 0,
  }) {
    void appendToBuffer(StringBuffer buffer, String key, dynamic value) {
      for (var i = 0; i < intent; i++) {
        buffer.write(" ");
      }
      buffer.writeln('$key: $value');
    }

    for (var entry in data.entries) {
      appendToBuffer(buffer, entry.key, entry.value);
    }
  }

  Future<void> _buildDeviceInfo(StringBuffer buffer, {int intent = 0}) =>
      devicePlugin.deviceInfo.then(
        (value) => _buildInfoByMap(buffer, value.data, intent: intent),
      );

  Future<void> _buildPackageInfo(StringBuffer buffer, {int intent = 0}) =>
      PackageInfo.fromPlatform().then((value) {
        _buildInfoByMap(buffer, value.data, intent: intent);
      });

  Future<void> _buildPathInfo(StringBuffer buffer, {int intent = 0}) {
    final pathProvider = AppPathProvider();
    return Future.wait([
      pathProvider
          .getAppDebugInfoFilePath()
          .onError((error, stackTrace) => error.toString())
          .then((value) => MapEntry("Debug Info<File>", value)),
      pathProvider
          .getAppDebugLogFilePath()
          .onError((error, stackTrace) => error.toString())
          .then((value) => MapEntry("Debug Log<File>", value)),
      pathProvider
          .getDatabaseDirPath()
          .onError((error, stackTrace) => error.toString())
          .then((value) => MapEntry("Database<Directory>", value)),
      pathProvider
          .getExportHabitsDirPath()
          .onError((error, stackTrace) => error.toString())
          .then((value) => MapEntry("Export Habits<Directory>", value)),
    ]).then(
      (value) =>
          _buildInfoByMap(buffer, Map.fromEntries(value), intent: intent),
    );
  }

  Future<String> build({
    required bool includeDeviceInfo,
    required AppDistribution distribution,
  }) async {
    final StringBuffer buffer = StringBuffer();
    buffer.writeln();
    buffer.writeln("┌──────────────── Debug Info: Started ────────────────");
    buffer.writeln("│");
    if (includeDeviceInfo) {
      buffer.writeln("├─ Device Info: ──────────────────────────────────────");
      await _buildDeviceInfo(buffer, intent: 4);
      buffer.writeln("├─ Device Info Ended ─────────────────────────────────");
    }
    buffer.writeln("│");
    buffer.writeln("├─ Package Info: ─────────────────────────────────────");
    if (includeDeviceInfo) {
      await _buildPackageInfo(buffer, intent: 4);
    } else {
      final package = await PackageInfo.fromPlatform();
      buffer.writeln('    Version: ${package.version}+${package.buildNumber}');
    }
    buffer.writeln(
      "    BuildMode: debug=$kDebugMode, profile=$kProfileMode, "
      "release=$kReleaseMode | isWeb=$kIsWeb",
    );
    buffer.writeln("    TargetPlatform: $defaultTargetPlatform");
    buffer.writeln("    OperatingSystem: ${Platform.operatingSystem}");
    buffer.writeln("    Flavor: $appFlavor");
    buffer.writeln("    SystemAppDistribution: $systemAppDistribution");
    buffer.writeln(
      "    DefaultAppDistribution: ${defaultAppDistribution.value}",
    );
    if (kDebugMode) {
      buffer.writeln("    ActiveAppDistribution: ${distribution.value}");
    }
    buffer.writeln("├─ Package Info Ended ────────────────────────────────");
    buffer.writeln("│");
    if (includeDeviceInfo) {
      buffer.writeln("├─ Path Info: ────────────────────────────────────────");
      await _buildPathInfo(buffer, intent: 4);
      buffer.writeln("├─ Path Info Ended ───────────────────────────────────");
    }
    buffer.writeln("└────────────────── Debug Info: Ended ────────────────");
    return buffer.toString();
  }
}
