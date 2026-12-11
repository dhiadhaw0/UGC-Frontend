import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/f4_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

/// Texte contenant [amount], insensible à l'espace insécable des milliers.
Finder _money(String amount) => find.byWidgetPredicate(
  (w) =>
      w is Text &&
      (w.data ?? '').replaceAll(RegExp('[  ]'), ' ').contains(amount),
);

Future<YouGcHarness> _open(
  WidgetTester tester,
  FakeF4Backend backend,
  String path, {
  FakeChatSocket? socket,
}) async {
  final h = await pumpYouGc(
    tester,
    server: backend.server,
    tokens: storedTokens,
    chatSocket: socket ?? FakeChatSocket(),
  );
  h.go(path);
  await h.settle();
  return h;
}

FakeF4Backend _brand() => FakeF4Backend()
  ..addBooking(
    bookingJson(
      'bk1',
      members: [
        memberJson('m1'),
        memberJson(
          'm2',
          creatorId: 'c2',
          name: 'Noé Durand',
          role: 'VIDEOGRAPHER',
          invite: 'ACCEPTED',
          expiresAt: null,
        ),
      ],
    ),
  )
  ..addBooking(bookingJson('bk2', status: 'CONFIRMED', place: 'Lyon'))
  ..addBooking(bookingJson('bk3', status: 'CANCELLED', place: 'Nice'));

void main() {
  group('liste des réservations (marque)', () {
    testWidgets('onglet Réservations : statut, lieu, total, équipe', (
      tester,
    ) async {
      final backend = _brand();
      final h = await _open(tester, backend, '/brand/bookings');

      expect(find.text('Mes réservations'), findsOneWidget);
      expect(find.text('Studio Paris'), findsOneWidget);
      expect(find.text('Lyon'), findsOneWidget);
      // Pastille de la réservation + puce de filtre du même nom.
      expect(find.text('En attente des créatifs'), findsNWidgets(2));
      expect(find.text('Confirmé'), findsWidgets);
      expect(find.textContaining('2 créateurs'), findsOneWidget);
      expect(
        tester
            .widget<NavigationRail>(find.byType(NavigationRail))
            .selectedIndex,
        1,
        reason: "l'onglet Réservations reste sélectionné",
      );
      expect(h.server.to('GET /api/v1/bookings'), hasLength(1));
    });

    testWidgets('le filtre de statut est appliqué par le serveur', (
      tester,
    ) async {
      final backend = _brand();
      final h = await _open(tester, backend, '/brand/bookings');

      final chip = find.widgetWithText(ChoiceChip, 'Annulé');
      await tester.ensureVisible(chip); // la rangée de puces défile
      await tester.tap(chip);
      await tester.pumpAndSettle();

      expect(
        h.server.to('GET /api/v1/bookings').last.uri.queryParameters['status'],
        'CANCELLED',
      );
      expect(find.text('Nice'), findsOneWidget);
      expect(find.text('Studio Paris'), findsNothing);
    });

    testWidgets('aucune réservation : état vide', (tester) async {
      await _open(tester, FakeF4Backend(), '/brand/bookings');

      expect(find.text('Aucune réservation'), findsOneWidget);
      expect(
        find.textContaining('dès que vous aurez choisi une équipe'),
        findsOneWidget,
      );
    });

    testWidgets('erreur : « Réessayer » relit la liste', (tester) async {
      final backend = _brand();
      backend.server.on(
        'GET /api/v1/bookings',
        (_) => problem(500, 'INTERNAL_ERROR'),
      );
      final h = await _open(tester, backend, '/brand/bookings');

      expect(find.text('Réessayer'), findsOneWidget);
      backend.server.on(
        'GET /api/v1/bookings',
        (_) => jsonResponse(200, pageOf([summaryOf(backend.bookings['bk1']!)])),
      );
      await h.tapText('Réessayer');

      expect(find.text('Studio Paris'), findsOneWidget);
    });

    testWidgets('pagination : « Voir plus » charge la page suivante', (
      tester,
    ) async {
      final backend = FakeF4Backend()..pageSize = 2;
      for (var i = 1; i <= 3; i++) {
        backend.addBooking(bookingJson('bk$i', place: 'Lieu $i'));
      }
      final h = await _open(tester, backend, '/brand/bookings');

      expect(find.text('Lieu 3'), findsNothing);
      await h.tapText('Voir plus');

      expect(find.text('Lieu 3'), findsOneWidget);
      expect(
        h.server.to('GET /api/v1/bookings').last.uri.queryParameters['page'],
        '1',
      );
    });
  });

  group('détail (marque)', () {
    testWidgets('équipe, tarifs, total, frais et attente des réponses', (
      tester,
    ) async {
      await _open(tester, _brand(), '/brand/bookings/bk1');

      expect(find.text('Studio Paris'), findsOneWidget);
      expect(find.text('Léa Martin'), findsOneWidget);
      expect(find.text('Noé Durand'), findsOneWidget);
      expect(find.text('Invité'), findsOneWidget);
      expect(find.text('A accepté'), findsOneWidget);
      expect(
        find.text('En attente de la réponse des créateurs invités.'),
        findsOneWidget,
      );
      expect(_money('2 400,00'), findsOneWidget);
      expect(find.textContaining('Frais de plateforme'), findsOneWidget);
      // Pas de chat avant la confirmation.
      expect(find.text('Ouvrir la discussion'), findsNothing);
    });

    testWidgets("tous ont accepté : le paiement n'est pas encore proposé", (
      tester,
    ) async {
      final backend = FakeF4Backend()
        ..addBooking(
          bookingJson('bk1', members: [memberJson('m1', invite: 'ACCEPTED')]),
        );
      await _open(tester, backend, '/brand/bookings/bk1');

      expect(
        find.textContaining('Tous les créateurs ont accepté'),
        findsOneWidget,
      );
    });

    testWidgets('un membre remplacé est signalé', (tester) async {
      final backend = FakeF4Backend()
        ..addBooking(
          bookingJson(
            'bk1',
            members: [
              memberJson('m1', invite: 'DECLINED', replacedBy: 'm3'),
              memberJson('m3', creatorId: 'c3', name: 'Zoé'),
            ],
          ),
        );
      await _open(tester, backend, '/brand/bookings/bk1');

      expect(find.textContaining('remplacé'), findsOneWidget);
      expect(find.text('Zoé'), findsOneWidget);
    });

    testWidgets('historique : replié, puis les changements de statut', (
      tester,
    ) async {
      final backend = _brand()
        ..history['bk1'] = [
          {
            'fromStatus': null,
            'toStatus': 'PENDING',
            'changedAt': '2026-12-01T10:00:00Z',
          },
          {
            'fromStatus': 'PENDING',
            'toStatus': 'CANCELLED',
            'changedAt': '2026-12-02T10:00:00Z',
            'reason': 'Budget gelé',
          },
        ];
      final h = await _open(tester, backend, '/brand/bookings/bk1');

      await h.tapText('Historique');

      expect(find.textContaining('Budget gelé'), findsOneWidget);
      expect(find.text('En attente des créatifs → Annulé'), findsOneWidget);
    });

    testWidgets('annulation : motif, confirmation, puis relecture', (
      tester,
    ) async {
      final backend = _brand();
      final h = await _open(tester, backend, '/brand/bookings/bk1');

      await h.tapText('Annuler la réservation');
      expect(find.text('Annuler cette réservation ?'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Motif (facultatif)'),
        'Budget gelé',
      );
      await h.tapText('Oui, annuler');

      expect(backend.cancels.single, {'id': 'bk1', 'reason': 'Budget gelé'});
      // Le statut vient du serveur (relu), pas d'un état local.
      expect(h.server.to('GET /api/v1/bookings/bk1'), hasLength(2));
      expect(find.text('Cette réservation a été annulée.'), findsOneWidget);
      expect(find.text('Annuler la réservation'), findsNothing);
    });

    testWidgets("« Conserver » n'annule rien", (tester) async {
      final backend = _brand();
      final h = await _open(tester, backend, '/brand/bookings/bk1');

      await h.tapText('Annuler la réservation');
      await h.tapText('Conserver');

      expect(backend.cancels, isEmpty);
    });

    testWidgets('annulation refusée par le serveur : message, puis relecture', (
      tester,
    ) async {
      final backend = _brand()
        ..actionFailure = problem(409, 'ILLEGAL_STATE_TRANSITION');
      final h = await _open(tester, backend, '/brand/bookings/bk1');

      await h.tapText('Annuler la réservation');
      await h.tapText('Oui, annuler');

      expect(
        find.textContaining("Cette action n'est plus possible"),
        findsWidgets,
      );
      expect(h.server.to('GET /api/v1/bookings/bk1'), hasLength(2));
    });

    testWidgets('réservation confirmée : bouton de chat, conversation trouvée '
        'par bookingId', (tester) async {
      final backend = _brand()
        ..addConversation('other', bookingId: 'bk9')
        ..addConversation(
          'k1',
          bookingId: 'bk2',
          messages: [messageJson('x1', content: 'Bonjour')],
        );
      final h = await _open(tester, backend, '/brand/bookings/bk2');

      expect(find.textContaining('Réservation confirmée'), findsOneWidget);
      await h.tapText('Ouvrir la discussion');

      expect(find.text('Discussion'), findsOneWidget);
      expect(find.text('Bonjour'), findsOneWidget);
    });

    testWidgets('chat pas encore ouvert : message clair', (tester) async {
      final backend = _brand();
      final h = await _open(tester, backend, '/brand/bookings/bk2');

      await h.tapText('Ouvrir la discussion');

      expect(
        find.text(
          "La discussion n'est pas encore ouverte pour cette réservation.",
        ),
        findsOneWidget,
      );
    });

    testWidgets(
      'réservation introuvable : erreur claire, pas le détail serveur',
      (tester) async {
        await _open(tester, FakeF4Backend(), '/brand/bookings/inconnue');

        expect(find.text('Réessayer'), findsOneWidget);
        expect(find.textContaining('English detail'), findsNothing);
      },
    );
  });

  group('créateur : missions et invitations', () {
    FakeF4Backend creator() => FakeF4Backend(role: 'CREATOR')
      ..addBooking(
        bookingJson(
          'bk1',
          total: null,
          fee: null,
          members: [
            memberJson('m1'),
            memberJson(
              'm2',
              creatorId: 'c2',
              name: 'Noé Durand',
              role: 'VIDEOGRAPHER',
              rate: null,
            ),
          ],
        ),
      )
      ..addBooking(
        bookingJson(
          'bk2',
          total: null,
          fee: null,
          place: 'Lyon',
          members: [memberJson('m5', invite: 'ACCEPTED')],
        ),
      )
      ..addBooking(
        bookingJson(
          'bk3',
          status: 'CONFIRMED',
          total: null,
          fee: null,
          place: 'Rome',
          members: [memberJson('m6', invite: 'ACCEPTED')],
        ),
      );

    testWidgets("l'onglet Missions liste les réservations, sans total", (
      tester,
    ) async {
      await _open(tester, creator(), '/creator/bookings');

      expect(find.text('Mes missions'), findsOneWidget);
      expect(find.text('Studio Paris'), findsOneWidget);
      expect(find.text('Rome'), findsOneWidget);
      // Un créateur ne voit jamais le total du booking.
      expect(find.textContaining('2 400'), findsNothing);
    });

    testWidgets('invitations : seulement celles où je suis invité', (
      tester,
    ) async {
      await _open(tester, creator(), '/creator/invitations');

      expect(find.text('Studio Paris'), findsOneWidget);
      expect(find.text('Lyon'), findsNothing, reason: 'déjà acceptée');
      expect(find.text('Rome'), findsNothing, reason: 'confirmée');
      expect(find.textContaining('Photographe'), findsOneWidget);
      expect(find.textContaining('800,00'), findsOneWidget);
      expect(find.textContaining('Réponse avant le'), findsOneWidget);
    });

    testWidgets('accepter : confirmation, puis relecture de la liste', (
      tester,
    ) async {
      final backend = creator();
      final h = await _open(tester, backend, '/creator/invitations');

      await h.tapText('Accepter');
      expect(find.text("Accepter l'invitation ?"), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Accepter').last);
      await tester.pumpAndSettle();

      expect(backend.answers, ['accept:bk1:m1']);
      expect(find.text('Aucune invitation en attente'), findsOneWidget);
    });

    testWidgets('refuser : confirmation destructive, puis liste vide', (
      tester,
    ) async {
      final backend = creator();
      final h = await _open(tester, backend, '/creator/invitations');

      await h.tapText('Refuser');
      expect(find.text("Refuser l'invitation ?"), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Refuser').last);
      await tester.pumpAndSettle();

      expect(backend.answers, ['decline:bk1:m1']);
      expect(find.text('Aucune invitation en attente'), findsOneWidget);
    });

    testWidgets("annuler la confirmation n'envoie rien", (tester) async {
      final backend = creator();
      final h = await _open(tester, backend, '/creator/invitations');

      await h.tapText('Accepter');
      await h.tapText('Annuler');

      expect(backend.answers, isEmpty);
    });

    testWidgets('invitation expirée : message clair, liste relue', (
      tester,
    ) async {
      final backend = creator()..actionFailure = problem(409, 'INVITE_EXPIRED');
      final h = await _open(tester, backend, '/creator/invitations');

      await h.tapText('Accepter');
      await tester.tap(find.widgetWithText(FilledButton, 'Accepter').last);
      await tester.pumpAndSettle();

      expect(find.text('Cette invitation a expiré.'), findsOneWidget);
      expect(find.textContaining('English detail'), findsNothing);
    });

    testWidgets('détail : mon tarif seulement, accepter depuis le détail', (
      tester,
    ) async {
      final backend = creator();
      final h = await _open(tester, backend, '/creator/bookings/bk1');

      expect(find.textContaining('Léa Martin (vous)'), findsOneWidget);
      expect(find.textContaining('800,00'), findsWidgets);
      expect(find.text('Invitation reçue'), findsOneWidget);
      expect(find.textContaining('Frais de plateforme'), findsNothing);
      expect(find.text('Annuler la réservation'), findsNothing);

      await h.tapText('Accepter');
      await tester.tap(find.widgetWithText(FilledButton, 'Accepter').last);
      await tester.pumpAndSettle();

      expect(backend.answers, ['accept:bk1:m1']);
      expect(find.text('Invitation reçue'), findsNothing);
      expect(
        find.text('Vous avez déjà répondu à cette invitation.'),
        findsOneWidget,
      );
    });

    testWidgets("accueil : nombre d'invitations en attente", (tester) async {
      final h = await _open(tester, creator(), '/creator');

      expect(find.text('1 invitation en attente'), findsOneWidget);
      await h.tapText('Voir mes invitations');
      expect(find.text('Studio Paris'), findsOneWidget);
    });
  });
}
