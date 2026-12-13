import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';

import 'f4_fixtures.dart';
import 'f5_fixtures.dart';
import 'pump_yougc.dart';

/// Espaces insécables (U+00A0 et U+202F) → espace normale.
/// Texte d'un widget `Text` (simple ou composé de plusieurs graisses).
String plainOf(Text w) => w.data ?? w.textSpan?.toPlainText() ?? '';

String norm(String s) => s.replaceAll(RegExp('[  ]'), ' ');

Finder text(String t) => find.byWidgetPredicate(
  (w) => w is Text && norm(plainOf(w)).contains(t),
  description: 'text "$t"',
);

/// Touche le texte exact [t] (dernier trouvé, ou premier avec [first]).
Future<void> tapLabel(
  WidgetTester tester,
  String t, {
  bool first = false,
}) async {
  final all = find.byWidgetPredicate(
    (w) => w is Text && norm(plainOf(w)) == t,
    description: 'label "$t"',
  );
  final finder = first ? all.first : all.last;
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Le bouton [label] est-il actif ?
bool isEnabled(WidgetTester tester, String label) =>
    tester
        .widget<AppButton>(find.widgetWithText(AppButton, label).first)
        .onPressed !=
    null;

/// Ouvre l'app connectée avec [server], puis va à [path].
Future<YouGcHarness> openAt(
  WidgetTester tester,
  FakeServer server,
  String path, {
  List<Override> overrides = const [],
}) async {
  final h = await pumpYouGc(
    tester,
    server: server,
    tokens: storedTokens,
    chatSocket: FakeChatSocket(),
    pushSource: FakePushSource(),
    overrides: [...f5Overrides(FakePaymentSheet()), ...overrides],
  );
  h.go(path);
  await h.settle();
  return h;
}
