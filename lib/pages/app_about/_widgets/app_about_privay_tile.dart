// Copyright 2025 Fries_I23
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:markdown_widget/markdown_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart';

import '../../../l10n/localizations.dart';
import '../../../storage/privacy_consent.dart';
import '../../../widgets/widgets.dart';
import '../../common/widgets.dart'
    show PrivacyPolicyModal, requestDiagnosticConsent;

class AppAboutPrivacyTile extends StatefulWidget {
  final String privacyPath;

  const AppAboutPrivacyTile({super.key, this.privacyPath = "PRIVACY.md"});

  @override
  State<AppAboutPrivacyTile> createState() => _AppAboutPrivacyTile();
}

class _AppAboutPrivacyTile extends State<AppAboutPrivacyTile> {
  static const _tableMinScrollMinWidth = 800.0;
  static const _tableMinScrollMaxWidth = 1000.0;

  TableConfig _buildTableConfig() => TableConfig(
    wrapper: (child) => SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Builder(
        builder: (context) => ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth:
                clampDouble(
                  MediaQuery.sizeOf(context).width,
                  _tableMinScrollMinWidth,
                  _tableMinScrollMaxWidth,
                ) -
                200,
          ),
          child: child,
        ),
      ),
    ),
  );

  void _onPressed() async {
    if (appPrivacy.policy != null) {
      if (appPrivacy.allowsDiagnostics) {
        await PrivacyPolicyModal.show(context, consent: appPrivacy);
      } else {
        await requestDiagnosticConsent(context);
      }
      return;
    }
    final text = await rootBundle.loadString(widget.privacyPath);
    if (!mounted) return;
    final l10n = L10n.of(context);
    await showAdaptiveSheet<void>(
      context: context,
      builder: (_) => AdaptiveModal(
        title: l10n != null
            ? Text(l10n.appAbout_privacyTile_titleText)
            : const Text("Privacy"),
        body: ThematicMarkdownBlock(
          data: text,
          configBuilder: (config) =>
              config.copy(configs: [_buildTableConfig()]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    return AdaptiveListTile.navigation(
      leading: const Icon(MdiIcons.shieldLockOutline),
      title: l10n != null
          ? Text(l10n.appAbout_privacyTile_titleText)
          : const Text("Privacy"),
      subtitle: ListenableBuilder(
        listenable: appPrivacy,
        builder: (_, _) => Text(
          (appPrivacy.policy == null
                  ? l10n?.appAbout_privacyTile_subTitleText
                  : l10n?.privacyNotice_settings) ??
              "Unknown",
        ),
      ),
      onTap: _onPressed,
    );
  }
}
