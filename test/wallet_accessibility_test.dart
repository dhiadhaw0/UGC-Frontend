import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'f6_delivery_flow_test.dart' show brandSetup;
import 'helpers/f2_fixtures.dart';

import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';
import 'helpers/wallet_fixtures.dart';

/// Portefeuille, retraits, pourboires et engagements : texte agrandi, arabe
/// (droite à gauche), cibles tactiles et contrôles nommés.
void main() {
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

  FakeServer creatorWorld() {
    final (server, wallet) = creatorWallet(mode: 'WALLET');
    wallet.bank = {
      'holderName': 'Léa Martin',
      'bankName': 'Banque X',
      'accountLast4': '1234',
    };
    FakeRetainerBackend(server);
    return server;
  }

  FakeServer brandWorld() {
    final server = brandServer();
    FakeRetainerBackend(server, status: 'ACTIVE');
    return server;
  }

  FakeServer adminWorld() => adminWallet().$1;

  FakeServer tipWorld() {
    final (f4, _) = brandSetup(status: 'COMPLETED');
    FakeGratuityBackend(f4.server);
    return f4.server;
  }

  final worlds = <(String, FakeServer Function(), String)>[
    ('créateur', creatorWorld, '/creator/me/wallet'),
    ('créateur', creatorWorld, '/creator/me/wallet/history'),
    ('créateur', creatorWorld, '/creator/retainers/r1'),
    ('marque', brandWorld, '/brand/retainers'),
    ('marque', brandWorld, '/brand/retainers/r1'),
    ('marque', brandWorld, '/brand/retainers/new?creator=c1'),
    ('marque', tipWorld, '/brand/bookings/bk1/tip'),
    ('admin', adminWorld, '/admin/withdrawals'),
  ];

  group('texte agrandi (200 %) : aucun débordement', () {
    for (final (who, world, path) in worlds) {
      testWidgets('$who $path', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, world(), path);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('arabe (droite à gauche) : aucun débordement à 150 %', () {
    for (final (who, world, path) in worlds) {
      testWidgets('$who $path', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, world(), path, language: 'ar');
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('cibles tactiles et libellés', () {
    for (final (who, world, path) in worlds) {
      testWidgets('$who $path', (tester) async {
        final semantics = tester.ensureSemantics();
        await open(tester, world(), path);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });
    }
  });
}
