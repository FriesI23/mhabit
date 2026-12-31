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
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../common/consts.dart';
import '../../../common/distribution.dart';
import '../../../common/flavor.dart';
import '../../../providers/workflow/app_support.dart';
import '../../../widgets/styles.dart';

class ICPFillingNumberTile extends StatelessWidget {
  const ICPFillingNumberTile({super.key});

  static bool isVisible({
    required bool isAndroid,
    required AppDistribution distribution,
    required String? flavor,
    required Locale locale,
  }) {
    if (isAndroid) return distribution.requiresChinaIcpFiling;
    return flavor == appFlaborStore &&
        locale.languageCode == 'zh' &&
        locale.scriptCode == null;
  }

  @override
  Widget build(BuildContext context) {
    if (!isVisible(
      isAndroid: defaultTargetPlatform == TargetPlatform.android,
      distribution: kDebugMode
          ? context.select<AppSupportOwner?, AppDistribution>(
              (owner) => owner?.distribution ?? defaultAppDistribution,
            )
          : defaultAppDistribution,
      flavor: appFlavor,
      locale: Localizations.localeOf(context),
    )) {
      return const SizedBox.shrink();
    }
    final theme = Theme.of(context);
    return Padding(
      padding: kListTileContentPadding.copyWith(bottom: 5.0, top: 20.0),
      child: Center(
        child: Text(
          chinaICPFillingNumber,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ),
    );
  }
}
