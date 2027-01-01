// Copyright 2027 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'package:shared_preferences/shared_preferences.dart';

import '../common/async.dart';
import 'profile/handlers/privacy_consent.dart';

/// Reads the build channel's saved choice before the app profile is mounted.
final class PrivacyConsentPersistence implements AsyncInitialization {
  /// Missing, unreadable or timed-out preferences require showing the notice.
  @override
  Future<bool?> init() async {
    try {
      final preferences = await SharedPreferences.getInstance().timeout(
        const Duration(seconds: 2),
      );
      return PrivacyConsentProfileHandler(preferences).get();
    } catch (_) {
      return null;
    }
  }
}
