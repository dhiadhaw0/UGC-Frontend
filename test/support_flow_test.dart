import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/router.dart';

import 'helpers/content_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/support_fixtures.dart';
import 'helpers/ui_helpers.dart';

Future<void> reply(WidgetTester tester, String text) =>
    tester.enterText(find.widgetWithText(TextField, 'Votre réponse'), text);

void main() {
  group('marque ou créateur', () {
    testWidgets('liste vide : on propose l’aide d’abord', (tester) async {
      final (server, _) = brandSupport();
      await openAt(tester, server, '/support');

      expect(text('Aucune demande pour l’instant.'), findsOneWidget);
      expect(text('Voir l’aide'), findsOneWidget);
      expect(text('Nouvelle demande'), findsOneWidget);
    });

    testWidgets('liste les demandes avec leur état', (tester) async {
      final (server, backend) = brandSupport();
      backend
        ..seed('t1', 'Paiement bloqué', category: 'PAYMENT')
        ..seed('t2', 'Ma question', status: 'ANSWERED')
        ..seed('t3', 'Terminé', status: 'CLOSED');
      await openAt(tester, server, '/support');

      expect(text('Paiement bloqué'), findsOneWidget);
      expect(text('En attente de l’équipe'), findsOneWidget);
      expect(text('L’équipe a répondu'), findsOneWidget);
      expect(text('Fermée'), findsOneWidget);
    });

    testWidgets('ouvre une demande puis arrive sur son fil', (tester) async {
      final (server, backend) = brandSupport();
      final h = await openAt(tester, server, '/support/new');

      await tapLabel(tester, 'Envoyer');
      expect(text('Ce champ est obligatoire'), findsWidgets);
      expect(backend.opened, isEmpty);

      await tapLabel(tester, 'Paiement');
      await h.type('Objet', 'Paiement bloqué');
      await h.type('Votre message', 'Mon paiement ne passe pas.');
      await tapLabel(tester, 'Envoyer');

      expect(backend.opened.single['category'], 'PAYMENT');
      expect(backend.opened.single['subject'], 'Paiement bloqué');
      expect(backend.opened.single.containsKey('bookingId'), isFalse);
      expect(
        h.container.read(routerProvider).state.uri.path,
        '/support/tickets/t1',
      );
      expect(find.text('Mon paiement ne passe pas.'), findsOneWidget);
    });

    testWidgets('médiation : la réservation part avec la demande', (
      tester,
    ) async {
      final (server, backend) = brandSupport();
      final h = await openAt(
        tester,
        server,
        '/support/new?category=MEDIATION&booking=bk1',
      );

      expect(text('Aucun fonds n’est gelé ni déplacé'), findsOneWidget);
      await h.type('Objet', 'Désaccord sur les retouches');
      await h.type('Votre message', 'Nous ne sommes pas d’accord.');
      await tapLabel(tester, 'Envoyer');

      expect(backend.opened.single['category'], 'MEDIATION');
      expect(backend.opened.single['bookingId'], 'bk1');
    });

    testWidgets('sans réservation, la médiation n’est pas proposée', (
      tester,
    ) async {
      final (server, _) = brandSupport();
      await openAt(tester, server, '/support/new?category=MEDIATION');

      expect(find.text('Médiation'), findsNothing);
      expect(find.text('Question générale'), findsOneWidget);
    });

    testWidgets('refus du serveur (limite) : message sous le formulaire', (
      tester,
    ) async {
      final (server, backend) = brandSupport();
      backend.openFailure = problem(422, 'SUPPORT_TICKET_LIMIT_REACHED');
      final h = await openAt(tester, server, '/support/new');

      await h.type('Objet', 'Encore');
      await h.type('Votre message', 'Bonjour');
      await tapLabel(tester, 'Envoyer');

      expect(text('Vous avez déjà 5 demandes ouvertes'), findsOneWidget);
      expect(h.container.read(routerProvider).state.uri.path, '/support/new');
    });

    testWidgets('écrit dans le fil, ferme puis rouvre', (tester) async {
      final (server, backend) = brandSupport();
      backend.seed(
        't1',
        'Paiement bloqué',
        status: 'ANSWERED',
        thread: [
          {
            'id': 'm1',
            'body': 'Mon paiement ne passe pas.',
            'staff': false,
            'mine': true,
            'createdAt': '2026-12-10T10:00:00Z',
          },
          backend.teamMessage('m2', 'Nous regardons cela.'),
        ].map((m) => {...m, 'mine': m['staff'] == false}).toList(),
      );
      await openAt(tester, server, '/support/tickets/t1');

      expect(find.text('Nous regardons cela.'), findsOneWidget);
      expect(text('Équipe YouGC'), findsOneWidget);

      await reply(tester, 'Merci, j’attends.');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();
      expect(backend.actions, contains('messages:t1'));
      expect(find.text('Merci, j’attends.'), findsOneWidget);

      await tapLabel(tester, 'Fermer la demande');
      await tapLabel(tester, 'Fermer la demande');
      expect(backend.tickets.single['status'], 'CLOSED');
      expect(text('Cette demande est fermée.'), findsOneWidget);
      expect(find.byTooltip('Envoyer'), findsNothing);

      await tapLabel(tester, 'Rouvrir');
      expect(backend.tickets.single['status'], 'OPEN');
      expect(find.byTooltip('Envoyer'), findsOneWidget);
    });

    testWidgets('une réponse refusée (ticket fermé entre-temps) s’affiche', (
      tester,
    ) async {
      final (server, backend) = brandSupport();
      backend.seed('t1', 'Question');
      await openAt(tester, server, '/support/tickets/t1');

      backend.actionFailure = problem(409, 'SUPPORT_TICKET_CLOSED');
      await reply(tester, 'Bonjour ?');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();

      expect(text('Cette demande est fermée.'), findsWidgets);
    });

    testWidgets('un ticket d’autrui (404) : erreur avec Réessayer', (
      tester,
    ) async {
      final (server, _) = brandSupport();
      await openAt(tester, server, '/support/tickets/inconnu');

      expect(text('Réessayer'), findsOneWidget);
    });

    testWidgets('l’aide propose de contacter l’équipe', (tester) async {
      final (server, backend) = brandSupport();
      FakeContentBackend(server);
      backend.seed('t1', 'Question');
      final h = await openAt(
        tester,
        server,
        '/help',
        overrides: [landingFirstProvider.overrideWithValue(false)],
      );

      await tapLabel(tester, 'Contacter l’équipe');
      expect(h.container.read(routerProvider).state.uri.path, '/support');
    });
  });

  group('équipe (admin)', () {
    testWidgets('la file montre les demandes en attente et le demandeur', (
      tester,
    ) async {
      final (server, backend) = adminSupport();
      backend
        ..seed('t1', 'Paiement bloqué', category: 'PAYMENT')
        ..seed('t2', 'Déjà répondu', status: 'ANSWERED');
      await openAt(tester, server, '/admin/support');

      expect(text('Paiement bloqué'), findsOneWidget);
      expect(text('brand@example.com'), findsOneWidget);
      expect(text('Déjà répondu'), findsNothing); // filtre « en attente »

      await tapLabel(tester, 'L’équipe a répondu');
      expect(text('Déjà répondu'), findsOneWidget);
    });

    testWidgets('répond dans le fil : ses messages sont « Vous »', (
      tester,
    ) async {
      final (server, backend) = adminSupport();
      backend.seed('t1', 'Paiement bloqué');
      await openAt(tester, server, '/support/tickets/t1');

      expect(text('brand@example.com'), findsOneWidget);
      await reply(tester, 'Nous regardons.');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();

      expect(backend.tickets.single['status'], 'ANSWERED');
      expect(find.text('Nous regardons.'), findsOneWidget);
      expect(text('Vous'), findsOneWidget);
    });

    testWidgets('« Plus » mène au support', (tester) async {
      final (server, _) = adminSupport();
      final h = await openAt(tester, server, '/admin/more');

      await tapLabel(tester, 'Support');
      expect(h.container.read(routerProvider).state.uri.path, '/admin/support');
    });
  });
}
