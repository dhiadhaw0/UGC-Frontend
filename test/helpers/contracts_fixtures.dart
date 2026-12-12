import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'f4_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Backend des contrats de la réservation `bk1`, avec état en mémoire : les
/// transitions (proposer, signer, refuser, retirer) suivent celles du serveur.
/// Équipe : Léa (`c1`) et Sam (`c2`), acceptés.
class FakeContractsBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/bookings/bk1', (_) {
        return jsonResponse(
          200,
          bookingJson(
            'bk1',
            status: 'CONFIRMED',
            members: [
              memberJson('m1', invite: 'ACCEPTED'),
              memberJson(
                'm2',
                creatorId: 'c2',
                name: 'Sam Roux',
                role: 'VIDEOGRAPHER',
                invite: 'ACCEPTED',
              ),
            ],
          ),
        );
      })
      ..on('GET /api/v1/contract-templates', (_) {
        return jsonResponse(200, [
          {
            'id': 't-fr',
            'code': 'USAGE_RIGHTS',
            'language': 'fr',
            'title': 'Cession des droits d’utilisation',
            'body': 'Texte du modèle',
            'active': true,
          },
        ]);
      })
      ..on(
        'GET /api/v1/bookings/bk1/project/contracts',
        (_) =>
            listFailure ??
            jsonResponse(200, [for (final c in _visible()) _summary(c)]),
      )
      ..on('POST /api/v1/bookings/bk1/project/contracts', (r) {
        final body = server.bodyOf(r);
        calls.add(('create', body));
        if (writeFailure != null) return writeFailure!;
        final c = FakeContract(
          'ct${++seq}',
          body['creatorId'] as String,
          (body['terms'] as Map).cast<String, dynamic>(),
        );
        contracts.add(c);
        return jsonResponse(201, _view(c));
      });
    for (var n = 1; n <= 4; n++) {
      final id = 'ct$n';
      final base = 'bk1/project/contracts/$id';
      server
        ..on('GET /api/v1/bookings/$base', (_) {
          final c = _find(id);
          return c == null
              ? problem(404, 'RESOURCE_NOT_FOUND')
              : jsonResponse(200, _view(c));
        })
        ..on('PUT /api/v1/bookings/$base', (r) {
          calls.add(('update', server.bodyOf(r)));
          if (writeFailure != null) return writeFailure!;
          final c = _find(id)!
            ..terms = (server.bodyOf(r)).cast<String, dynamic>();
          return jsonResponse(200, _view(c));
        })
        ..on('DELETE /api/v1/bookings/$base', (_) {
          calls.add(('delete', {'id': id}));
          contracts.removeWhere((c) => c.id == id);
          return jsonResponse(204, null);
        })
        ..on('POST /api/v1/bookings/$base/propose', (r) {
          calls.add(('propose', server.bodyOf(r)));
          if (writeFailure != null) return writeFailure!;
          final c = _find(id)!
            ..status = 'PROPOSED'
            ..hash = 'a' * 64
            ..signatures.add({
              'role': 'BRAND',
              'signedName': server.bodyOf(r)['signedName'],
              'signedAt': '2026-12-12T10:00:00Z',
            });
          return jsonResponse(200, _view(c));
        })
        ..on('POST /api/v1/bookings/$base/withdraw', (_) {
          calls.add(('withdraw', {'id': id}));
          final c = _find(id)!..status = 'WITHDRAWN';
          return jsonResponse(200, _view(c));
        })
        ..on('POST /api/v1/bookings/$base/sign', (r) {
          calls.add(('sign', server.bodyOf(r)));
          if (writeFailure != null) return writeFailure!;
          final c = _find(id)!
            ..status = 'SIGNED'
            ..signatures.add({
              'role': 'CREATOR',
              'signedName': server.bodyOf(r)['signedName'],
              'signedAt': '2026-12-12T11:00:00Z',
            });
          return jsonResponse(200, _view(c));
        })
        ..on('POST /api/v1/bookings/$base/decline', (r) {
          calls.add(('decline', server.bodyOf(r)));
          final c = _find(id)!
            ..status = 'DECLINED'
            ..declineReason = server.bodyOf(r)['reason'] as String;
          return jsonResponse(200, _view(c));
        })
        ..on('GET /api/v1/bookings/$base/pdf', (_) {
          pdfDownloads++;
          return ResponseBody.fromBytes(
            Uint8List.fromList('%PDF-1.4 test'.codeUnits),
            200,
            headers: {
              Headers.contentTypeHeader: ['application/pdf'],
            },
          );
        });
    }
  }

  final FakeServer server;
  final contracts = <FakeContract>[];
  final calls = <(String, Map<String, dynamic>)>[];
  ResponseBody? listFailure;
  ResponseBody? writeFailure;
  int seq = 0;
  int pdfDownloads = 0;

  /// Rôle du lecteur : un créateur ne voit que le contrat de `c1`.
  bool asCreator = false;

  FakeContract? _find(String id) =>
      contracts.where((c) => c.id == id).firstOrNull;

  Iterable<FakeContract> _visible() =>
      asCreator ? contracts.where((c) => c.creatorId == 'c1') : contracts;

  /// Un contrat déjà présent côté serveur.
  FakeContract seed({
    String creatorId = 'c1',
    String status = 'DRAFT',
    String? declineReason,
  }) {
    final c =
        FakeContract('ct${++seq}', creatorId, {
            'usageScopes': ['SOCIAL', 'WEBSITE'],
            'territoryCodes': <String>[],
            'perpetual': false,
            'usageMonths': 12,
            'exclusivityMonths': 3,
            'exclusivityNote': 'Mode uniquement',
          })
          ..status = status
          ..declineReason = declineReason;
    if (status != 'DRAFT') {
      c
        ..hash = 'b' * 64
        ..signatures.add({
          'role': 'BRAND',
          'signedName': 'Sami Ben Ali',
          'signedAt': '2026-12-12T10:00:00Z',
        });
    }
    if (status == 'SIGNED') {
      c.signatures.add({
        'role': 'CREATOR',
        'signedName': 'Lina Gharbi',
        'signedAt': '2026-12-12T11:00:00Z',
      });
    }
    contracts.add(c);
    return c;
  }

  Map<String, Object?> _summary(FakeContract c) => {
    'id': c.id,
    'creatorId': c.creatorId,
    'creatorName': c.creatorId == 'c1' ? 'Léa Martin' : 'Sam Roux',
    'title': 'Cession des droits d’utilisation',
    'status': c.status,
    'version': 1,
    'signedByBrand': c.signatures.any((s) => s['role'] == 'BRAND'),
    'signedByCreator': c.signatures.any((s) => s['role'] == 'CREATOR'),
    'createdAt': '2026-12-12T09:00:00Z',
  };

  Map<String, Object?> _view(FakeContract c) {
    final codes =
        (c.terms['territoryCodes'] as List?)?.cast<String>() ?? <String>[];
    return {
      'id': c.id,
      'bookingId': 'bk1',
      'creatorId': c.creatorId,
      'creatorName': c.creatorId == 'c1' ? 'Léa Martin' : 'Sam Roux',
      'templateId': 't-fr',
      'language': 'fr',
      'title': 'Cession des droits d’utilisation',
      'body': 'CONTRAT\nArticle 1 - Objet\nTexte complet du contrat.',
      'usageScopes': c.terms['usageScopes'],
      'territoryCodes': codes,
      'worldwide': codes.isEmpty,
      'perpetual': c.terms['perpetual'] ?? false,
      'usageMonths': c.terms['usageMonths'],
      'exclusivityMonths': c.terms['exclusivityMonths'] ?? 0,
      'exclusivityNote': c.terms['exclusivityNote'],
      'fee': 800,
      'currency': 'EUR',
      'status': c.status,
      'version': 1,
      'contentHash': c.hash,
      'declineReason': c.declineReason,
      'signatures': c.signatures,
      'createdAt': '2026-12-12T09:00:00Z',
    };
  }
}

class FakeContract {
  new(this.id, this.creatorId, this.terms);

  final String id;
  final String creatorId;
  Map<String, dynamic> terms;
  String status = 'DRAFT';
  String? hash;
  String? declineReason;
  final signatures = <Map<String, Object?>>[];
}

/// La marque connectée, avec les contrats du projet.
(FakeServer, FakeContractsBackend) brandContracts() {
  final server = brandServer();
  return (server, FakeContractsBackend(server));
}

/// Léa (`c1`) connectée, avec ses contrats.
(FakeServer, FakeContractsBackend) creatorContracts() {
  final server = creatorServer();
  return (server, FakeContractsBackend(server)..asCreator = true);
}
