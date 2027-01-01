// Copyright 2026 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../l10n/localizations.dart';
import '../../../providers/app_ui/app_privacy.dart';
import '../../../widgets/widgets.dart' show showAdaptiveConfirmDialog;

typedef PrivacyPolicyViewBuilder = Widget Function(
  Uri uri,
  VoidCallback onError,
);

/// Reading never grants consent. Only an existing grant can be withdrawn.
class PrivacyPolicyModal extends StatefulWidget {
  const PrivacyPolicyModal({
    super.key,
    required this.consent,
    this.viewBuilder,
  });

  final AppPrivacyViewModel consent;
  final PrivacyPolicyViewBuilder? viewBuilder;

  static Future<void> show(
    BuildContext context, {
    required AppPrivacyViewModel consent,
    PrivacyPolicyViewBuilder? viewBuilder,
  }) => showAdaptiveSheet<void>(
    context: context,
    builder: (_) =>
        PrivacyPolicyModal(consent: consent, viewBuilder: viewBuilder),
  );

  @override
  State<PrivacyPolicyModal> createState() => _PrivacyPolicyModalState();
}

class _PrivacyPolicyModalState extends State<PrivacyPolicyModal> {
  // The sheet and dialog use different layout subtrees. Keep the native view
  // mounted when the window crosses the presentation breakpoint.
  final _documentKey = GlobalKey();
  bool _loadFailed = false;
  bool _saving = false;
  bool _saveFailed = false;

  void _onError() {
    if (mounted) setState(() => _loadFailed = true);
  }

  Future<void> _withdrawConsent() async {
    if (_saving || ModalRoute.of(context)?.isCurrent != true) return;
    final l10n = L10n.of(context)!;
    final confirmed = await showAdaptiveConfirmDialog(
      context: context,
      title: Text(l10n.privacyNotice_revoke),
      content: Text(l10n.privacyNotice_revokeHint),
      isDestructiveAction: true,
    );
    if (!mounted || confirmed != true) return;
    setState(() {
      _saving = true;
      _saveFailed = false;
    });
    try {
      await widget.consent.save(false);
    } on Exception {
      if (mounted) {
        setState(() {
          _saving = false;
          _saveFailed = true;
        });
      }
      return;
    }
    if (mounted && ModalRoute.of(context)?.isCurrent == true) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;
    final uri = widget.consent.policy!;
    return AdaptiveModal.slivers(
      title: Text(l10n.appAbout_privacyTile_titleText),
      size: const AdaptiveModalSize.fixed(),
      actions: [
        if (_saveFailed) Text(l10n.privacyNotice_saveFailed),
        if (widget.consent.allowsDiagnostics)
          PrivacyPolicyButton(
            label: l10n.privacyNotice_revoke,
            destructive: true,
            onPressed: _saving ? null : _withdrawConsent,
          ),
      ],
      slivers: [
        if (_loadFailed)
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.privacyNotice_linkFailed),
                PrivacyPolicyButton(
                  label: l10n.common_loadError_retryText,
                  onPressed: () => setState(() => _loadFailed = false),
                ),
                SelectableText(uri.toString()),
                const SizedBox(height: 16),
                Text(l10n.privacyNotice_summary),
              ],
            ),
          )
        else
          SliverFillRemaining(
            key: _documentKey,
            child:
                widget.viewBuilder?.call(uri, _onError) ??
                _PolicyWebView(uri: uri, onError: _onError),
          ),
      ],
    );
  }
}

class PrivacyPolicyButton extends StatelessWidget {
  const PrivacyPolicyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.destructive = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool destructive;

  @override
  Widget build(BuildContext context) => switch (AdaptiveStyle.of(context)) {
    AdaptiveStyle.material => TextButton(
      style: destructive
          ? TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            )
          : null,
      onPressed: onPressed,
      child: Text(label),
    ),
    AdaptiveStyle.apple => CupertinoButton(
      foregroundColor: destructive
          ? CupertinoColors.systemRed.resolveFrom(context)
          : null,
      onPressed: onPressed,
      child: Text(label),
    ),
  };
}

class _PolicyWebView extends StatefulWidget {
  const _PolicyWebView({required this.uri, required this.onError});

  final Uri uri;
  final VoidCallback onError;

  @override
  State<_PolicyWebView> createState() => _PolicyWebViewState();
}

class _PolicyWebViewState extends State<_PolicyWebView> {
  WebViewController? _controller;
  bool _loading = true;
  Timer? _timeout;

  @override
  void initState() {
    super.initState();
    _timeout = Timer(const Duration(seconds: 20), _fail);
    unawaited(_load());
  }

  @override
  void dispose() {
    _timeout?.cancel();
    super.dispose();
  }

  void _fail() {
    _timeout?.cancel();
    if (mounted) widget.onError();
  }

  Future<void> _load() async {
    try {
      final controller = WebViewController();
      final policy = widget.uri;
      await controller.setJavaScriptMode(JavaScriptMode.disabled);
      await controller.setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) =>
              Uri.tryParse(request.url)?.removeFragment() == policy
              ? NavigationDecision.navigate
              : NavigationDecision.prevent,
          onPageFinished: (_) {
            _timeout?.cancel();
            if (mounted) setState(() => _loading = false);
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame == true) _fail();
          },
          onHttpError: (error) {
            if (error.request?.uri == policy) _fail();
          },
          onSslAuthError: (error) {
            error.cancel();
            _fail();
          },
        ),
      );
      if (!mounted) return;
      setState(() => _controller = controller);
      await controller.loadRequest(policy);
    } on Exception {
      _fail();
    }
  }

  Widget _buildDocument(BuildContext context, WebViewController controller) {
    final document = WebViewWidget(
      controller: controller,
      // Let the document own vertical drags. The sheet handle stays outside.
      gestureRecognizers: const {
        Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
      },
    );
    final colors = Theme.of(context).colorScheme;
    if (colors.brightness != Brightness.dark) return document;

    // The hosted policy is light-only. Map white to the app surface and
    // black to white, preserving alpha so the sheet margins stay transparent.
    final surface = colors.surface;
    return ColorFiltered(
      colorFilter: ColorFilter.matrix(<double>[
        // dart format off
        surface.r - 1, 0,             0,             0, 255,
        0,             surface.g - 1, 0,             0, 255,
        0,             0,             surface.b - 1, 0, 255,
        0,             0,             0,             1,   0,
        // dart format on
      ]),
      child: document,
    );
  }

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      if (_controller case final controller?)
        _buildDocument(context, controller),
      if (_loading) const Center(child: CircularProgressIndicator()),
    ],
  );
}
