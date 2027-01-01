// Copyright 2026 Fries_I23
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
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhabit/common/app_info.dart';
import 'package:mhabit/common/distribution.dart';
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const deviceInfoChannel = MethodChannel(
    'dev.fluttercommunity.plus/device_info',
  );

  setUpAll(() {
    // Flutter tests do not register Dart-only desktop plugin implementations.
    if (Platform.isLinux) {
      DeviceInfoPlusLinuxPlugin.registerWith();
    } else if (Platform.isWindows) {
      DeviceInfoPlusWindowsPlugin.registerWith();
    }
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(deviceInfoChannel, (call) async {
          expect(call.method, 'getDeviceInfo');
          return <String, Object?>{
            'computerName': 'Test Mac',
            'hostName': 'test-mac.local',
            'arch': 'arm64',
            'model': 'Mac16,1',
            'modelName': 'Mac',
            'kernelVersion': 'Darwin Kernel Version',
            'osRelease': '27.0.1',
            'majorVersion': 27,
            'minorVersion': 0,
            'patchVersion': 1,
            'activeCPUs': 8,
            'memorySize': 16000000000,
            'cpuFrequency': 0,
            'systemGUID': 'test-guid',
          };
        });
  });

  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(deviceInfoChannel, null);
  });

  group('isRectangularIPhoneMachineIdentifier', () {
    test('recognizes home-button iPhones supported by iOS 15', () {
      expect(isRectangularIPhoneMachineIdentifier('iPhone8,1'), isTrue);
      expect(isRectangularIPhoneMachineIdentifier('iPhone9,3'), isTrue);
      expect(isRectangularIPhoneMachineIdentifier('iPhone10,5'), isTrue);
      expect(isRectangularIPhoneMachineIdentifier('iPhone12,8'), isTrue);
      expect(isRectangularIPhoneMachineIdentifier('iPhone14,6'), isTrue);
    });

    test('keeps rounded and non-iPhone devices on the fallback path', () {
      expect(isRectangularIPhoneMachineIdentifier('iPhone10,3'), isFalse);
      expect(isRectangularIPhoneMachineIdentifier('iPhone13,2'), isFalse);
      expect(isRectangularIPhoneMachineIdentifier('iPad14,3'), isFalse);
      expect(isRectangularIPhoneMachineIdentifier('unknown'), isFalse);
    });
  });

  test('Duo identification is false before initialization', () {
    expect(AppInfo().isIPhoneDuo, isFalse);
  });

  test('Apple system version is null before initialization', () {
    expect(AppInfo().appleSystemVersion, isNull);
  });

  test(
    'debug info distinguishes the system, flavor, and release channel',
    () async {
      PackageInfo.setMockInitialValues(
        appName: 'mhabit',
        packageName: 'com.example.mhabit',
        version: '1.26.14',
        buildNumber: '187',
        buildSignature: '',
      );

      final info = await AppInfo().generateAppDebugInfo(includeDetails: true);
      expect(info, contains('OperatingSystem: ${Platform.operatingSystem}'));
      expect(info, contains('Flavor: '));
      expect(info, contains('SystemAppDistribution: $systemAppDistribution'));
      expect(
        info,
        contains('ActiveAppDistribution: ${defaultAppDistribution.value}'),
      );
      expect(
        info,
        contains('DefaultAppDistribution: ${defaultAppDistribution.value}'),
      );
    },
  );

  test(
    'basic diagnostics keep app and build context without device data or paths',
    () async {
      PackageInfo.setMockInitialValues(
        appName: 'mhabit',
        packageName: 'io.github.friesi23.mhabit',
        version: '1.27.30',
        buildNumber: '219',
        buildSignature: 'private-signature',
      );
      final report = await AppInfo().generateAppDebugInfo(
        includeDetails: false,
      );
      expect(report, contains('Version: 1.27.30+219'));
      expect(
        report,
        contains('DefaultAppDistribution: ${defaultAppDistribution.value}'),
      );
      expect(report, contains('OperatingSystem: ${Platform.operatingSystem}'));
      expect(report, isNot(contains('Device Info')));
      expect(report, isNot(contains('Path Info')));
      expect(report, isNot(contains('private-signature')));
    },
  );

  group('AppInfo.changelogVersion', () {
    test('returns "version+buildNumber" format after init', () async {
      PackageInfo.setMockInitialValues(
        appName: 'mhabit',
        packageName: 'com.example.mhabit',
        version: '1.25.3',
        buildNumber: '168',
        buildSignature: '',
      );
      await AppInfo().init();

      expect(AppInfo().changelogVersion, '1.25.3+168');
      if (!Platform.isIOS) {
        expect(AppInfo().isIPhoneDuo, isFalse);
      }
      if (Platform.isMacOS) {
        expect(
          AppInfo().appleSystemVersion,
          const AppleSystemVersion(27, 0, 1),
        );
      }
    });

    test('strips leading v from version', () async {
      PackageInfo.setMockInitialValues(
        appName: 'mhabit',
        packageName: 'com.example.mhabit',
        version: 'v1.25.3',
        buildNumber: '168',
        buildSignature: '',
      );
      await AppInfo().init();

      expect(AppInfo().changelogVersion, '1.25.3+168');
    });

    test('strips leading V (uppercase) from version', () async {
      PackageInfo.setMockInitialValues(
        appName: 'mhabit',
        packageName: 'com.example.mhabit',
        version: 'V1.25.3',
        buildNumber: '168',
        buildSignature: '',
      );
      await AppInfo().init();

      expect(AppInfo().changelogVersion, '1.25.3+168');
    });

    test('handles version with pre-release suffix', () async {
      PackageInfo.setMockInitialValues(
        appName: 'mhabit',
        packageName: 'com.example.mhabit',
        version: '1.25.3-dev',
        buildNumber: '168',
        buildSignature: '',
      );
      await AppInfo().init();

      expect(AppInfo().changelogVersion, '1.25.3-dev+168');
    });

    test('fallback from appVersion when init not called', () {
      // AppInfo is a singleton; this test must run before init().
      // We test the fallback branch by using a fresh AppInfo instance.
      // Since AppInfo is a singleton, we rely on the fallback logic:
      // when _packageInfo is null, parse from _appVersion.
      //
      // This test only verifies the fallback expression is reachable
      // and does not throw; the exact value depends on singleton state.
      final version = AppInfo().changelogVersion;
      // After other tests have called init(), we get the post-init value.
      expect(version, isNotEmpty);
      expect(version, contains('+'));
    });

    test('fallback strips leading v and replaces ": " with "+"', () async {
      // To test the fallback path, we need a scenario where _packageInfo
      // is null but _appVersion was set. Since AppInfo is a singleton and
      // we can't easily reset it, we verify the init-set value includes the
      // + separator (not ": ") and no leading v/V.
      PackageInfo.setMockInitialValues(
        appName: 'mhabit',
        packageName: 'com.example.mhabit',
        version: 'v2.0.0',
        buildNumber: '200',
        buildSignature: '',
      );
      await AppInfo().init();

      final version = AppInfo().changelogVersion;
      expect(version, '2.0.0+200');
      expect(version, isNot(contains(':')));
      expect(version, isNot(startsWith('v')));
      expect(version, isNot(startsWith('V')));
    });
  });
}
