import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/features/profile/application/portfolio_controller.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';

import '../../helpers/fakes.dart';
import '../../helpers/pump_yougc.dart';

UploadSource _image(String name, {int chunks = 3}) => UploadSource(
  name: name,
  size: chunks * 10,
  contentType: 'image/jpeg',
  open: () =>
      Stream.fromIterable([for (var i = 0; i < chunks; i++) Uint8List(10)]),
);

/// Backend du portfolio : presign → stockage → enregistrement → profil.
class _Backend {
  new() {
    server
      ..on('POST /api/v1/creators/me/portfolio/presign', (r) {
        presigns++;
        if (presignFailure != null) return presignFailure!;
        final key = 'creators/c1/portfolio/k$presigns.jpg';
        return jsonResponse(200, {
          'uploadUrl': 'https://storage.test/yougc/$key?sig=$presigns',
          'method': 'PUT',
          'headers': {'content-type': 'image/jpeg'},
          'storageKey': key,
        });
      })
      ..on('PUT https://storage.test/*', (_) {
        puts++;
        return storageStatus == 200
            ? jsonResponse(200, null)
            : ResponseBody.fromString('', storageStatus);
      })
      ..on('POST /api/v1/creators/me/portfolio', (r) {
        final body = server.lastBodyOf(r);
        registered.add(body);
        items.add({
          'id': 'item${items.length + 1}',
          'mediaUrl': 'https://cdn.test/${body['storageKey']}',
          'mediaType': 'IMAGE',
          'title': body['title'],
          'position': items.length,
        });
        return jsonResponse(201, items.last);
      })
      ..on(
        'GET /api/v1/creators/me',
        (_) => jsonResponse(200, {
          'id': 'c1',
          'verificationStatus': 'PENDING',
          'portfolio': items,
        }),
      );
  }

  final server = FakeServer();
  int presigns = 0;
  int puts = 0;
  int storageStatus = 200;
  ResponseBody? presignFailure;
  final List<Map<String, dynamic>> registered = [];
  final List<Map<String, Object?>> items = [];
}

extension on FakeServer {
  Map<String, dynamic> lastBodyOf(RequestOptions r) {
    final data = r.data;
    return (data is String ? jsonDecode(data) : data) as Map<String, dynamic>;
  }
}

Future<void> _until(bool Function() condition) async {
  for (var i = 0; i < 500 && !condition(); i++) {
    await Future<void>.delayed(Duration.zero);
  }
  expect(condition(), isTrue, reason: 'condition jamais atteinte');
}

void main() {
  tearDown(disposeContainers);

  late _Backend backend;
  late ProviderContainer container;
  late List<List<PortfolioUpload>> history;

  PortfolioController notifier() =>
      container.read(portfolioControllerProvider.notifier);
  List<PortfolioUpload> state() => container.read(portfolioControllerProvider);

  setUp(() {
    backend = _Backend();
    container = fakeContainer(adapter: backend.server.adapter);
    history = [];
    container
      ..listen(portfolioControllerProvider, (_, next) => history.add(next))
      // Le profil est observé : on vérifie qu'il est relu après un ajout.
      ..listen(ownCreatorProfileProvider, (_, _) {});
  });

  test(
    'un fichier : presign, envoi, enregistrement, puis profil relu',
    () async {
      await container.read(ownCreatorProfileProvider.future);
      expect(backend.server.to('GET /api/v1/creators/me'), hasLength(1));

      notifier().add([_image('Ma photo.jpg')]);
      await _until(() => state().isEmpty && backend.registered.isNotEmpty);
      await container.read(ownCreatorProfileProvider.future);

      expect(backend.presigns, 1);
      expect(backend.puts, 1);
      expect(
        backend.registered.single['storageKey'],
        'creators/c1/portfolio/k1.jpg',
      );
      expect(
        backend.registered.single['title'],
        'Ma photo',
        reason: 'nom sans extension',
      );
      expect(
        backend.server.to('GET /api/v1/creators/me'),
        hasLength(2),
        reason: 'le serveur reste la source de vérité : portfolio relu',
      );
      final profile = container.read(ownCreatorProfileProvider).requireValue;
      expect(profile.portfolio, hasLength(1));
    },
  );

  test('la progression passe par uploading puis disparaît à la fin', () async {
    notifier().add([_image('a.jpg', chunks: 4)]);
    await _until(() => state().isEmpty && backend.registered.isNotEmpty);

    final statuses = {
      for (final snapshot in history)
        for (final u in snapshot) u.status,
    };
    expect(statuses, contains(PortfolioUploadStatus.uploading));
    final progresses = [
      for (final snapshot in history)
        for (final u in snapshot) u.progress,
    ];
    expect(progresses.any((p) => p > 0 && p < 1), isTrue);
  });

  test("plusieurs fichiers : un envoi à la fois, dans l'ordre", () async {
    notifier().add([_image('a.jpg'), _image('b.jpg'), _image('c.jpg')]);
    await _until(() => state().isEmpty && backend.registered.length == 3);

    expect(backend.registered.map((b) => b['title']), ['a', 'b', 'c']);
    // Jamais deux envois simultanés : à tout instant au plus un « uploading ».
    for (final snapshot in history) {
      expect(
        snapshot
            .where((u) => u.status == PortfolioUploadStatus.uploading)
            .length,
        lessThanOrEqualTo(1),
      );
    }
  });

  test(
    'fichier refusé avant envoi (type) : échec, aucun appel réseau',
    () async {
      notifier().add([
        UploadSource(
          name: 'virus.exe',
          size: 10,
          contentType: 'application/x-msdownload',
          open: () => Stream.value(Uint8List(10)),
        ),
      ]);
      await _until(
        () => state().any((u) => u.status == PortfolioUploadStatus.failed),
      );

      final error = state().single.error;
      expect(error, isA<UploadFailure>());
      expect(
        (error! as UploadFailure).reason,
        UploadFailureReason.unsupportedType,
      );
      expect(backend.server.requests, isEmpty);
    },
  );

  test(
    'portfolio plein (422) : échec affichable, puis reprise réussie',
    () async {
      backend.presignFailure = problem(422, 'PORTFOLIO_FULL');
      notifier().add([_image('a.jpg')]);
      await _until(
        () => state().any((u) => u.status == PortfolioUploadStatus.failed),
      );

      expect((state().single.error! as ApiFailure).code, 'PORTFOLIO_FULL');
      expect(backend.puts, 0, reason: 'rien envoyé au stockage');

      backend.presignFailure = null;
      notifier().retry(state().single.id);
      await _until(() => state().isEmpty && backend.registered.isNotEmpty);
      expect(backend.puts, 1);
    },
  );

  test(
    'stockage qui refuse (403) : échec, la reprise demande une NOUVELLE URL',
    () async {
      backend.storageStatus = 403;
      notifier().add([_image('a.jpg')]);
      await _until(
        () => state().any((u) => u.status == PortfolioUploadStatus.failed),
      );

      expect(
        (state().single.error! as UploadFailure).reason,
        UploadFailureReason.rejected,
      );
      expect(backend.registered, isEmpty, reason: 'jamais enregistré');

      backend.storageStatus = 200;
      notifier().retry(state().single.id);
      await _until(() => state().isEmpty && backend.registered.isNotEmpty);
      expect(backend.presigns, 2, reason: 'lien signé renouvelé');
    },
  );

  test(
    "annuler en cours d'envoi : retiré de la liste, jamais enregistré",
    () async {
      notifier().add([_image('a.jpg', chunks: 20)]);
      await _until(() => state().isNotEmpty && state().single.progress > 0);
      final id = state().single.id;

      notifier().cancel(id);
      // Laisse le temps à l'annulation de se propager.
      for (var i = 0; i < 100; i++) {
        await Future<void>.delayed(Duration.zero);
      }

      expect(state(), isEmpty);
      expect(backend.registered, isEmpty);
    },
  );

  test('annuler un fichier en attente ne perturbe pas les autres', () async {
    notifier().add([
      _image('a.jpg', chunks: 10),
      _image('b.jpg'),
      _image('c.jpg'),
    ]);
    await _until(() => state().length == 3);
    notifier().cancel(state()[1].id); // « b »

    await _until(() => state().isEmpty && backend.registered.length == 2);

    expect(backend.registered.map((b) => b['title']), ['a', 'c']);
  });

  test("quitter l'écran (dispose) annule les envois en cours", () async {
    notifier().add([_image('a.jpg', chunks: 50)]);
    await _until(() => state().isNotEmpty && state().single.progress > 0);

    container.dispose();
    for (var i = 0; i < 100; i++) {
      await Future<void>.delayed(Duration.zero);
    }

    expect(backend.registered, isEmpty);
  });
}
