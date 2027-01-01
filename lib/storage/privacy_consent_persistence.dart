// Copyright 2027 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'package:shared_preferences/shared_preferences.dart';

import '../common/async.dart';
import 'profile/handlers/privacy_consent.dart';

/// Reads the build channel's saved choice before the app profile is mounted.
final class PrivacyConsentPersistence implements AsyncInitialization {
  /// A missing or unreadable choice requires showing the notice.
  @override
  Future<bool?> init() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      return PrivacyConsentProfileHandler(preferences).get();
    } catch (_) {
      return null;
    }
  }
}
