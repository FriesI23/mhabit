// Copyright 2026 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'dart:async';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mhabit/common/consts.dart';
import 'package:mhabit/common/distribution.dart';
import 'package:mhabit/entries/app/privacy_notice.dart';
import 'package:mhabit/l10n/localizations.dart';
import 'package:mhabit/models/app_adaptive_style_mode.dart';
import 'package:mhabit/pages/app_about/widgets.dart';
import 'package:mhabit/pages/app_debugger/page.dart';
import 'package:mhabit/pages/common/widgets.dart';
import 'package:mhabit/providers/app_ui/app_debugger.dart';
import 'package:mhabit/providers/app_ui/app_privacy.dart';
import 'package:mhabit/providers/app_ui/app_theme.dart';
import 'package:mhabit/storage/privacy_consent_persistence.dart';
import 'package:mhabit/storage/profile/handlers.dart';
import 'package:mhabit/storage/profile_provider.dart';
import 'package:mhabit/theme/color.dart';
import 'package:mhabit/widgets/widgets.dart' show ThematicMarkdownBlock;
import 'package:mhabit_adaptive_ui/mhabit_adaptive_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/stub/shared_preferences.dart';

final class _UnavailablePreferences extends InMemoryPreferencesStore {
  _UnavailablePreferences() : super.empty();

  @override
  Future<Map<String, Object>> getAll() async => throw StateError('unavailable');
}

final class _DelayedPreferences extends InMemoryPreferencesStore {
  _DelayedPreferences(super.values) : super.withData();

  final pendingRead = Completer<void>();

  @override
  Future<Map<String, Object>> getAll() async {
    await pendingRead.future;
    return super.getAll();
  }
}

AppPrivacyViewModel _vivo() {
  final privacy = AppPrivacyViewModel(
    distribution: AppDistribution.vivo,
    isAndroid: true,
  );
  addTearDown(privacy.dispose);
  return privacy;
}

Future<AppPrivacyViewModel> _loadVivo() async {
  final profile = ProfileViewModel([PrivacyConsentProfileHandler.new]);
  addTearDown(profile.dispose);
  await profile.init();
  return _vivo()..updateProfile(profile);
}

Widget _startup(Completer<bool> choice) => PrivacyNoticeEntry(
  distribution: AppDistribution.vivo,
  isAndroid: true,
  onFirstChoice: choice.complete,
);

Widget _host(
  Widget dialog, {
  String language = 'zh',
  TargetPlatform platform = TargetPlatform.android,
}) => MaterialApp(
  locale: Locale(language),
  theme: ThemeData(platform: platform),
  localizationsDelegates: appLocalizationsDelegates,
  supportedLocales: appSupportedLocales,
  home: Scaffold(body: SafeArea(child: dialog)),
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => rootBundle.evict('PRIVACY.md'));

  test('only the Android vivo build prompts at startup', () async {
    for (final distribution in AppDistribution.values) {
      for (final android in [true, false]) {
        final consent = AppPrivacyViewModel(
          distribution: distribution,
          isAndroid: android,
        );
        final expected = android && distribution == AppDistribution.vivo;
        addTearDown(consent.dispose);
        expect(consent.needsChoice, expected);
        expect(consent.policy != null, expected);
        expect(consent.allowsDiagnostics, !expected);
      }
    }
  });

  test(
    'Debug switches keep preview consent local to the selected channel',
    () async {
      final installed = await _loadVivo();
      await installed.save(false);
      final privacy = AppPrivacyViewModel(
        distribution: AppDistribution.googlePlay,
        isAndroid: true,
      );
      addTearDown(privacy.dispose);
      expect(privacy.needsChoice, isFalse);
      privacy.setDebugDistribution(AppDistribution.vivo);
      expect(privacy.policy, installed.policy);
      expect(privacy.choice, isNull);
      expect(privacy.allowsDiagnostics, isFalse);
      await privacy.save(true);
      privacy.setDebugDistribution(AppDistribution.googlePlay);
      expect(privacy.policy, isNull);
      expect(privacy.choice, isNull);
      expect(privacy.allowsDiagnostics, isTrue);
      privacy.setDebugDistribution(AppDistribution.vivo);
      expect(privacy.choice, isTrue);
      await privacy.resetForNextLaunch();
      expect(privacy.choice, isNull);
      expect(privacy.allowsDiagnostics, isFalse);
      final next = await _loadVivo();
      expect(next.needsChoice, isFalse);
      expect(next.choice, isFalse);
    },
  );

  testWidgets('startup uses the saved appearance and language', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    await AdaptiveStyleOverrideProfileHandler(prefs)
        .set(AppAdaptiveStyleMode.apple);
    await AppThemeTypeProfileHandler(prefs).set(AppThemeType.dark);
    const mainColor = Color(0xFFB7410E);
    await AppThemeMainColorProfileHandler(prefs).set(mainColor);
    await AppLanguageProfileHanlder(prefs).set(const Locale('zh'));
    final saved = prefs.getAll();
    final choice = Completer<bool>();
    await tester.pumpWidget(_startup(choice));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(PrivacyNoticeDialog));
    final consent = context.read<AppPrivacyViewModel>();
    final profile = context.read<ProfileViewModel>();
    final theme = context.read<AppThemeViewModel>();
    expect(AdaptiveStyle.of(context), AdaptiveStyle.apple);
    expect(Theme.brightnessOf(context), Brightness.dark);
    expect(
      Theme.of(context).colorScheme.primary,
      ColorScheme.fromSeed(
        seedColor: mainColor,
        brightness: Brightness.dark,
      ).primary,
    );
    expect(Localizations.localeOf(context).languageCode, 'zh');
    expect(consent.choice, isNull);
    await tester.tap(find.text(L10n.of(context)!.privacyNotice_decline));
    await tester.pumpAndSettle();
    expect(await choice.future, isFalse);
    expect(consent.choice, isFalse);
    expect(consent.mounted, isTrue);
    expect(profile.mounted, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
    expect(consent.mounted, isFalse);
    expect(profile.mounted, isFalse);
    expect(() => theme.addListener(() {}), throwsFlutterError);
    expect(prefs.getAll(), {
      ...saved,
      PrivacyConsentProfileHandler(prefs).key: false,
    });
  });

  testWidgets('a late consent read cannot skip the startup notice', (
    tester,
  ) async {
    final original = PreferencesTestStore.instance;
    addTearDown(() => PreferencesTestStore.instance = original);
    final prefs = await SharedPreferences.getInstance();
    final store = _DelayedPreferences({
      PrivacyConsentProfileHandler(prefs).key: true,
    });
    PreferencesTestStore.instance = store;

    final persistence = PrivacyConsentPersistence();
    final firstRead = persistence.init();
    await tester.pump(const Duration(seconds: 2));
    store.pendingRead.complete();
    await tester.pump();
    expect(await firstRead, isNull);
    expect(await persistence.init(), isTrue);
  });

  for (final unavailable in [false, true]) {
    testWidgets(
      'display preferences can be ${unavailable ? "unavailable" : "invalid"} at startup',
      (tester) async {
        final original = PreferencesTestStore.instance;
        addTearDown(() => PreferencesTestStore.instance = original);
        PreferencesTestStore.instance = unavailable
            ? _UnavailablePreferences()
            : InMemoryPreferencesStore.withData({'appLocale': '{'});
        expect(await PrivacyConsentPersistence().init(), isNull);
        final choice = Completer<bool>();
        await tester.pumpWidget(_startup(choice));
        await tester.pumpAndSettle();
        final context = tester.element(find.byType(PrivacyNoticeDialog));
        final l10n = L10n.of(context)!;
        expect(AdaptiveStyle.of(context), AdaptiveStyle.material);
        expect(find.text(l10n.privacyNotice_accept), findsOneWidget);
        if (unavailable) {
          await tester.tap(find.text(l10n.privacyNotice_accept));
          await tester.pumpAndSettle();
          expect(find.text(l10n.privacyNotice_saveFailed), findsOneWidget);
          expect(
            context.read<AppPrivacyViewModel>().allowsDiagnostics,
            isFalse,
          );
        }
        expect(choice.isCompleted, isFalse);
        await tester.tap(find.text(l10n.privacyNotice_decline));
        await tester.pumpAndSettle();
        expect(await choice.future, isFalse);
      },
    );
  }

  test('pending requests are scoped to one owner and clear on error', () async {
    final first = await _loadVivo();
    final second = await _loadVivo();
    final pending = Completer<bool>();
    final request = first.requestDiagnostics(() => pending.future);
    expect(await first.requestDiagnostics(() => fail('duplicate')), isFalse);
    var prompts = 0;
    await second.requestDiagnostics(() async {
      prompts++;
      return false;
    });
    expect(prompts, 1);
    pending.complete(false);
    expect(await request, isFalse);
    await expectLater(
      first.requestDiagnostics(() => throw StateError('failed')),
      throwsStateError,
    );
    await first.requestDiagnostics(() async {
      prompts++;
      return false;
    });
    expect(prompts, 2);
  });

  test(
    'malformed consent prompts again and a profile reload updates the choice',
    () async {
      final prefs = await SharedPreferences.getInstance();
      final handler = PrivacyConsentProfileHandler(prefs);
      await prefs.setString(handler.key, 'true');
      expect(await PrivacyConsentPersistence().init(), isNull);
      final privacy = await _loadVivo();
      expect(privacy.needsChoice, isTrue);
      expect(privacy.allowsDiagnostics, isFalse);
      await handler.set(true);
      await privacy.profile.reload();
      privacy.updateProfile(privacy.profile);
      expect(privacy.allowsDiagnostics, isTrue);
    },
  );

  test('returning to a vivo build restores its original consent', () async {
    final privacy = await _loadVivo();
    await privacy.save(true);
    privacy.setDebugDistribution(AppDistribution.github);
    expect(privacy.policy, isNull);
    await privacy.resetForNextLaunch();
    privacy.setDebugDistribution(AppDistribution.vivo);
    expect(privacy.choice, isTrue);
    expect(privacy.policy, isNotNull);
  });

  testWidgets(
    'debug sharing waits for consent and resumes only the initial action',
    (tester) async {
      final consent = await _loadVivo();
      await consent.save(false);
      final debugger = AppDebuggerViewModel()..attachPrivacy(consent);
      addTearDown(debugger.dispose);
      final bundle = Completer<String>();
      var actions = 0;
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: consent),
            ChangeNotifierProvider.value(value: debugger),
          ],
          child: _host(
            AppDebuggerPage.testOnly(
              debugBundleBuilder: () {
                actions++;
                return bundle.future;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final action = find.byType(FloatingActionButton);
      final l10n = L10n.of(tester.element(action))!;
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.text(l10n.privacyNotice_summary), findsOneWidget);
      await tester.tap(find.text(l10n.confirmDialog_cancel_text));
      await tester.pumpAndSettle();
      expect(actions, 0);
      expect(consent.choice, false);
      final trigger = tester.widget<FloatingActionButton>(action).onPressed!;
      trigger();
      trigger();
      await tester.pumpAndSettle();
      expect(find.byType(PrivacyNoticeDialog), findsOneWidget);
      await tester.tap(find.text(l10n.privacyNotice_accept));
      await tester.pumpAndSettle();
      expect(consent.choice, true);
      expect(actions, 1);
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.byType(PrivacyNoticeDialog), findsNothing);
      expect(actions, 2);
      await tester.pumpWidget(const SizedBox());
      bundle.complete('unused');
      await tester.pump();
    },
  );

  for (final accept in [true, false]) {
    test(
      'reset clears only the saved choice ($accept) and prompts on restart',
      () async {
        final preferences = await SharedPreferences.getInstance();
        await preferences.setBool('unrelated', true);
        final consent = await _loadVivo();
        await consent.save(accept);
        expect(await PrivacyConsentPersistence().init(), accept);
        var notified = false;
        consent.addListener(() => notified = true);
        await consent.resetForNextLaunch();
        expect(notified, isTrue);
        expect(consent.choice, isNull);
        expect(consent.allowsDiagnostics, isFalse);
        expect(preferences.getBool('unrelated'), isTrue);

        expect(await PrivacyConsentPersistence().init(), isNull);
        final restarted = await _loadVivo();
        expect(restarted.needsChoice, isTrue);
        await restarted.save(!accept);
        expect(await PrivacyConsentPersistence().init(), !accept);
      },
    );

    testWidgets('startup waits for an explicit choice and remembers $accept', (
      tester,
    ) async {
      final consent = await _loadVivo();
      final prompt = Completer<void>();
      Uri? opened;
      await tester.pumpWidget(
        _host(
          PrivacyNoticeDialog(
            consent: consent,
            onFirstChoice: prompt.complete,
            policyViewBuilder: (url, _) {
              opened = url;
              return const Text('policy content');
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = L10n.of(tester.element(find.byType(PrivacyNoticeDialog)))!;
      expect(find.text(l10n.appAbout_privacyTile_titleText), findsOneWidget);
      expect(find.text(l10n.privacyNotice_summary), findsOneWidget);
      final action = find.text(
        accept ? l10n.privacyNotice_accept : l10n.privacyNotice_decline,
      );
      expect(action, findsOneWidget);
      final dialog = tester.widget<AdaptiveDialog>(find.byType(AdaptiveDialog));
      expect(
        dialog.actions.any((a) => a.isDefaultAction || a.isDestructiveAction),
        isFalse,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(prompt.isCompleted, isFalse);
      expect(consent.choice, isNull);
      expect(opened, isNull);
      await tester.tap(find.text(l10n.privacyNotice_policy));
      await tester.pumpAndSettle();
      expect(find.text('policy content'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(PrivacyPolicyModal),
          matching: find.text(l10n.privacyNotice_accept),
        ),
        findsNothing,
      );
      expect(find.text(l10n.privacyNotice_revoke), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(opened?.scheme, 'https');
      expect(opened?.host, 'swsdl.vivo.com.cn');
      expect(opened?.path, endsWith('29251e4aad274aa182d5691167ff43d0.html'));
      expect(consent.choice, isNull);
      expect(prompt.isCompleted, isFalse);
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(prompt.isCompleted, isTrue);
      expect(consent.allowsDiagnostics, accept);
      final next = await _loadVivo();
      expect(next.needsChoice, isFalse);
      expect(next.choice, accept);
    });
  }

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets(
      'withdrawal keeps the policy on cancel and closes it on confirm on $platform',
      (tester) async {
        tester.view.physicalSize = const Size(840, 700);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final consent = await _loadVivo();
        await consent.save(true);
        await tester.pumpWidget(
          _host(
            Builder(
              builder: (context) => TextButton(
                onPressed: () => PrivacyPolicyModal.show(
                  context,
                  consent: consent,
                  viewBuilder: (_, _) => const Text('policy content'),
                ),
                child: const Text('Open'),
              ),
            ),
            language: 'en',
            platform: platform,
          ),
        );
        await tester.pumpAndSettle();
        final open = find.text('Open');
        final l10n = L10n.of(tester.element(open))!;
        await tester.tap(open);
        await tester.pumpAndSettle();
        final content = find.text('policy content');
        final document = tester.element(content);
        expect(tester.getSize(content).height, greaterThan(0));
        expect(find.text(l10n.privacyNotice_accept), findsNothing);
        await tester.tap(find.text(l10n.privacyNotice_revoke));
        await tester.pumpAndSettle();
        expect(find.text(l10n.privacyNotice_revokeHint), findsOneWidget);
        expect(consent.choice, isTrue);
        await tester.tap(find.text(l10n.confirmDialog_cancel_text));
        await tester.pumpAndSettle();
        expect(consent.choice, isTrue);
        expect(tester.element(content), same(document));

        tester.view.physicalSize = const Size(360, 640);
        await tester.pumpAndSettle();
        expect(tester.element(content), same(document));
        await tester.tap(find.text(l10n.privacyNotice_revoke));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.confirmDialog_confirm_text('confirm')));
        await tester.pumpAndSettle();
        expect(find.byType(PrivacyPolicyModal), findsNothing);
        expect(find.text(l10n.privacyNotice_accept), findsNothing);
        expect(open.hitTestable(), findsOneWidget);
        expect(consent.choice, isFalse);
        final next = await _loadVivo();
        expect(next.needsChoice, isFalse);
        expect(next.choice, isFalse);
      },
    );
  }

  testWidgets('offline policy keeps retry and confirmed withdrawal available', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 500);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final consent = await _loadVivo();
    await consent.save(true);
    await tester.pumpWidget(
      _host(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => PrivacyPolicyModal.show(
              context,
              consent: consent,
              viewBuilder: (_, onError) =>
                  TextButton(onPressed: onError, child: const Text('Fail')),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final open = find.text('Open');
    final l10n = L10n.of(tester.element(open))!;
    await tester.tap(open);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fail'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.common_loadError_text), findsOneWidget);
    expect(find.text(consent.policy.toString()), findsOneWidget);
    expect(find.text(l10n.privacyNotice_summary), findsOneWidget);
    expect(consent.choice, isTrue);
    await tester.tap(find.text(l10n.common_loadError_retryText));
    await tester.pumpAndSettle();
    expect(find.text('Fail'), findsOneWidget);
    expect(find.text(l10n.common_loadError_text), findsNothing);
    await tester.tap(find.text('Fail'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.privacyNotice_revoke));
    await tester.pumpAndSettle();
    expect(consent.choice, isTrue);
    await tester.tap(find.text(l10n.confirmDialog_confirm_text('confirm')));
    await tester.pumpAndSettle();
    expect(consent.choice, isFalse);
    expect(find.byType(PrivacyPolicyModal), findsNothing);
  });

  testWidgets(
    'small screens keep both first launch actions visible after reading',
    (tester) async {
      tester.view.physicalSize = const Size(320, 500);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final consent = _vivo();
      await tester.pumpWidget(
        _host(
          PrivacyNoticeDialog(
            consent: consent,
            onFirstChoice: () => fail('unexpected consent'),
            policyViewBuilder: (_, _) => const Text('policy content'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final l10n = L10n.of(tester.element(find.byType(PrivacyNoticeDialog)))!;
      final link = find.text(l10n.privacyNotice_policy);
      expect(link.hitTestable(), findsOneWidget);
      await tester.tap(link);
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(consent.choice, isNull);
      expect(
        find.text(l10n.privacyNotice_accept).hitTestable(),
        findsOneWidget,
      );
      expect(
        find.text(l10n.privacyNotice_decline).hitTestable(),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'About follows the scoped channel without changing the saved choice',
    (tester) async {
      final privacy = await _loadVivo();
      await privacy.save(false);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: privacy,
          child: _host(const AppAboutPrivacyTile()),
        ),
      );
      await tester.pumpAndSettle();
      final tile = find.byType(AppAboutPrivacyTile);
      final l10n = L10n.of(tester.element(tile))!;
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(find.byType(PrivacyNoticeDialog), findsOneWidget);
      await tester.tap(find.text(l10n.confirmDialog_cancel_text));
      await tester.pumpAndSettle();
      privacy.setDebugDistribution(AppDistribution.googlePlay);
      await tester.pumpAndSettle();
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(find.byType(ThematicMarkdownBlock), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      privacy.setDebugDistribution(AppDistribution.vivo);
      await tester.pumpAndSettle();
      expect(privacy.choice, isFalse);
    },
  );

  testWidgets('other channels still open the bundled privacy document', (
    tester,
  ) async {
    await tester.pumpWidget(_host(const AppAboutPrivacyTile()));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppAboutPrivacyTile));
    await tester.pumpAndSettle();
    expect(find.byType(ThematicMarkdownBlock), findsOneWidget);
    expect(find.byType(PrivacyPolicyModal), findsNothing);
  });
}
