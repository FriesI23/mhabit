// Copyright 2026 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'package:material_ui/material_ui.dart';
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart';

import '../../../l10n/localizations.dart';
import '../../../storage/privacy_consent.dart';
import 'privacy_policy_modal.dart';

/// Do not replay extra taps while the original action is awaiting consent.
Future<bool> requestDiagnosticConsent(
  BuildContext context, {
  PrivacyConsent? consent,
}) async {
  final privacy = consent ?? appPrivacy;
  if (privacy.allowsDiagnostics) return true;
  if (_requestPending) return false;
  _requestPending = true;
  try {
    final granted = await showAdaptiveModalDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (_) => PrivacyNoticeDialog(consent: privacy),
    );
    return granted == true && privacy.allowsDiagnostics && context.mounted;
  } finally {
    _requestPending = false;
  }
}

bool _requestPending = false;

/// Startup waits for an explicit choice. A later request can be cancelled.
class PrivacyNoticeDialog extends StatefulWidget {
  const PrivacyNoticeDialog({
    super.key,
    required this.consent,
    this.onFirstChoice,
    this.policyViewBuilder,
  });

  final PrivacyConsent consent;
  final VoidCallback? onFirstChoice;
  final PrivacyPolicyViewBuilder? policyViewBuilder;

  @override
  State<PrivacyNoticeDialog> createState() => _PrivacyNoticeDialogState();
}

class _PrivacyNoticeDialogState extends State<PrivacyNoticeDialog> {
  bool _saving = false;
  bool _saveFailed = false;

  Future<void> _choose(bool allow) async {
    if (_saving) return;
    setState(() {
      _saving = true;
      _saveFailed = false;
    });
    try {
      await widget.consent.save(allow);
    } on Exception {
      if (mounted) {
        setState(() {
          _saving = false;
          _saveFailed = true;
        });
      }
      return;
    }
    if (!mounted) return;
    if (widget.onFirstChoice case final complete?) {
      complete();
    } else {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;
    final firstLaunch = widget.onFirstChoice != null;
    return PopScope(
      canPop: !firstLaunch && !_saving,
      child: AdaptiveDialog(
        title: Text(l10n.appAbout_privacyTile_titleText),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            PrivacyPolicyButton(
              onPressed: _saving
                  ? null
                  : () => PrivacyPolicyModal.show(
                      context,
                      consent: widget.consent,
                      viewBuilder: widget.policyViewBuilder,
                    ),
              label: l10n.privacyNotice_policy,
            ),
            Text(l10n.privacyNotice_summary),
            if (_saveFailed) Text(l10n.privacyNotice_saveFailed),
          ],
        ),
        actions: [
          AdaptiveDialogAction(
            label: firstLaunch
                ? l10n.privacyNotice_decline
                : l10n.confirmDialog_cancel_text,
            enabled: !_saving,
            onPressed: firstLaunch
                ? () => _choose(false)
                : () => Navigator.of(context).pop(false),
          ),
          AdaptiveDialogAction(
            label: l10n.privacyNotice_accept,
            enabled: !_saving,
            onPressed: () => _choose(true),
          ),
        ],
      ),
    );
  }
}
