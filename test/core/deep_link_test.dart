import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/links/deep_link.dart';

void main() {
  String? route(String url) => routeForDeepLink(Uri.parse(url));

  test('écrans autorisés, en schéma personnalisé et en https', () {
    expect(route('yougc://app/notifications'), '/notifications');
    expect(route('yougc://app/chat/abc-123'), '/chat/abc-123');
    expect(route('https://yougc.app/brand/bookings/b1'), '/brand/bookings/b1');
    expect(route('yougc://app/creator/bookings/b1'), '/creator/bookings/b1');
    expect(route('yougc://app/creator/offers/cc1'), '/creator/offers/cc1');
    expect(route('yougc://app/brand/ugc/k1'), '/brand/ugc/k1');
    expect(route('yougc://app/creator/me/payout'), '/creator/me/payout');
    expect(route('yougc://app/notifications/'), '/notifications');
  });

  test(
    'vérification et réinitialisation : le jeton est gardé, rien d’autre',
    () {
      expect(
        route('yougc://app/verify-email?token=abc12345XYZ&x=1&redirect=/admin'),
        '/verify-email?token=abc12345XYZ',
      );
      expect(
        route('https://yougc.app/reset-password?token=Tok_en-12.3~'),
        '/reset-password?token=Tok_en-12.3~',
      );
    },
  );

  test('un jeton absent, trop court ou étrange est refusé', () {
    expect(route('yougc://app/verify-email'), isNull);
    expect(route('yougc://app/verify-email?token='), isNull);
    expect(route('yougc://app/verify-email?token=abc'), isNull);
    expect(route('yougc://app/reset-password?token=a b c d e f g h'), isNull);
    expect(route('yougc://app/reset-password?token=../../admin/x'), isNull);
  });

  test('jamais d’écran admin, de réglages ni de chemin inconnu', () {
    for (final url in [
      'yougc://app/admin',
      'yougc://app/admin/payments',
      'yougc://app/settings',
      'yougc://app/login',
      'yougc://app/chat/../admin',
      'yougc://app/chat/a/b',
      'yougc://app/brand/bookings/',
      'yougc://app/',
      'yougc://app',
    ]) {
      expect(route(url), isNull, reason: url);
    }
  });

  test('autres schémas refusés', () {
    expect(route('http://yougc.app/notifications'), isNull);
    expect(route('javascript:alert(1)'), isNull);
    expect(route('file:///notifications'), isNull);
    expect(route('intent://notifications'), isNull);
  });
}
