// Copyright 2026 Fries_I23
// Licensed under the Apache License, Version 2.0.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mhabit/common/consts.dart';
import 'package:mhabit/common/distribution.dart';
import 'package:mhabit/pages/app_settings/widgets.dart';
import 'package:mhabit/providers/workflow/app_support.dart';
import 'package:provider/provider.dart';

void main() {
  const locales = [
    Locale('zh', 'CN'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    Locale('en'),
  ];

  test(
    'Android filing follows the channel regardless of flavor or language',
    () {
      for (final channel in AppDistribution.values) {
        for (final locale in locales) {
          for (final flavor in [appFlaborStore, appFlavorGeneric]) {
            expect(
              ICPFillingNumberTile.isVisible(
                isAndroid: true,
                distribution: channel,
                flavor: flavor,
                locale: locale,
              ),
              channel == AppDistribution.vivo,
              reason: '$channel, $locale, $flavor',
            );
          }
        }
      }
    },
  );

  test('other platforms keep the store flavor and locale checks', () {
    for (final locale in locales) {
      for (final flavor in [appFlaborStore, appFlavorGeneric]) {
        expect(
          ICPFillingNumberTile.isVisible(
            isAndroid: false,
            distribution: AppDistribution.appStore,
            flavor: flavor,
            locale: locale,
          ),
          flavor == appFlaborStore && locale == locales.first,
        );
      }
    }
  });

  testWidgets('Debug channel switches refresh the Android filing in place', (
    tester,
  ) async {
    final owner = AppSupportOwner(
      initialDistribution: AppDistribution.googlePlay,
    );
    addTearDown(owner.dispose);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: owner,
        child: const MaterialApp(home: Scaffold(body: ICPFillingNumberTile())),
      ),
    );
    expect(find.text(chinaICPFillingNumber), findsNothing);
    owner.setDistribution(AppDistribution.vivo);
    await tester.pumpAndSettle();
    expect(find.text(chinaICPFillingNumber), findsOneWidget);
    owner.setDistribution(AppDistribution.github);
    await tester.pumpAndSettle();
    expect(find.text(chinaICPFillingNumber), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
