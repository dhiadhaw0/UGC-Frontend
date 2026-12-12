import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/f2_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';
import 'helpers/wallet_fixtures.dart';

void main() {
  group('engagements mensuels — marque', () {
    testWidgets('la liste montre le forfait et le statut du serveur', (
      tester,
    ) async {
      final server = brandServer();
      FakeRetainerBackend(server);
      await openAt(tester, server, '/brand/retainers');

      expect(text('Contenu mensuel'), findsOneWidget);
      expect(text('Proposé'), findsWidgets);
      expect(text('600,00'), findsOneWidget);
      expect(text('par mois'), findsOneWidget);
    });

    testWidgets('proposer : champs obligatoires puis envoi', (tester) async {
      final server = brandServer();
      final backend = FakeRetainerBackend(server);
      await openAt(tester, server, '/brand/retainers/new?creator=c1');

      // Rien n'est envoyé tant que le titre et le montant manquent.
      await tapLabel(tester, 'Envoyer la proposition');
      expect(backend.proposed, isEmpty);

      await tester.enterText(find.byType(TextField).at(0), 'Reels mensuels');
      await tester.enterText(find.byType(TextField).at(2), '450');
      await tapLabel(tester, 'Envoyer la proposition');

      final body = backend.proposed.single;
      expect(body['creatorId'], 'c1');
      expect(body['title'], 'Reels mensuels');
      expect(body['monthlyAmount'], 450);
      expect(body['startDate'], isNotNull);
      // On arrive sur le détail de la proposition créée.
      expect(text('Reels mensuels'), findsWidgets);
      expect(text('Retirer la proposition'), findsOneWidget);
    });

    testWidgets('mettre fin à un engagement actif', (tester) async {
      final server = brandServer();
      final backend = FakeRetainerBackend(server, status: 'ACTIVE');
      await openAt(tester, server, '/brand/retainers/r1');

      expect(text('Rien n’est prélevé automatiquement'), findsOneWidget);
      await tapLabel(tester, 'Mettre fin à l’engagement');
      await tester.enterText(find.byType(TextField).last, 'Budget gelé');
      await tapLabel(tester, 'Mettre fin à l’engagement');

      expect(backend.actions, ['end']);
      expect(backend.endBodies.single['reason'], 'Budget gelé');
      expect(text('Terminé'), findsWidgets);
      expect(text('Budget gelé'), findsOneWidget);
      expect(text('Mettre fin à l’engagement'), findsNothing);
    });

    testWidgets('un refus du serveur est expliqué en français', (tester) async {
      final server = brandServer();
      FakeRetainerBackend(server, status: 'ACTIVE');
      server.on(
        'POST /api/v1/retainers/r1/end',
        (_) => problem(409, 'RETAINER_NOT_ENDABLE'),
      );
      await openAt(tester, server, '/brand/retainers/r1');

      await tapLabel(tester, 'Mettre fin à l’engagement');
      await tapLabel(tester, 'Mettre fin à l’engagement');

      expect(text('ne peut plus être terminé'), findsOneWidget);
      expect(text('English detail'), findsNothing);
    });
  });

  group('engagements mensuels — créateur', () {
    testWidgets('accepter : le mois créé apparaît', (tester) async {
      final server = creatorServer();
      final backend = FakeRetainerBackend(server);
      await openAt(tester, server, '/creator/retainers/r1');

      await tapLabel(tester, 'Accepter');

      expect(backend.actions, ['accept']);
      expect(text('Actif'), findsWidgets);
      expect(text('Réservation du mois'), findsOneWidget);
      expect(text('Accepter'), findsNothing);
    });

    testWidgets('refuser demande confirmation', (tester) async {
      final server = creatorServer();
      final backend = FakeRetainerBackend(server);
      await openAt(tester, server, '/creator/retainers/r1');

      await tapLabel(tester, 'Refuser');
      expect(backend.actions, isEmpty);
      await tapLabel(tester, 'Refuser');

      expect(backend.actions, ['decline']);
      expect(text('Refusé'), findsWidgets);
    });
  });
}
