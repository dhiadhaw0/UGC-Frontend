import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/realtime/chat_event.dart';
import 'package:yougc/core/realtime/chat_socket.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc_api/yougc_api.dart';

import 'helpers/f4_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/pump_yougc.dart';

class _Setup {
  new(this.backend, this.socket, this.h);

  final FakeF4Backend backend;
  final FakeChatSocket socket;
  final YouGcHarness h;
}

FakeF4Backend _backend({
  List<Map<String, Object?>>? messages,
  int unread = 0,
  int pageSize = 30,
}) => FakeF4Backend()
  ..addBooking(bookingJson('bk1', status: 'CONFIRMED'))
  ..addConversation(
    'k1',
    bookingId: 'bk1',
    unreadCount: unread,
    pageSize: pageSize,
    messages:
        messages ??
        [
          messageJson(
            'x2',
            content: 'À demain !',
            createdAt: '2026-12-02T10:05:00Z',
          ),
          messageJson('x1', sender: me, senderName: 'Moi', content: 'Bonjour'),
        ],
  );

Future<_Setup> _chat(
  WidgetTester tester,
  FakeF4Backend backend, {
  FakeFilePicker? picker,
  String path = '/chat/k1',
}) async {
  final socket = FakeChatSocket();
  final h = await pumpYouGc(
    tester,
    server: backend.server,
    tokens: storedTokens,
    chatSocket: socket,
    picker: picker,
  );
  h.go(path);
  await h.settle();
  return _Setup(backend, socket, h);
}

ChatEvent _message(String id, String content, {String sender = other}) =>
    ChatEvent(
      type: ChatEventType.message,
      conversationId: 'k1',
      message: MessageView.fromJson(
        messageJson(id, content: content, sender: sender),
      ),
    );

void main() {
  group('liste des conversations', () {
    testWidgets('dernier message, non lus, titre = lieu de la prestation', (
      tester,
    ) async {
      final backend = _backend(unread: 3);
      final s = await _chat(tester, backend, path: '/chat');

      expect(find.text('Studio Paris'), findsOneWidget);
      expect(find.text('À demain !'), findsOneWidget);
      expect(find.text('3'), findsWidgets, reason: 'pastille de non lus');
      expect(s.backend.server.to('GET /api/v1/conversations'), isNotEmpty);
    });

    testWidgets("pastille sur l'onglet Messages", (tester) async {
      final s = await _chat(tester, _backend(unread: 2), path: '/brand');

      final rail = find.byType(NavigationRail);
      expect(
        find.descendant(of: rail, matching: find.byType(Badge)),
        findsWidgets,
      );
      expect(
        find.descendant(of: rail, matching: find.text('2')),
        findsOneWidget,
      );
      expect(s.backend.unread, 0);
    });

    testWidgets('aucune conversation : état vide', (tester) async {
      await _chat(tester, FakeF4Backend(), path: '/chat');

      expect(find.text('Aucune conversation'), findsOneWidget);
    });

    testWidgets('toucher une conversation ouvre le fil', (tester) async {
      final s = await _chat(tester, _backend(), path: '/chat');

      await s.h.tapText('Studio Paris');

      expect(find.text('Discussion'), findsOneWidget);
      expect(find.text('Bonjour'), findsOneWidget);
    });
  });

  group('fil de discussion', () {
    testWidgets("historique, accusé de lecture à l'ouverture", (tester) async {
      final s = await _chat(tester, _backend());

      expect(find.text('Bonjour'), findsOneWidget);
      expect(find.text('À demain !'), findsOneWidget);
      expect(find.text('Camille'), findsWidgets);
      expect(s.backend.reads, ['k1']);
      expect(s.socket.listening, {'k1'}, reason: 'abonné au temps réel');
    });

    testWidgets("l'ordre : plus ancien en haut, plus récent en bas", (
      tester,
    ) async {
      await _chat(tester, _backend());

      expect(
        tester.getTopLeft(find.text('Bonjour')).dy,
        lessThan(tester.getTopLeft(find.text('À demain !')).dy),
      );
    });

    testWidgets('conversation vide : invitation à écrire', (tester) async {
      await _chat(tester, _backend(messages: []));

      expect(find.text('Aucun message'), findsOneWidget);
      expect(find.text('Écrivez le premier message.'), findsOneWidget);
    });

    testWidgets('message reçu en temps réel : affiché et marqué lu', (
      tester,
    ) async {
      final s = await _chat(tester, _backend());
      s.socket.emit(_message('x3', 'Je suis arrivé'));
      await tester.pumpAndSettle();

      expect(find.text('Je suis arrivé'), findsOneWidget);
      expect(s.backend.reads, ['k1', 'k1'], reason: "lu à l'arrivée aussi");
    });

    testWidgets("un même message reçu deux fois n'apparaît qu'une fois", (
      tester,
    ) async {
      final s = await _chat(tester, _backend());
      s.socket
        ..emit(_message('x3', 'Doublon'))
        ..emit(_message('x3', 'Doublon'));
      await tester.pumpAndSettle();

      expect(find.text('Doublon'), findsOneWidget);
    });

    testWidgets('envoi : texte en REST, écho WebSocket dédupliqué', (
      tester,
    ) async {
      final s = await _chat(tester, _backend());

      await tester.enterText(find.byType(TextField), '  Parfait  ');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();

      expect(s.backend.sent.single, {
        'messageType': 'TEXT',
        'content': 'Parfait',
      });
      expect(find.text('Parfait'), findsOneWidget);
      // Le serveur rediffuse aussi le message sur le WebSocket.
      s.socket.emit(
        ChatEvent(
          type: ChatEventType.message,
          conversationId: 'k1',
          message: MessageView.fromJson(
            messageJson(
              'sent1',
              sender: me,
              senderName: 'Moi',
              content: 'Parfait',
              createdAt: '2026-12-02T12:01:00Z',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Parfait'), findsOneWidget, reason: 'pas de doublon');
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
        reason: "champ vidé après l'envoi",
      );
    });

    testWidgets("un message vide n'est pas envoyé", (tester) async {
      final s = await _chat(tester, _backend());

      await tester.enterText(find.byType(TextField), '   ');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();

      expect(s.backend.sent, isEmpty);
    });

    testWidgets("échec d'envoi : message d'erreur, « Réessayer » renvoie", (
      tester,
    ) async {
      final backend = _backend();
      backend.sendBehavior.add((_) => problem(403, 'ACCESS_DENIED'));
      final s = await _chat(tester, backend);

      await tester.enterText(find.byType(TextField), 'Salut');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();

      expect(find.text('Salut'), findsOneWidget);
      expect(find.text('Réessayer'), findsOneWidget);
      expect(find.textContaining('English detail'), findsNothing);

      await s.h.tapText('Réessayer');

      expect(s.backend.sent, hasLength(2));
      expect(find.text('Réessayer'), findsNothing);
      expect(find.text('Salut'), findsOneWidget);
    });

    testWidgets('abandonner un envoi échoué', (tester) async {
      final backend = _backend();
      backend.sendBehavior.add((_) => problem(500, 'INTERNAL_ERROR'));
      final s = await _chat(tester, backend);

      await tester.enterText(find.byType(TextField), 'Salut');
      await tester.tap(find.byTooltip('Envoyer'));
      await tester.pumpAndSettle();
      await s.h.tapText('Supprimer');

      expect(find.text('Salut'), findsNothing);
      expect(s.backend.sent, hasLength(1));
    });

    testWidgets("messages envoyés dans l'ordre, un à la fois", (tester) async {
      final s = await _chat(tester, _backend());

      for (final text in ['Un', 'Deux']) {
        await tester.enterText(find.byType(TextField), text);
        await tester.tap(find.byTooltip('Envoyer'));
      }
      await tester.pumpAndSettle();

      expect(s.backend.sent.map((m) => m['content']), ['Un', 'Deux']);
    });

    testWidgets('message système centré, message retiré par la modération', (
      tester,
    ) async {
      await _chat(
        tester,
        _backend(
          messages: [
            messageJson(
              'x3',
              hidden: true,
              content: 'secret',
              createdAt: '2026-12-02T10:03:00Z',
            ),
            messageJson(
              'x2',
              type: 'SYSTEM',
              sender: me,
              content: 'Réservation confirmée',
              createdAt: '2026-12-02T10:02:00Z',
            ),
          ],
        ),
      );

      expect(find.text('Message retiré par la modération'), findsOneWidget);
      expect(find.text('Réservation confirmée'), findsOneWidget);
    });

    testWidgets('« Lu » sous mon dernier message lu', (tester) async {
      final s = await _chat(tester, _backend());
      expect(find.text('Lu'), findsNothing);

      s.socket.emit(
        ChatEvent(
          type: ChatEventType.read,
          conversationId: 'k1',
          userId: other,
          at: DateTime.utc(2026, 12, 2, 11),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Lu'), findsOneWidget);
    });

    testWidgets('mon propre accusé de lecture est ignoré', (tester) async {
      final s = await _chat(tester, _backend());

      s.socket.emit(
        ChatEvent(
          type: ChatEventType.read,
          conversationId: 'k1',
          userId: me,
          at: DateTime.utc(2026, 12, 2, 11),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Lu'), findsNothing);
    });

    testWidgets('pagination vers le haut : messages précédents', (
      tester,
    ) async {
      final many = [
        for (var i = 5; i >= 1; i--)
          messageJson(
            'm$i',
            content: 'Message $i',
            createdAt: '2026-12-02T10:0$i:00Z',
          ),
      ];
      final s = await _chat(tester, _backend(messages: many, pageSize: 2));

      expect(find.text('Message 5'), findsOneWidget);
      expect(find.text('Message 1'), findsNothing);

      // Liste inversée : le bouton se trouve en haut du fil.
      for (var i = 0; i < 4 && find.text('Message 1').evaluate().isEmpty; i++) {
        final more = find.text('Voir les messages précédents');
        if (more.evaluate().isNotEmpty) {
          await tester.ensureVisible(more);
          await tester.tap(more);
        }
        await tester.pumpAndSettle();
      }

      expect(find.text('Message 1'), findsOneWidget);
      expect(
        s.backend.server
            .to('GET /api/v1/conversations/k1/messages')
            .map((r) => r.uri.queryParameters['page']),
        containsAll(['0', '1', '2']),
      );
    });
  });

  group('connexion temps réel', () {
    testWidgets('coupure : bandeau ; reconnexion : historique relu', (
      tester,
    ) async {
      final s = await _chat(tester, _backend());
      expect(find.textContaining('Hors connexion'), findsNothing);

      s.socket.setStatus(SocketStatus.disconnected);
      await tester.pumpAndSettle();
      expect(find.textContaining('Hors connexion'), findsOneWidget);

      // Un message est arrivé pendant la coupure.
      s.backend.thread['k1'] = [
        messageJson(
          'x9',
          content: 'Manqué pendant la coupure',
          createdAt: '2026-12-02T10:30:00Z',
        ),
        ...s.backend.thread['k1']!,
      ];
      final before = s.backend.server
          .to('GET /api/v1/conversations/k1/messages')
          .length;
      s.socket.setStatus(SocketStatus.connected);
      await tester.pumpAndSettle();

      expect(find.textContaining('Hors connexion'), findsNothing);
      expect(find.text('Manqué pendant la coupure'), findsOneWidget);
      expect(
        s.backend.server.to('GET /api/v1/conversations/k1/messages').length,
        before + 1,
        reason: 'une relecture REST à la reconnexion',
      );
    });

    testWidgets('« Connexion en cours… » pendant la tentative', (tester) async {
      final s = await _chat(tester, _backend());

      s.socket.setStatus(SocketStatus.connecting);
      await tester.pumpAndSettle();

      expect(find.text('Connexion en cours…'), findsOneWidget);
    });

    testWidgets("quitter l'écran coupe l'abonnement", (tester) async {
      final s = await _chat(tester, _backend());
      expect(s.socket.listening, {'k1'});

      s.h.go('/brand');
      await s.h.settle();

      expect(s.socket.listening, isEmpty);
    });
  });

  group('pièces jointes', () {
    UploadSource png() => UploadSource.fromBytes(
      'plan.png',
      Uint8List.fromList(List.filled(2048, 1)),
    );

    testWidgets('presign → envoi direct (sans jeton) → message FILE', (
      tester,
    ) async {
      final picker = FakeFilePicker()..nextAttachment = png();
      final s = await _chat(tester, _backend(), picker: picker);

      await tester.tap(find.byTooltip('Joindre un fichier'));
      await tester.pumpAndSettle();

      expect(s.backend.presigns, 1);
      final put = s.backend.server.requests.firstWhere(
        (r) => r.method == 'PUT',
      );
      expect(put.uri.host, 'storage.test');
      expect(
        put.headers.keys.map((k) => k.toLowerCase()),
        isNot(contains('authorization')),
      );
      expect(s.backend.sent.single, {
        'messageType': 'FILE',
        'storageKey': 'chat/k1/file1.png',
      });
      // L'analyse n'est pas terminée : pas de lien.
      expect(find.text('Analyse du fichier en cours…'), findsOneWidget);
    });

    testWidgets('analyse terminée (UPDATED) : le lien apparaît', (
      tester,
    ) async {
      final picker = FakeFilePicker()..nextAttachment = png();
      final s = await _chat(tester, _backend(), picker: picker);
      await tester.tap(find.byTooltip('Joindre un fichier'));
      await tester.pumpAndSettle();
      expect(find.text('Ouvrir la pièce jointe'), findsNothing);

      s.socket.emit(
        ChatEvent(
          type: ChatEventType.updated,
          conversationId: 'k1',
          message: MessageView.fromJson(
            messageJson(
              'sent1',
              sender: me,
              senderName: 'Moi',
              type: 'FILE',
              fileUrl: 'https://files.test/plan.png',
              createdAt: '2026-12-02T12:01:00Z',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Ouvrir la pièce jointe'), findsOneWidget);
      expect(find.text('Analyse du fichier en cours…'), findsNothing);
    });

    testWidgets('fichier infecté : bloqué, jamais de lien', (tester) async {
      await _chat(
        tester,
        _backend(
          messages: [
            messageJson(
              'x1',
              type: 'FILE',
              scan: 'INFECTED',
              fileUrl: 'https://files.test/virus',
            ),
          ],
        ),
      );

      expect(
        find.text("Fichier bloqué par l'analyse de sécurité"),
        findsOneWidget,
      );
      expect(find.text('Ouvrir la pièce jointe'), findsNothing);
    });

    testWidgets('type non accepté : refusé avant tout appel réseau', (
      tester,
    ) async {
      final picker = FakeFilePicker()
        ..nextAttachment = UploadSource.fromBytes(
          'script.exe',
          Uint8List.fromList([1, 2, 3]),
        );
      final s = await _chat(tester, _backend(), picker: picker);

      await tester.tap(find.byTooltip('Joindre un fichier'));
      await tester.pumpAndSettle();

      expect(s.backend.presigns, 0);
      expect(s.backend.sent, isEmpty);
      expect(find.text('Réessayer'), findsOneWidget);
    });

    testWidgets('choix annulé : rien ne part', (tester) async {
      final s = await _chat(tester, _backend(), picker: FakeFilePicker());

      await tester.tap(find.byTooltip('Joindre un fichier'));
      await tester.pumpAndSettle();

      expect(s.backend.presigns, 0);
    });
  });

  group('signalement', () {
    testWidgets("signaler le message d'un autre : POST /reports MESSAGE", (
      tester,
    ) async {
      final s = await _chat(tester, _backend());

      await tester.tap(find.byTooltip('Signaler ce message').first);
      await tester.pumpAndSettle();
      await s.h.tapText('Envoyer le signalement');

      expect(s.backend.reports.single['targetType'], 'MESSAGE');
      expect(s.backend.reports.single['targetId'], 'x2');
      expect(
        find.textContaining('votre signalement a été transmis'),
        findsOneWidget,
      );
    });

    testWidgets('on ne signale pas ses propres messages', (tester) async {
      await _chat(
        tester,
        _backend(
          messages: [
            messageJson('x1', sender: me, senderName: 'Moi', content: 'Moi'),
          ],
        ),
      );

      expect(find.byTooltip('Signaler ce message'), findsNothing);
    });
  });
}
