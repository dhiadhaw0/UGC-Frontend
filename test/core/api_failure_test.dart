import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/errors/api_failure.dart';

RequestOptions get _req => RequestOptions(path: '/x');

DioException _bad(int status, Object? data, {Map<String, List<String>>? h}) =>
    DioException(
      requestOptions: _req,
      type: DioExceptionType.badResponse,
      response: Response<dynamic>(
        requestOptions: _req,
        statusCode: status,
        data: data,
        headers: Headers.fromMap(h ?? {}),
      ),
    );

void main() {
  group('ApiFailure.fromDio', () {
    test('lit une erreur RFC 7807 : statut, code, erreurs de champ', () {
      final failure = ApiFailure.fromDio(
        _bad(400, {
          'status': 400,
          'code': 'VALIDATION_FAILED',
          'detail': 'One or more fields are invalid',
          'errors': [
            {
              'field': 'email',
              'message': 'must be a well-formed email address',
            },
          ],
        }),
      );

      expect(failure.kind, FailureKind.server);
      expect(failure.status, 400);
      expect(failure.code, 'VALIDATION_FAILED');
      expect(failure.violationFor('email')?.message, contains('well-formed'));
      expect(failure.violationFor('password'), isNull);
    });

    test('lit les violations de règle métier (422) avec leur code', () {
      final failure = ApiFailure.fromDio(
        _bad(422, {
          'code': 'ACCOUNT_HAS_OPEN_OBLIGATIONS',
          'errors': [
            {'field': 'bookings', 'code': 'OPEN_BOOKINGS', 'message': 'x'},
          ],
        }),
      );

      expect(failure.fieldErrors.single.code, 'OPEN_BOOKINGS');
    });

    test('corps en texte JSON accepté', () {
      final failure = ApiFailure.fromDio(
        _bad(409, '{"code":"CONCURRENT_MODIFICATION"}'),
      );

      expect(failure.code, 'CONCURRENT_MODIFICATION');
    });

    test('corps illisible : échec serveur sans code, sans plantage', () {
      final failure = ApiFailure.fromDio(_bad(502, '<html>Bad gateway</html>'));

      expect(failure.status, 502);
      expect(failure.code, isNull);
    });

    test('429 : lit Retry-After', () {
      final failure = ApiFailure.fromDio(
        _bad(
          429,
          {'code': 'RATE_LIMITED'},
          h: {
            'retry-after': ['30'],
          },
        ),
      );

      expect(failure.isRateLimited, isTrue);
      expect(failure.retryAfter, const Duration(seconds: 30));
    });

    test('réseau coupé et délais', () {
      expect(
        ApiFailure.fromDio(
          DioException(
            requestOptions: _req,
            type: DioExceptionType.connectionError,
          ),
        ).isNetwork,
        isTrue,
      );
      expect(
        ApiFailure.fromDio(
          DioException(
            requestOptions: _req,
            type: DioExceptionType.receiveTimeout,
          ),
        ).kind,
        FailureKind.timeout,
      );
    });

    test('réponse 2xx illisible (désérialisation) : INVALID_RESPONSE', () {
      final failure = ApiFailure.fromDio(
        DioException(
          requestOptions: _req,
          response: Response<dynamic>(requestOptions: _req, statusCode: 200),
        ),
      );

      expect(failure.code, 'INVALID_RESPONSE');
    });

    test(
      'idempotent : une erreur déjà convertie est renvoyée telle quelle',
      () {
        const original = ApiFailure(kind: FailureKind.server, code: 'X');
        final again = ApiFailure.fromDio(
          DioException(requestOptions: _req, error: original),
        );

        expect(again, same(original));
      },
    );

    test('toString ne contient jamais le détail du serveur', () {
      final failure = ApiFailure.fromDio(
        _bad(401, {'code': 'INVALID_CREDENTIALS', 'detail': 'secret@mail.com'}),
      );

      expect(failure.toString(), isNot(contains('secret')));
    });
  });
}
