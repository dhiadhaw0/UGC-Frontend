import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_rules.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc_api/yougc_api.dart';

import '../helpers/fakes.dart';

const _storageUrl =
    'https://storage.test/yougc/creators/c1/portfolio/k1.jpg?X-Amz-Signature=abc';

PresignedUpload _presigned({Map<String, String>? headers}) => PresignedUpload(
  uploadUrl: _storageUrl,
  method: 'PUT',
  headers: headers ?? {'content-type': 'image/jpeg', 'x-amz-meta-x': 'y'},
  storageKey: 'creators/c1/portfolio/k1.jpg',
);

/// Fichier de [chunks] morceaux de 10 octets.
UploadSource _file({
  String name = 'photo.jpg',
  int chunks = 4,
  String? contentType,
}) => UploadSource(
  name: name,
  size: chunks * 10,
  contentType: contentType ?? UploadRules.mimeFromName(name) ?? 'x/y',
  open: () =>
      Stream.fromIterable([for (var i = 0; i < chunks; i++) Uint8List(10)]),
);

void main() {
  late FakeAdapter adapter;
  late UploadService service;
  late List<String> calls;

  setUp(() {
    calls = [];
    adapter = FakeAdapter((r) {
      calls.add('${r.method} ${r.uri.host}');
      return jsonResponse(200, null);
    });
    service = UploadService(Dio()..httpClientAdapter = adapter);
  });

  Future<String> upload(
    UploadSource source, {
    Future<PresignedUpload> Function(String, int)? presign,
    Future<String> Function(String)? confirm,
    void Function(double)? onProgress,
    CancelToken? cancelToken,
  }) => service.upload<String>(
    source: source,
    presign:
        presign ??
        (type, size) async {
          calls.add('presign $type $size');
          return _presigned();
        },
    confirm:
        confirm ??
        (key) async {
          calls.add('confirm $key');
          return key;
        },
    onProgress: onProgress,
    cancelToken: cancelToken,
  );

  group('succès', () {
    test('presign → PUT direct → confirmation, dans cet ordre', () async {
      final key = await upload(_file());

      expect(key, 'creators/c1/portfolio/k1.jpg');
      expect(calls, [
        'presign image/jpeg 40',
        'PUT storage.test',
        'confirm creators/c1/portfolio/k1.jpg',
      ]);
    });

    test('envoie exactement les en-têtes signés, sans jeton Bearer', () async {
      await upload(_file());

      final put = adapter.requests.single;
      expect(put.method, 'PUT');
      expect(put.uri.toString(), _storageUrl, reason: 'URL signée intacte');
      expect(put.headers['content-type'], 'image/jpeg');
      expect(put.headers['x-amz-meta-x'], 'y');
      expect(
        put.headers['Content-Length'] ?? put.headers['content-length'],
        40,
      );
      expect(put.headers.containsKey('Authorization'), isFalse);
    });

    test("ajoute le type MIME s'il manque dans les en-têtes signés", () async {
      await upload(
        _file(),
        presign: (_, _) async => _presigned(headers: {'x-amz-acl': 'private'}),
      );

      expect(
        adapter.requests.single.headers['Content-Type'] ??
            adapter.requests.single.headers['content-type'],
        'image/jpeg',
      );
    });

    test('progression croissante de 0 à 1', () async {
      final seen = <double>[];

      await upload(_file(), onProgress: seen.add);

      expect(seen.first, 0.25);
      expect(seen, orderedEquals([...seen]..sort()));
      expect(seen.last, 1);
      expect(adapter.uploadedBytes.values.single, 40);
    });
  });

  group('validation avant tout appel réseau', () {
    test('type refusé', () async {
      await expectLater(
        upload(_file(name: 'script.exe')),
        throwsA(
          isA<UploadFailure>().having(
            (f) => f.reason,
            'reason',
            UploadFailureReason.unsupportedType,
          ),
        ),
      );
      expect(calls, isEmpty);
    });

    test('image de plus de 15 Mo', () async {
      final big = UploadSource(
        name: 'big.jpg',
        size: UploadRules.maxImageBytes + 1,
        contentType: 'image/jpeg',
        open: () => const Stream.empty(),
      );

      await expectLater(
        upload(big),
        throwsA(
          isA<UploadFailure>().having(
            (f) => f.reason,
            'reason',
            UploadFailureReason.tooLarge,
          ),
        ),
      );
      expect(calls, isEmpty);
    });

    test('une vidéo de 100 Mo est acceptée (limite 500 Mo)', () {
      expect(
        UploadRules.validate(
          contentType: 'video/mp4',
          sizeBytes: 100 * 1024 * 1024,
        ),
        isNull,
      );
      expect(
        UploadRules.validate(
          contentType: 'video/mp4',
          sizeBytes: UploadRules.maxVideoBytes + 1,
        ),
        UploadIssue.tooLarge,
      );
    });

    test(
      'les documents de conseil (Word, Excel, PowerPoint, texte) passent',
      () {
        for (final name in [
          'audit.pdf',
          'plan.docx',
          'calendrier.xlsx',
          'strategie.pptx',
          'notes.txt',
          'mots-cles.csv',
        ]) {
          final mime = UploadRules.mimeFromName(name);
          expect(mime, isNotNull, reason: name);
          expect(UploadRules.kindOf(mime!), UploadKind.document, reason: name);
          expect(
            UploadRules.validate(contentType: mime, sizeBytes: 1024),
            isNull,
            reason: name,
          );
        }
        expect(UploadRules.mimeFromName('virus.exe'), isNull);
        expect(
          UploadRules.validate(
            contentType: 'application/vnd.ms-excel.sheet.macroEnabled.12',
            sizeBytes: 1024,
          ),
          UploadIssue.unsupportedType,
        );
      },
    );

    test('fichier vide', () async {
      final empty = UploadSource(
        name: 'a.jpg',
        size: 0,
        contentType: 'image/jpeg',
        open: () => const Stream.empty(),
      );

      await expectLater(
        upload(empty),
        throwsA(
          isA<UploadFailure>().having(
            (f) => f.reason,
            'reason',
            UploadFailureReason.empty,
          ),
        ),
      );
    });
  });

  group('échecs', () {
    test(
      "presign refusé (portfolio plein) : erreur d'API, rien envoyé",
      () async {
        await expectLater(
          upload(
            _file(),
            presign: (_, _) async => throw DioException(
              requestOptions: RequestOptions(),
              type: DioExceptionType.badResponse,
              error: const ApiFailure(
                kind: FailureKind.server,
                status: 422,
                code: 'PORTFOLIO_FULL',
              ),
              response: Response<dynamic>(
                requestOptions: RequestOptions(),
                statusCode: 422,
                data: {'code': 'PORTFOLIO_FULL'},
              ),
            ),
          ),
          throwsA(
            isA<ApiFailure>().having((f) => f.code, 'code', 'PORTFOLIO_FULL'),
          ),
        );
        expect(adapter.requests, isEmpty);
      },
    );

    test(
      'stockage : 403 (lien expiré) → refusé, pas de confirmation',
      () async {
        adapter.handler = (_) => ResponseBody.fromString('<Error/>', 403);

        await expectLater(
          upload(_file()),
          throwsA(
            isA<UploadFailure>().having(
              (f) => f.reason,
              'reason',
              UploadFailureReason.rejected,
            ),
          ),
        );
        expect(calls.any((c) => c.startsWith('confirm')), isFalse);
      },
    );

    test('stockage : 503 → échec', () async {
      adapter.handler = (_) => ResponseBody.fromString('', 503);

      await expectLater(
        upload(_file()),
        throwsA(
          isA<UploadFailure>().having(
            (f) => f.reason,
            'reason',
            UploadFailureReason.failed,
          ),
        ),
      );
    });

    test("réseau coupé pendant l'envoi → ApiFailure réseau", () async {
      adapter.handler = (r) => throw DioException(
        requestOptions: r,
        type: DioExceptionType.connectionError,
      );

      await expectLater(
        upload(_file()),
        throwsA(isA<ApiFailure>().having((f) => f.isNetwork, 'réseau', isTrue)),
      );
    });

    test("confirmation refusée → l'erreur du backend remonte", () async {
      await expectLater(
        upload(
          _file(),
          confirm: (_) async => throw const ApiFailure(
            kind: FailureKind.server,
            status: 409,
            code: 'PORTFOLIO_ITEM_EXISTS',
          ),
        ),
        throwsA(
          isA<ApiFailure>().having(
            (f) => f.code,
            'code',
            'PORTFOLIO_ITEM_EXISTS',
          ),
        ),
      );
    });

    test('réponse de presign incomplète', () async {
      await expectLater(
        upload(_file(), presign: (_, _) async => PresignedUpload()),
        throwsA(isA<UploadFailure>()),
      );
    });
  });

  group('annulation', () {
    test(
      "annuler en cours d'envoi : UploadFailure.cancelled, pas de confirmation",
      () async {
        final token = CancelToken();

        final future = upload(
          _file(chunks: 8),
          cancelToken: token,
          onProgress: (p) {
            if (p >= 0.25) token.cancel();
          },
        );

        await expectLater(
          future,
          throwsA(
            isA<UploadFailure>().having((f) => f.isCancelled, 'annulé', isTrue),
          ),
        );
        expect(calls.any((c) => c.startsWith('confirm')), isFalse);
      },
    );
  });

  group('reprise manuelle', () {
    test(
      'après un échec, un nouvel essai repart de zéro avec une nouvelle URL',
      () async {
        var presigns = 0;
        var fail = true;
        adapter.handler = (_) =>
            fail ? ResponseBody.fromString('', 503) : jsonResponse(200, null);
        final source = _file();

        await expectLater(
          upload(
            source,
            presign: (_, _) async {
              presigns++;
              return _presigned();
            },
          ),
          throwsA(isA<UploadFailure>()),
        );

        fail = false;
        final key = await upload(
          source,
          presign: (_, _) async {
            presigns++;
            return _presigned();
          },
        );

        expect(key, isNotEmpty);
        expect(presigns, 2);
        expect(
          adapter.uploadedBytes.values.last,
          40,
          reason: 'fichier relu en entier',
        );
      },
    );
  });

  group('UploadRules', () {
    test('types MIME déduits des extensions', () {
      expect(UploadRules.mimeFromName('a.JPG'), 'image/jpeg');
      expect(UploadRules.mimeFromName('clip.mov'), 'video/quicktime');
      expect(UploadRules.mimeFromName('x.pdf'), 'application/pdf');
      expect(UploadRules.mimeFromName('noext'), isNull);
      expect(UploadRules.mimeFromName('a.exe'), isNull);
    });

    test('familles de fichiers', () {
      expect(UploadRules.kindOf('image/webp'), UploadKind.image);
      expect(UploadRules.kindOf('video/webm'), UploadKind.video);
      expect(UploadRules.kindOf('audio/mpeg'), UploadKind.audio);
      expect(UploadRules.kindOf('application/pdf'), UploadKind.document);
      expect(UploadRules.kindOf('text/html'), isNull);
    });
  });
}
