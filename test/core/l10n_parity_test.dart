import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _load(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

Set<String> _messageKeys(Map<String, dynamic> arb) =>
    arb.keys.where((k) => !k.startsWith('@')).toSet();

void main() {
  final fr = _load('lib/l10n/app_fr.arb');
  final en = _load('lib/l10n/app_en.arb');
  final ar = _load('lib/l10n/app_ar.arb');

  test('FR, EN et AR ont exactement les mêmes clés', () {
    expect(_messageKeys(en).difference(_messageKeys(fr)), isEmpty);
    expect(_messageKeys(fr).difference(_messageKeys(en)), isEmpty);
    expect(_messageKeys(ar).difference(_messageKeys(fr)), isEmpty);
    expect(_messageKeys(fr).difference(_messageKeys(ar)), isEmpty);
  });

  test('aucun message vide', () {
    for (final arb in [fr, en, ar]) {
      for (final key in _messageKeys(arb).where((k) => !k.startsWith('@@'))) {
        expect((arb[key] as String).trim(), isNotEmpty, reason: key);
      }
    }
  });

  test('les paramètres {x} sont les mêmes dans les trois langues', () {
    final placeholder = RegExp(r'\{(\w+)\}');
    for (final key in _messageKeys(fr).where((k) => !k.startsWith('@@'))) {
      Set<String> params(Map<String, dynamic> arb) => placeholder
          .allMatches(arb[key] as String)
          .map((m) => m.group(1)!)
          .toSet();
      expect(params(en), params(fr), reason: key);
      expect(params(ar), params(fr), reason: key);
    }
  });
}
