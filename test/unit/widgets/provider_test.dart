// Copyright 2026 Fries_I23
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhabit/widgets/provider.dart';
import 'package:provider/provider.dart';

final class _Value1 {
  final int value;

  const _Value1(this.value);
}

final class _Value2 {
  final int value;

  const _Value2(this.value);
}

final class _TrackingNotifier extends ChangeNotifier {
  int? firstValue;
  int? secondValue;
  int disposeCount = 0;

  void update(int first, int second) {
    firstValue = first;
    secondValue = second;
  }

  @override
  void dispose() {
    disposeCount += 1;
    super.dispose();
  }
}

final class _ValueTrackingNotifier extends ChangeNotifier {
  int value;
  int postCount = 0;

  _ValueTrackingNotifier(this.value);

  void update(int newValue) {
    value = newValue;
  }

  void onPosted() {
    postCount += 1;
    notifyListeners();
  }
}

void main() {
  testWidgets(
    'ViewModelProxyProvider2 with explicit create owns notifier lifecycle',
    (tester) async {
      _TrackingNotifier? notifier;

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<_Value1>.value(value: const _Value1(1)),
            Provider<_Value2>.value(value: const _Value2(2)),
            ViewModelProxyProvider2<_Value1, _Value2, _TrackingNotifier>(
              create: (context) => notifier = _TrackingNotifier(),
              update: (context, value1, value2, previous) =>
                  previous..update(value1.value, value2.value),
            ),
          ],
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Builder(
              builder: (context) {
                final vm = context.watch<_TrackingNotifier>();
                return Text('${vm.firstValue}-${vm.secondValue}');
              },
            ),
          ),
        ),
      );

      expect(find.text('1-2'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());

      expect(notifier?.disposeCount, 1);
    },
  );

  testWidgets(
    'ViewModelProxyProvider4 reuses its notifier when the fourth input changes',
    (tester) async {
      final fourth = ValueNotifier(4);
      addTearDown(fourth.dispose);
      final posts = <(int, int, int, int)>[];
      late _TrackingNotifier notifier;

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: const _Value1(1)),
            Provider.value(value: const _Value2(2)),
            Provider.value(value: 3),
            ChangeNotifierProvider.value(value: fourth),
            ViewModelProxyProvider4<
              _Value1,
              _Value2,
              int,
              ValueNotifier<int>,
              _TrackingNotifier
            >(
              lazy: false,
              create: (_) => notifier = _TrackingNotifier(),
              update: (_, first, second, third, last, previous) =>
                  previous
                    ..update(first.value + second.value + third, last.value),
              shouldPost: (_, _, _, _, last, previous) =>
                  previous.secondValue != null &&
                  previous.secondValue != last.value,
              post: (_, first, second, third, last, vm) {
                expect(vm, same(notifier));
                posts.add((first.value, second.value, third, last.value));
              },
            ),
          ],
          child: const SizedBox.shrink(),
        ),
      );

      final initial = notifier;
      expect(initial.firstValue, 6);
      expect(initial.secondValue, 4);
      expect(posts, isEmpty);
      fourth.value = 5;
      await tester.pump();
      expect(notifier, same(initial));
      expect(initial.secondValue, 5);
      expect(posts, [(1, 2, 3, 5)]);

      await tester.pumpWidget(const SizedBox.shrink());
      expect(initial.disposeCount, 1);
    },
  );

  testWidgets(
    'ViewModelProxyProvider shouldPost checks before update mutation',
    (tester) async {
      final notifier = _ValueTrackingNotifier(1);

      Widget buildWidget(int value) {
        return MultiProvider(
          providers: [
            Provider<_Value1>.value(value: _Value1(value)),
            ChangeNotifierProvider<_ValueTrackingNotifier>.value(
              value: notifier,
            ),
            ViewModelProxyProvider<_Value1, _ValueTrackingNotifier>(
              update: (context, value1, previous) =>
                  previous..update(value1.value),
              shouldPost: (context, value1, previous) =>
                  value1.value != previous.value,
              post: (t, value1, vm) => vm.onPosted(),
            ),
          ],
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Builder(
              builder: (context) {
                final vm = context.watch<_ValueTrackingNotifier>();
                return Text('${vm.value}-${vm.postCount}');
              },
            ),
          ),
        );
      }

      await tester.pumpWidget(buildWidget(1));
      await tester.pump();

      expect(find.text('1-0'), findsOneWidget);

      await tester.pumpWidget(buildWidget(7));
      await tester.pump();

      expect(find.text('7-1'), findsOneWidget);

      await tester.pumpWidget(buildWidget(7));
      await tester.pump();

      expect(find.text('7-1'), findsOneWidget);
    },
  );
}
