import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/invoices_fixtures.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Documents de facturation : texte agrandi, arabe (droite à gauche),
/// cibles tactiles et contrôles nommés.
void main() {
  (FakeInvoicesBackend, FakeServer) creator() {
    final (backend, server) = creatorInvoices();
    backend.profile = {
      'legalName': 'Sana SUARL',
      'taxId': '1234567A',
      'address': 'Tunis',
      'country': 'TN',
    };
    return (backend, server);
  }

  Future<void> open(
    WidgetTester tester,
    FakeServer server,
    String path, {
    String? language,
  }) async {
    final prefs = MemoryPreferencesStore();
    if (language != null) prefs.data['yougc.language'] = language;
    await openAt(
      tester,
      server,
      path,
      overrides: [preferencesStoreProvider.overrideWithValue(prefs)],
    );
  }

  final screens = <(String, FakeServer Function(), String)>[
    ('documents du créateur', () => creator().$2, '/creator/me/invoices'),
    ('identité de facturation', () => creator().$2, '/creator/me/billing'),
    ('documents (admin)', () => adminInvoices().$2, '/admin/invoices'),
  ];

  group('texte agrandi (200 %) : aucun débordement', () {
    for (final (name, build, path) in screens) {
      testWidgets(name, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, build(), path);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('arabe (droite à gauche) : aucun débordement à 150 %', () {
    for (final (name, build, path) in screens) {
      testWidgets(name, (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, build(), path, language: 'ar');
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('cibles tactiles et libellés', () {
    for (final (name, build, path) in screens) {
      testWidgets(name, (tester) async {
        final semantics = tester.ensureSemantics();
        await open(tester, build(), path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}
