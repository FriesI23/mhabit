// Copyright 2027 Fries_I23
// Licensed under the Apache License, Version 2.0.

import '../../../common/distribution.dart';
import '../converter.dart';
import '../profile_helper.dart';

final class PrivacyConsentProfileHandler
    extends ProfileHelperCovertToBoolHandler<bool> {
  const PrivacyConsentProfileHandler(super.pref)
    : super(codec: const SameTypeCodec());

  @override
  String get key => '${defaultAppDistribution.value}.deviceInfoConsent.v1';

  @override
  bool? get() {
    try {
      return super.get();
    } on TypeError {
      // A malformed preference is not evidence of consent.
      return null;
    }
  }
}
