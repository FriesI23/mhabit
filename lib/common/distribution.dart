// Copyright 2026 Fries_I23
// Licensed under the Apache License, Version 2.0.

/// The intended release channel, independent of the build flavor and installer.
enum AppDistribution {
  github('github'),
  googlePlay('google_play'),
  vivo('vivo'),
  appStore('app_store'),
  microsoftStore('microsoft_store'),
  fdroid('fdroid'),
  flathub('flathub'),
  custom('custom');

  const AppDistribution(this.value);

  final String value;

  bool get requiresChinaIcpFiling => this == vivo;

  /// A hosted policy opts this Android channel into the first-run notice.
  Uri? privacyPolicy({required bool isAndroid}) {
    if (!isAndroid) return null;
    return switch (this) {
      AppDistribution.vivo => Uri.parse(
        'https://swsdl.vivo.com.cn/appstore/developer/privacy-policy/'
        '29251e4aad274aa182d5691167ff43d0.html',
      ),
      _ => null,
    };
  }

  static AppDistribution parse(String value) {
    for (final distribution in values) {
      if (distribution.value == value) return distribution;
    }
    return github;
  }
}

/// The release channel supplied by the build's compilation environment.
const systemAppDistribution = String.fromEnvironment('APP_DISTRIBUTION');

/// The build channel, independent of the temporary support preview.
final defaultAppDistribution = AppDistribution.parse(systemAppDistribution);
