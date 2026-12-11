import 'package:flutter_test/flutter_test.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:yougc/core/observability/sentry_scrubber.dart';

void main() {
  test('masque e-mails et jetons dans un texte', () {
    final text = SentryScrubber.redact(
      'Échec pour jane.doe+x@example.com avec Bearer abc.def-123 et '
      'eyJhbGciOi.eyJzdWIiOi.SflKxwRJ',
    );
    expect(text, isNot(contains('example.com')));
    expect(text, isNot(contains('abc.def-123')));
    expect(text, isNot(contains('eyJ')));
    expect(text, contains('[e-mail]'));
  });

  test('un événement part sans utilisateur, requête ni donnée de réseau', () {
    final event = SentryEvent(
      user: SentryUser(id: 'u1', email: 'a@b.fr', ipAddress: '1.2.3.4'),
      request: SentryRequest(
        url: 'https://api.test/api/v1/me?email=a@b.fr',
        headers: {'Authorization': 'Bearer secret.token.value'},
        data: {'password': 'x'},
      ),
      serverName: 'poste-de-jane',
      message: SentryMessage('Erreur pour a@b.fr'),
      exceptions: [
        SentryException(type: 'StateError', value: 'Bad state: a@b.fr'),
      ],
      breadcrumbs: [
        Breadcrumb(message: 'GET /me', type: 'http'),
        Breadcrumb(message: '/brand/bookings/b1', type: 'navigation'),
        Breadcrumb(message: 'Tap sur a@b.fr', category: 'ui.click'),
      ],
    );

    final result = SentryScrubber.beforeSend(event, Hint())!;

    expect(result.user, isNull);
    expect(result.request, isNull);
    expect(result.serverName, isNull);
    expect(result.message!.formatted, isNot(contains('a@b.fr')));
    expect(result.exceptions!.single.value, isNot(contains('a@b.fr')));
    expect(result.breadcrumbs, hasLength(1));
    expect(result.breadcrumbs!.single.message, isNot(contains('a@b.fr')));
  });

  test('fils d’Ariane réseau et navigation écartés', () {
    expect(
      SentryScrubber.beforeBreadcrumb(
        Breadcrumb(type: 'http', message: 'x'),
        Hint(),
      ),
      isNull,
    );
    expect(
      SentryScrubber.beforeBreadcrumb(
        Breadcrumb(type: 'navigation', message: 'x'),
        Hint(),
      ),
      isNull,
    );
    expect(
      SentryScrubber.beforeBreadcrumb(
        Breadcrumb(category: 'ui.click', message: 'x'),
        Hint(),
      ),
      isNotNull,
    );
    expect(SentryScrubber.beforeBreadcrumb(null, Hint()), isNull);
  });
}
