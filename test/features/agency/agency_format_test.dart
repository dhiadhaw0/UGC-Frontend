import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/features/agency/domain/agency_format.dart';

void main() {
  group('parseShareBps', () {
    test('entiers et décimales, virgule ou point', () {
      expect(parseShareBps('50'), 5000);
      expect(parseShareBps('33,33'), 3333);
      expect(parseShareBps('33.3'), 3330);
      expect(parseShareBps(' 100 '), 10000);
      expect(parseShareBps('0'), 0);
    });

    test('refuse le vide, le négatif, le trop grand et trop de décimales', () {
      expect(parseShareBps(null), isNull);
      expect(parseShareBps(''), isNull);
      expect(parseShareBps('abc'), isNull);
      expect(parseShareBps('-5'), isNull);
      expect(parseShareBps('100.01'), isNull);
      expect(parseShareBps('101'), isNull);
      expect(parseShareBps('12.345'), isNull);
    });
  });

  group('shareInput', () {
    test('aller-retour avec parseShareBps', () {
      for (final bps in [0, 1, 5, 10, 1250, 3333, 5000, 9999, 10000]) {
        expect(parseShareBps(shareInput(bps)), bps, reason: '$bps');
      }
    });

    test('forme courte', () {
      expect(shareInput(5000), '50');
      expect(shareInput(3330), '33.3');
      expect(shareInput(3333), '33.33');
    });
  });

  group('formatShare', () {
    test('sans décimale quand la part est ronde', () {
      expect(formatShare(5000).replaceAll(RegExp(r'\s'), ''), '50%');
    });

    test('deux décimales sinon', () {
      expect(
        formatShare(3333).replaceAll(RegExp(r'\s'), ''),
        contains('33,33'),
      );
    });
  });
}
