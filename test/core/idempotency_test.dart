import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/api/idempotency.dart';

final _uuidV4 = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
);

void main() {
  test('la clé est un UUID v4', () {
    expect(IdempotencyKeys().keyFor('booking:b1:t1'), matches(_uuidV4));
  });

  test(
    "une intention garde sa clé tant que le résultat n'est pas confirmé",
    () {
      final keys = IdempotencyKeys();

      final first = keys.keyFor('booking:b1:t1');

      expect(
        keys.keyFor('booking:b1:t1'),
        first,
        reason: 'nouvel essai : même clé',
      );
      expect(keys.keyFor('booking:b1:t1'), first);
      expect(keys.hasPending('booking:b1:t1'), isTrue);
    },
  );

  test('des intentions différentes ont des clés différentes', () {
    final keys = IdempotencyKeys();

    expect(keys.keyFor('booking:b1:t1'), isNot(keys.keyFor('booking:b1:t2')));
    expect(keys.keyFor('booking:b1:t1'), isNot(keys.keyFor('pay:b1')));
  });

  test(
    'après confirmation, une nouvelle intention identique a une nouvelle clé',
    () {
      final keys = IdempotencyKeys();
      final first = keys.keyFor('booking:b1:t1');

      keys.complete('booking:b1:t1');

      expect(keys.hasPending('booking:b1:t1'), isFalse);
      expect(keys.keyFor('booking:b1:t1'), isNot(first));
    },
  );

  test('compléter une intention inconnue est sans effet', () {
    final keys = IdempotencyKeys()..complete('rien');
    expect(keys.hasPending('rien'), isFalse);
  });
}
