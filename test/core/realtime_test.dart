import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/realtime/chat_event.dart';
import 'package:yougc/core/realtime/chat_socket.dart';
import 'package:yougc/core/realtime/socket_token.dart';

String _jwt(Map<String, Object?> payload) {
  String enc(Object o) =>
      base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');
  return '${enc({'alg': 'HS256'})}.${enc(payload)}.signature';
}

void main() {
  group('reconnectDelayFor : attente croissante', () {
    test('1 s, 2 s, 4 s, 8 s…', () {
      expect(
        [for (var i = 0; i < 4; i++) reconnectDelayFor(i).inSeconds],
        [1, 2, 4, 8],
      );
    });

    test('plafonnée', () {
      expect(reconnectDelayFor(5).inSeconds, 30);
      expect(reconnectDelayFor(50).inSeconds, 30);
      expect(
        reconnectDelayFor(10, max: const Duration(seconds: 10)).inSeconds,
        10,
      );
    });

    test("tentative négative : pas d'attente négative", () {
      expect(reconnectDelayFor(-3).inSeconds, 1);
    });
  });

  group('ChatEvent.tryParse', () {
    test('nouveau message', () {
      final event = ChatEvent.tryParse({
        'type': 'MESSAGE',
        'conversationId': 'k1',
        'message': {
          'id': 'x1',
          'conversationId': 'k1',
          'messageType': 'TEXT',
          'content': 'Salut',
        },
        'at': '2026-12-02T10:00:00Z',
      });

      expect(event?.type, ChatEventType.message);
      expect(event?.conversationId, 'k1');
      expect(event?.message?.content, 'Salut');
      expect(event?.at, DateTime.utc(2026, 12, 2, 10));
    });

    test('accusé de lecture', () {
      final event = ChatEvent.tryParse({
        'type': 'READ',
        'conversationId': 'k1',
        'userId': 'u2',
        'at': '2026-12-02T10:00:00Z',
      });

      expect(event?.type, ChatEventType.read);
      expect(event?.userId, 'u2');
      expect(event?.message, isNull);
    });

    test("mise à jour d'un message", () {
      final event = ChatEvent.tryParse({
        'type': 'UPDATED',
        'conversationId': 'k1',
        'message': {'id': 'x1', 'hidden': true},
      });

      expect(event?.type, ChatEventType.updated);
      expect(event?.message?.hidden, isTrue);
    });

    test('type inconnu (backend plus récent) : reconnu comme tel', () {
      expect(
        ChatEvent.tryParse({'type': 'TYPING', 'conversationId': 'k1'})?.type,
        ChatEventType.unknown,
      );
    });

    test('forme inattendue : ignorée sans exception', () {
      expect(ChatEvent.tryParse('pas du json objet'), isNull);
      expect(ChatEvent.tryParse({'type': 'MESSAGE'}), isNull);
      expect(ChatEvent.tryParse(null), isNull);
    });
  });

  group('jwtExpiry', () {
    test('lit exp', () {
      expect(
        jwtExpiry(_jwt({'exp': 1800000000})),
        DateTime.fromMillisecondsSinceEpoch(1800000000 * 1000, isUtc: true),
      );
    });

    test('jeton illisible ou sans exp : null', () {
      expect(jwtExpiry('pas-un-jwt'), isNull);
      expect(jwtExpiry('a.b.c'), isNull);
      expect(jwtExpiry(_jwt({'sub': 'u1'})), isNull);
    });
  });
}
