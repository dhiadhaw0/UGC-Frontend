import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/f9_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

void main() {
  Future<void> open(WidgetTester tester, FakeServer server, String path) =>
      openAt(
        tester,
        server,
        path,
        overrides: [
          preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
        ],
      );

  testWidgets('liste mes signalements avec leur état', (tester) async {
    final server = brandServer();
    FakeAccountBackend(server);
    server.on(
      'GET /api/v1/reports/mine',
      (_) => jsonResponse(200, [
        {
          'id': 'r1',
          'targetType': 'MESSAGE',
          'targetId': 'm1',
          'reason': 'SPAM',
          'status': 'OPEN',
          'createdAt': '2026-12-01T10:00:00Z',
        },
        {
          'id': 'r2',
          'targetType': 'PORTFOLIO_ITEM',
          'targetId': 'p1',
          'reason': 'ILLEGAL',
          'status': 'ACTIONED',
          'createdAt': '2026-11-20T10:00:00Z',
        },
      ]),
    );

    await open(tester, server, '/settings/reports');

    expect(text('En cours d’examen'), findsOneWidget);
    expect(text('Suite donnée'), findsOneWidget);
    expect(text('Spam'), findsOneWidget);
  });

  testWidgets('aucun signalement : message vide', (tester) async {
    final server = brandServer();
    FakeAccountBackend(server);
    server.on('GET /api/v1/reports/mine', (_) => jsonResponse(200, <Object>[]));

    await open(tester, server, '/settings/reports');

    expect(text('Vous n’avez rien signalé.'), findsOneWidget);
  });

  testWidgets('erreur : « Réessayer » relit la liste', (tester) async {
    final server = brandServer();
    FakeAccountBackend(server);
    var calls = 0;
    server.on('GET /api/v1/reports/mine', (_) {
      calls++;
      return calls == 1
          ? problem(500, 'INTERNAL_ERROR')
          : jsonResponse(200, <Object>[]);
    });

    await open(tester, server, '/settings/reports');
    await tapLabel(tester, 'Réessayer');

    expect(calls, 2);
    expect(text('Vous n’avez rien signalé.'), findsOneWidget);
  });
}
