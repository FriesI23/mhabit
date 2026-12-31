// Copyright 2026 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../common/distribution.dart';

/// Startup always uses the build channel. Debug previews last one process.
final appPrivacy = PrivacyConsent(
  defaultAppDistribution,
  isAndroid: Platform.isAndroid,
);

/// Kept outside the profile so startup can read just this choice before
/// initializing diagnostics, loading habits or starting sync.
final class PrivacyConsent extends ChangeNotifier {
  PrivacyConsent(AppDistribution distribution, {required this._isAndroid})
    : _buildDistribution = distribution,
      _distribution = distribution;

  final AppDistribution _buildDistribution;
  final bool _isAndroid;
  AppDistribution _distribution;
  final _choices = <AppDistribution, bool?>{};

  AppDistribution get distribution => _distribution;
  Uri? get policy => distribution.privacyPolicy(isAndroid: _isAndroid);
  String get _key => '${_buildDistribution.value}.deviceInfoConsent.v1';
  bool? get choice => _choices[distribution];
  bool get allowsDiagnostics => policy == null || choice == true;

  /// Switching previews must never grant consent or replay the startup prompt.
  void setDebugDistribution(AppDistribution value) {
    if (!kDebugMode || value == distribution) return;
    _distribution = value;
    notifyListeners();
  }

  /// Only a missing decision prompts. Both explicit choices survive restarts.
  Future<void> initialize(Future<void> Function() prompt) async {
    if (policy == null) return;
    try {
      _choices[_buildDistribution] = await SharedPreferencesAsync().getBool(
        _key,
      );
    } on Exception {
      _choices.remove(_buildDistribution);
    }
    if (choice == null) await prompt();
  }

  Future<void> save(bool allow) => _setChoice(allow);

  /// Stop diagnostics now and let the next startup ask again.
  Future<void> resetForNextLaunch() => _setChoice(null);

  Future<void> _setChoice(bool? value) async {
    if (policy == null) return;
    final channel = distribution;
    // A preview must not overwrite a real decision for the installed app.
    if (channel == _buildDistribution) {
      final preferences = SharedPreferencesAsync();
      if (value == null) {
        await preferences.remove(_key);
      } else {
        await preferences.setBool(_key, value);
      }
    }
    _choices[channel] = value;
    if (channel == distribution) notifyListeners();
  }
}
