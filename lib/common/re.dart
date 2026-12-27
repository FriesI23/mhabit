// Copyright 2023 Fries_I23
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

import 'package:flutter/services.dart';

class TextFormatterCustom {
  static final _decimalPoint = FilteringTextInputFormatter.allow(
    RegExp(r'^\d+\.?\d{0,2}'),
  );
  static final _decimalComma = RegExp(r'^\d+,\d{0,2}$');

  static final decimalr2 = TextInputFormatter.withFunction((
    oldValue,
    newValue,
  ) {
    final text = newValue.text;
    if (!text.contains(',')) {
      return _decimalPoint.formatEditUpdate(oldValue, newValue);
    }
    // Don't turn a grouped value such as 1,234 into 1.23.
    if (!_decimalComma.hasMatch(text)) return oldValue;
    return newValue.copyWith(text: text.replaceFirst(',', '.'));
  });
}
