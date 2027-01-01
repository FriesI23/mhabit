// Copyright 2027 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../common/distribution.dart';
import '../../storage/profile/handlers.dart';
import '../../storage/profile_provider.dart';
import '../support/commons.dart';

class AppPrivacyViewModel extends ChangeNotifier
    with ProfileHandlerLoadedMixin
    implements ProviderMounted {
  static Uri? get buildPolicy =>
      defaultAppDistribution.privacyPolicy(isAndroid: Platform.isAndroid);

  AppPrivacyViewModel({AppDistribution? distribution, bool? isAndroid})
    : _buildDistribution = distribution ?? defaultAppDistribution,
      _isAndroid = isAndroid ?? Platform.isAndroid;

  final AppDistribution _buildDistribution;
  final bool _isAndroid;
  final _choices = <AppDistribution, bool?>{};
  late AppDistribution _distribution = _buildDistribution;
  PrivacyConsentProfileHandler? _handler;
  bool _requestPending = false;
  bool _mounted = true;

  @override
  bool get mounted => _mounted;

  AppDistribution get distribution => _distribution;
  Uri? get policy => distribution.privacyPolicy(isAndroid: _isAndroid);
  bool? get choice => _choices[distribution];
  bool get allowsDiagnostics => policy == null || choice == true;
  bool get needsChoice => policy != null && choice == null;

  @override
  void updateProfile(ProfileViewModel newProfile) {
    super.updateProfile(newProfile);
    if (_buildDistribution.privacyPolicy(isAndroid: _isAndroid) == null) return;
    final previous = choice;
    _handler = newProfile.getHandler<PrivacyConsentProfileHandler>();
    _choices[_buildDistribution] = _handler?.get();
    if (choice != previous) notifyListeners();
  }

  void setDebugDistribution(AppDistribution value) {
    if (!kDebugMode || !mounted || value == distribution) return;
    _distribution = value;
    notifyListeners();
  }

  /// Only the action that opened the prompt may resume after approval.
  Future<bool> requestDiagnostics(Future<bool?> Function() prompt) async {
    if (!mounted || _requestPending) return false;
    if (allowsDiagnostics) return true;
    final channel = distribution;
    _requestPending = true;
    try {
      return await prompt() == true &&
          mounted &&
          channel == distribution &&
          allowsDiagnostics;
    } finally {
      _requestPending = false;
    }
  }

  Future<bool> save(bool allow) => _setChoice(allow);

  Future<bool> resetForNextLaunch() => _setChoice(null);

  Future<bool> _setChoice(bool? value) async {
    if (!mounted || policy == null) return false;
    final channel = distribution;
    // Preview choices stay in memory. Only persist the build channel.
    if (channel == _buildDistribution) {
      final handler = _handler;
      if (handler == null) {
        // Declining is still possible when preferences are unavailable.
        if (value != false) return false;
      } else {
        try {
          final saved = value == null
              ? await handler.remove()
              : await handler.set(value);
          if (!saved) return false;
        } on Exception {
          return false;
        }
      }
    }
    if (!mounted) return false;
    _choices[channel] = value;
    if (channel == distribution) notifyListeners();
    return true;
  }

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }
}
