import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/f4_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

Future<YouGcHarness> _open(
  WidgetTester tester,
  FakeF4Backend backend,
  String path,
) async {
  final h = await pumpYouGc(
    tester,
    server: backend.server,
    tokens: storedTokens,
    chatSocket: FakeChatSocket(),
  );
  h.go(path);
  await h.settle();
  return h;
}

void main() {
  group('cloche', () {
    testWidgets("pastille du nombre de non lues sur l'accueil", (tester) async {
      final backend = FakeF4Backend()
        ..addNotification(notificationJson('n1'))
        ..addNotification(notificationJson('n2'))
        ..addNotification(
          notificationJson('n3', readAt: '2026-12-03T09:30:00Z'),
        );
      await _open(tester, backend, '/brand');

      expect(find.byTooltip('Notifications, 2 non lues'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
    });

    testWidgets('aucune non lue : pas de pastille', (tester) async {
      await _open(tester, FakeF4Backend(), '/brand');

      expect(find.byTooltip('Notifications'), findsOneWidget);
      expect(find.byTooltip('Notifications, 1 non lue'), findsNothing);
    });

    testWidgets('toucher la cloche ouvre la liste, retour = compteur relu', (
      tester,
    ) async {
      final backend = FakeF4Backend()..addNotification(notificationJson('n1'));
      final h = await _open(tester, backend, '/brand');

      await tester.tap(find.byTooltip('Notifications, 1 non lue'));
      await tester.pumpAndSettle();
      expect(find.text('Réservation confirmée'), findsOneWidget);

      await h.tapText('Tout marquer comme lu');
      expect(backend.markedAll, 1);
    });

    testWidgets('créateur : la cloche est aussi sur son accueil', (
      tester,
    ) async {
      final backend = FakeF4Backend(role: 'CREATOR')
        ..addNotification(notificationJson('n1', type: 'BOOKING_INVITATION'));
      await _open(tester, backend, '/creator');

      expect(find.byTooltip('Notifications, 1 non lue'), findsOneWidget);
    });
  });

  group('liste', () {
    testWidgets('titre et texte du serveur, non lue signalée', (tester) async {
      final backend = FakeF4Backend()
        ..addNotification(notificationJson('n1'))
        ..addNotification(
          notificationJson(
            'n2',
            title: 'Livraison approuvée',
            readAt: '2026-12-03T09:30:00Z',
          ),
        );
      await _open(tester, backend, '/notifications');

      expect(find.text('Réservation confirmée'), findsOneWidget);
      expect(find.text('Livraison approuvée'), findsOneWidget);
      expect(
        find.textContaining(
          'Le paiement est en séquestre.',
          findRichText: true,
        ),
        findsNWidgets(2),
      );
      // Cloche active (jaune) : une seule des deux notifications est non lue.
      expect(find.byIcon(Icons.notifications_active_rounded), findsOneWidget);
      expect(find.byIcon(Icons.notifications_none_rounded), findsOneWidget);
    });

    testWidgets('aucune notification : état vide', (tester) async {
      await _open(tester, FakeF4Backend(), '/notifications');

      expect(find.text('Aucune notification'), findsOneWidget);
      expect(find.text('Tout marquer comme lu'), findsNothing);
    });

    testWidgets('erreur : « Réessayer » relit', (tester) async {
      final backend = FakeF4Backend()..addNotification(notificationJson('n1'));
      backend.server.on(
        'GET /api/v1/notifications',
        (_) => problem(500, 'INTERNAL_ERROR'),
      );
      final h = await _open(tester, backend, '/notifications');
      expect(find.text('Réessayer'), findsOneWidget);

      backend.server.on(
        'GET /api/v1/notifications',
        (_) => jsonResponse(200, pageOf(backend.notifications)),
      );
      await h.tapText('Réessayer');

      expect(find.text('Réservation confirmée'), findsOneWidget);
    });

    testWidgets('toucher : marquée lue puis ouverture de la réservation', (
      tester,
    ) async {
      final backend = FakeF4Backend()
        ..addBooking(bookingJson('bk1', status: 'CONFIRMED'))
        ..addNotification(notificationJson('n1'));
      final h = await _open(tester, backend, '/notifications');

      await h.tapText('Réservation confirmée');

      expect(backend.readNotifications, ['n1']);
      expect(find.text('Studio Paris'), findsOneWidget);
      expect(find.text('Équipe'), findsOneWidget);
    });

    testWidgets('nouveau message : ouvre la conversation', (tester) async {
      final backend = FakeF4Backend()
        ..addConversation(
          'k1',
          bookingId: 'bk1',
          messages: [messageJson('x1', content: 'Salut !')],
        )
        ..addNotification(
          notificationJson(
            'n1',
            type: 'NEW_MESSAGE',
            title: 'Nouveau message',
            data: {'conversationId': 'k1', 'bookingId': 'bk1'},
          ),
        );
      final h = await _open(tester, backend, '/notifications');

      await h.tapText('Nouveau message');

      expect(find.text('Discussion'), findsOneWidget);
      expect(find.text('Salut !'), findsOneWidget);
    });

    testWidgets('créateur : une invitation ouvre « Invitations »', (
      tester,
    ) async {
      final backend = FakeF4Backend(role: 'CREATOR')
        ..addBooking(bookingJson('bk1', total: null, fee: null))
        ..addNotification(
          notificationJson(
            'n1',
            type: 'BOOKING_INVITATION',
            title: 'Nouvelle invitation',
          ),
        );
      final h = await _open(tester, backend, '/notifications');

      await h.tapText('Nouvelle invitation');

      expect(find.text('Invitations'), findsWidgets);
      expect(find.text('Studio Paris'), findsOneWidget);
    });

    testWidgets('type inconnu : lue, mais aucun écran, aucune erreur', (
      tester,
    ) async {
      final backend = FakeF4Backend()
        ..addNotification(
          notificationJson(
            'n1',
            type: 'TYPE_DU_FUTUR',
            title: 'Nouveauté',
            data: {},
          ),
        );
      final h = await _open(tester, backend, '/notifications');

      await h.tapText('Nouveauté');

      expect(backend.readNotifications, ['n1']);
      expect(find.text('Notifications'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('« Tout marquer comme lu » relit liste et compteur', (
      tester,
    ) async {
      final backend = FakeF4Backend()
        ..addNotification(notificationJson('n1'))
        ..addNotification(notificationJson('n2'));
      final h = await _open(tester, backend, '/notifications');

      await h.tapText('Tout marquer comme lu');

      expect(backend.markedAll, 1);
      expect(backend.unread, 0);
      expect(find.text('Tout marquer comme lu'), findsNothing);
      expect(find.byIcon(Icons.notifications_active_rounded), findsNothing);
    });
  });

  group('enregistrement push', () {
    testWidgets("jeton disponible : POST /devices à l'ouverture de session", (
      tester,
    ) async {
      final backend = FakeF4Backend();
      final h = await pumpYouGc(
        tester,
        server: backend.server,
        tokens: storedTokens,
        chatSocket: FakeChatSocket(),
        pushSource: FakePushSource(token: 'fcm-token-1'),
      );
      await h.settle();

      expect(backend.devices.single, {
        'token': 'fcm-token-1',
        'platform': 'ANDROID',
      });
    });

    testWidgets('jeton renouvelé : enregistré à nouveau', (tester) async {
      final backend = FakeF4Backend();
      final source = FakePushSource(token: 'fcm-1');
      final h = await pumpYouGc(
        tester,
        server: backend.server,
        tokens: storedTokens,
        chatSocket: FakeChatSocket(),
        pushSource: source,
      );
      await h.settle();

      source.rotate('fcm-2');
      await h.settle();

      expect(backend.devices.map((d) => d['token']), ['fcm-1', 'fcm-2']);
    });

    testWidgets("sans push (FCM non configuré) : rien n'est envoyé", (
      tester,
    ) async {
      final backend = FakeF4Backend();
      final h = await pumpYouGc(
        tester,
        server: backend.server,
        tokens: storedTokens,
        chatSocket: FakeChatSocket(),
      );
      await h.settle();

      expect(backend.devices, isEmpty);
    });

    testWidgets("échec d'enregistrement : sans effet visible", (tester) async {
      final backend = FakeF4Backend();
      backend.server.on(
        'POST /api/v1/devices',
        (_) => problem(500, 'INTERNAL_ERROR'),
      );
      final h = await pumpYouGc(
        tester,
        server: backend.server,
        tokens: storedTokens,
        chatSocket: FakeChatSocket(),
        pushSource: FakePushSource(token: 'fcm-1'),
      );
      await h.settle();

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
