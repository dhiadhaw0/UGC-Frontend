import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f7_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';
import 'helpers/ui_helpers.dart';

/// Litige sur la part d'un créateur de campagne (`POST …/disputes`).
void main() {
  final bodies = <Map<String, dynamic>>[];

  void serveDispute(FakeServer server, {int status = 201, String? code}) {
    server.on('POST /api/v1/ugc/campaign-creators/cc1/disputes', (r) {
      bodies.add(server.bodyOf(r));
      if (code != null) return problem(status, code);
      return jsonResponse(201, {
        'id': 'dp1',
        'campaignCreatorId': 'cc1',
        'status': 'OPEN',
        'reason': 'x',
      });
    });
  }

  setUp(bodies.clear);

  Future<void> open(WidgetTester tester, FakeServer server, String path) =>
      openAt(
        tester,
        server,
        path,
        overrides: [
          preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
        ],
      );

  group('marque', () {
    testWidgets('le motif est obligatoire, rien ne part sans lui', (
      tester,
    ) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      serveDispute(server);
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      await tapLabel(tester, 'Signaler un problème');
      await tapLabel(tester, 'Ouvrir le litige');

      expect(text('Décrivez le problème pour ouvrir un litige.'), findsOne);
      expect(bodies, isEmpty);
    });

    testWidgets('ouvrir le litige envoie le motif et confirme', (tester) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      serveDispute(server);
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      await tapLabel(tester, 'Signaler un problème');
      expect(text('la part de ce créateur'), findsOneWidget);
      await tester.enterText(find.byType(EditableText).last, 'Pas livré');
      await tapLabel(tester, 'Ouvrir le litige');

      expect(bodies.single, {'reason': 'Pas livré'});
      expect(text('Litige ouvert.'), findsOneWidget);
    });

    testWidgets('litige déjà ouvert : message traduit du serveur', (
      tester,
    ) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      serveDispute(server, status: 409, code: 'DISPUTE_ALREADY_OPEN');
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      await tapLabel(tester, 'Signaler un problème');
      await tester.enterText(find.byType(EditableText).last, 'Encore');
      await tapLabel(tester, 'Ouvrir le litige');

      expect(text('Litige ouvert.'), findsNothing);
      expect(find.textContaining('English detail'), findsNothing);
    });

    testWidgets('un litige en cours est affiché et remplace le bouton', (
      tester,
    ) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      server.on(
        'GET /api/v1/ugc/campaign-creators/cc1/disputes',
        (_) => jsonResponse(200, [
          {
            'id': 'dp1',
            'campaignCreatorId': 'cc1',
            'status': 'UNDER_REVIEW',
            'reason': 'Contenu hors brief',
            'createdAt': '2026-12-03T09:00:00Z',
          },
        ]),
      );
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      expect(text('Contenu hors brief'), findsOneWidget);
      expect(text('En examen'), findsOneWidget);
      expect(text('les fonds restent gelés'), findsOneWidget);
      expect(text('Signaler un problème'), findsNothing);
    });

    testWidgets('litige tranché : décision visible, nouveau litige possible', (
      tester,
    ) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      server.on(
        'GET /api/v1/ugc/campaign-creators/cc1/disputes',
        (_) => jsonResponse(200, [
          {
            'id': 'dp1',
            'campaignCreatorId': 'cc1',
            'status': 'RESOLVED_CREATOR',
            'reason': 'Contenu hors brief',
            'resolution': 'Le contenu respectait le brief.',
            'createdAt': '2026-12-03T09:00:00Z',
          },
        ]),
      );
      await open(tester, server, '/brand/ugc/k1/creators/cc1');

      expect(
        text('Décision : Le contenu respectait le brief.'),
        findsOneWidget,
      );
      expect(text('Signaler un problème'), findsOneWidget);
    });

    testWidgets('lecture en erreur : « Réessayer » relit les litiges', (
      tester,
    ) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      var calls = 0;
      server.on('GET /api/v1/ugc/campaign-creators/cc1/disputes', (_) {
        calls++;
        return calls == 1
            ? problem(500, 'INTERNAL_ERROR')
            : jsonResponse(200, <Object>[]);
      });
      await open(tester, server, '/brand/ugc/k1/creators/cc1');
      await tapLabel(tester, 'Réessayer');

      expect(calls, 2);
    });

    testWidgets('créateur encore en attente : pas de bouton', (tester) async {
      final (_, server) = brandUgc(status: 'ACTIVE');
      await open(tester, server, '/brand/ugc/k1/creators/cc2');

      expect(text('Signaler un problème'), findsNothing);
    });
  });

  group('créateur', () {
    testWidgets('offre acceptée : il peut ouvrir un litige', (tester) async {
      final (_, server) = creatorUgc();
      serveDispute(server);
      await open(tester, server, '/creator/offers');
      await tapLabel(tester, 'Lancement été');
      await tapLabel(tester, "Accepter l'offre");

      await tapLabel(tester, 'Signaler un problème');
      await tester.enterText(find.byType(EditableText).last, 'Paiement bloqué');
      await tapLabel(tester, 'Ouvrir le litige');

      expect(bodies.single, {'reason': 'Paiement bloqué'});
      expect(text('Litige ouvert.'), findsOneWidget);
    });

    testWidgets('offre pas encore acceptée : pas de bouton', (tester) async {
      final (_, server) = creatorUgc();
      await open(tester, server, '/creator/offers');
      await tapLabel(tester, 'Lancement été');

      expect(text('Signaler un problème'), findsNothing);
    });
  });
}
