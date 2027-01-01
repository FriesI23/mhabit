// Copyright 2027 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../common/distribution.dart';
import '../../common/utils.dart';
import '../../pages/common/widgets.dart';
import '../../providers/app_ui/app_language.dart';
import '../../providers/app_ui/app_privacy.dart';
import '../../providers/app_ui/app_theme.dart';
import '../../storage/profile_builder.dart';
import '../../storage/profile_provider.dart';
import '../../theme/app_theme_builder.dart';
import '../../widgets/provider.dart';
import '../common/app_root_view.dart';
import 'entry.dart' show AppEntry;
import 'providers.dart';

/// Temporary root shown only when the build channel needs a first choice.
class PrivacyNoticeEntry extends StatelessWidget {
  const PrivacyNoticeEntry({
    super.key,
    required this.onFirstChoice,
    this.distribution,
    this.isAndroid,
  });

  final ValueChanged<bool> onFirstChoice;
  final AppDistribution? distribution;
  final bool? isAndroid;

  @override
  Widget build(BuildContext context) {
    final notice = MultiProvider(
      providers: [
        ViewModelProxyProvider<ProfileViewModel, AppPrivacyViewModel>(
          create: (_) => AppPrivacyViewModel(
            distribution: distribution,
            isAndroid: isAndroid,
          ),
          update: (_, profile, previous) => previous..updateProfile(profile),
        ),
        ...AppProviders.buildAppearanceProviders(),
      ],
      builder: _buildNotice,
    );
    return ProfileBuilder(
      handlers: AppEntry.profileHandlers,
      builder: (_, _) => notice,
      // Users must still be able to decline when preferences are unavailable.
      errorBuilder: (_) => notice,
    );
  }

  Widget _buildNotice(BuildContext context, Widget? _) {
    final consent = context.read<AppPrivacyViewModel>();
    final notice = PrivacyNoticeDialog(
      consent: consent,
      onFirstChoice: () => onFirstChoice(consent.allowsDiagnostics),
    );
    final child = Scaffold(body: SafeArea(child: notice));
    try {
      final theme = context.read<AppThemeViewModel>();
      final color = theme.themeColor;
      final mainColor = theme.mainColor;
      return AppRootView(
        themeMode: transToMaterialThemeType(theme.themeType),
        adaptiveStyleOverride: theme.adaptiveStyleOverride,
        language: context.read<AppLanguageViewModel>().languange,
        lightThemeBuilder: (_) => const AppThemeBuilder().buildLight(
          themeColor: color,
          themeMainColor: mainColor,
        ),
        darkThemeBuilder: (_) => const AppThemeBuilder().buildDark(
          themeColor: color,
          themeMainColor: mainColor,
        ),
        child: child,
      );
    } catch (_) {
      // Invalid display preferences must not block the first choice.
      return AppRootView.withDefault(
        darkThemeBuilder: (_) => ThemeData.dark(),
        child: child,
      );
    }
  }
}
