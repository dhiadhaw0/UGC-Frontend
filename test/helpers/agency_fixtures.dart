import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'market_fixtures.dart';
import 'pump_yougc.dart';

/// Un membre d'agence tel que le serveur le renvoie.
Map<String, Object?> agencyMember({
  required String creatorId,
  required String name,
  int bps = 0,
  String status = 'ACTIVE',
  bool owner = false,
  bool manager = false,
}) => {
  'memberId': 'm-$creatorId',
  'creator': marketCreator(id: creatorId, name: name),
  'status': status,
  'shareBps': bps,
  'owner': owner,
  'accountManager': manager,
};

/// Agence « Studio Lune » : Léa (propriétaire, `c1`) 50 %, Ana (`c2`) 30 %,
/// Ben (`c3`) 20 %. [ownedByMe] décide si l'utilisateur connecté est Léa.
Map<String, Object?> luneAgency({bool ownedByMe = true, int myBps = 5000}) => {
  'id': 'ag1',
  'name': 'Studio Lune',
  'description': 'Vidéo et son',
  'ownerCreatorId': 'c1',
  'accountManagerCreatorId': 'c2',
  'ownedByMe': ownedByMe,
  'myShareBps': myBps,
  'members': [
    agencyMember(creatorId: 'c1', name: 'Léa', bps: 5000, owner: true),
    agencyMember(creatorId: 'c2', name: 'Ana', bps: 3000, manager: true),
    agencyMember(creatorId: 'c3', name: 'Ben', bps: 2000),
  ],
};

/// Backend du mode agence : garde l'état en mémoire (créer, inviter, répartir,
/// quitter), comme le vrai serveur. Les requêtes sont lisibles via [server].
class FakeAgencyBackend {
  new(this.server, {this.agency}) {
    ['c2', 'c3', 'c4'].forEach(_registerRemoval);
    server
      ..on('GET /api/v1/agencies/me', (_) {
        final a = agency;
        return a == null ? problem(404, 'NOT_FOUND') : jsonResponse(200, a);
      })
      ..on('POST /api/v1/agencies', (r) {
        final body = server.bodyOf(r);
        created.add(body);
        agency = {
          'id': 'ag9',
          'name': body['name'],
          'description': body['description'],
          'ownerCreatorId': 'c1',
          'ownedByMe': true,
          'myShareBps': 10000,
          'members': [
            agencyMember(creatorId: 'c1', name: 'Léa', bps: 10000, owner: true),
          ],
        };
        invitations.clear();
        return jsonResponse(201, agency);
      })
      ..on('PUT /api/v1/agencies/me', (r) {
        final body = server.bodyOf(r);
        updates.add(body);
        agency = {...?agency, ...body};
        return jsonResponse(200, agency);
      })
      ..on('POST /api/v1/agencies/me/members', (r) {
        final body = server.bodyOf(r);
        invites.add(body['creatorId']! as String);
        final failure = inviteFailure;
        if (failure != null) return failure;
        final id = body['creatorId']! as String;
        (agency!['members']! as List<Object?>).add(
          agencyMember(creatorId: id, name: 'Créateur $id', status: 'INVITED'),
        );
        return jsonResponse(200, agency);
      })
      ..on('PUT /api/v1/agencies/me/shares', (r) {
        final body = server.bodyOf(r);
        shareBodies.add(body);
        final shares = (body['shares']! as List).cast<Map<String, Object?>>();
        final total = shares.fold<int>(
          0,
          (a, s) => a + (s['shareBps']! as int),
        );
        if (total != 10000) return problem(422, 'AGENCY_SHARES_INVALID');
        for (final m
            in (agency!['members']! as List).cast<Map<String, Object?>>()) {
          final id = (m['creator']! as Map<String, Object?>)['id'];
          for (final s in shares) {
            if (s['creatorId'] == id) m['shareBps'] = s['shareBps'];
          }
        }
        return jsonResponse(200, agency);
      })
      ..on('POST /api/v1/agencies/me/leave', (_) {
        left++;
        agency = null;
        return jsonResponse(204, null);
      })
      ..on(
        'GET /api/v1/creators/me/agency-invitations',
        (_) => jsonResponse(200, invitations),
      )
      ..on('POST /api/v1/agency-invitations/i1/accept', (_) {
        accepted++;
        invitations.clear();
        agency = luneAgency(ownedByMe: false, myBps: 0);
        return jsonResponse(200, agency);
      })
      ..on('POST /api/v1/agency-invitations/i1/decline', (_) {
        declined++;
        invitations.clear();
        return jsonResponse(204, null);
      })
      ..on(
        'GET /api/v1/creators/me/agency-payouts',
        (_) => jsonResponse(200, pageJson(payouts)),
      )
      ..on('GET /api/v1/creators/c1/agency', (_) {
        final a = publicAgency;
        return a == null ? problem(404, 'NOT_FOUND') : jsonResponse(200, a);
      })
      ..on(
        'GET /api/v1/creators',
        (_) => jsonResponse(
          200,
          pageJson([for (var i = 2; i < 5; i++) summaryJson(i)]),
        ),
      );
  }

  final FakeServer server;

  void _registerRemoval(String id) =>
      server.on('DELETE /api/v1/agencies/me/members/$id', (r) {
        removed.add(id);
        (agency!['members']! as List<Object?>).removeWhere(
          (m) => ((m! as Map)['creator'] as Map)['id'] == id,
        );
        return jsonResponse(200, agency);
      });

  /// Mon agence (`null` : aucune, le serveur répond 404).
  Map<String, Object?>? agency;

  /// Invitations reçues.
  final List<Map<String, Object?>> invitations = [];

  /// Versements reçus en tant que membre.
  final List<Map<String, Object?>> payouts = [];

  /// Vue publique de l'agence de `c1`.
  Map<String, Object?>? publicAgency;

  /// Réponse forcée de l'invitation (ex. 409 `ALREADY_IN_AGENCY`).
  ResponseBody? inviteFailure;

  final List<Map<String, Object?>> created = [];
  final List<Map<String, Object?>> updates = [];
  final List<Map<String, Object?>> shareBodies = [];
  final List<String> invites = [];
  final List<String> removed = [];
  int left = 0;
  int accepted = 0;
  int declined = 0;
}

/// Invitation de Léa (`c1`) à rejoindre « Studio Lune ».
Map<String, Object?> luneInvitation() => {
  'id': 'i1',
  'agencyId': 'ag1',
  'agencyName': 'Studio Lune',
  'owner': marketCreator(name: 'Léa'),
};

/// Un versement : 120 € bruts, 18 € de commission, 102 € nets.
Map<String, Object?> lunePayout() => {
  'id': 'po1',
  'bookingId': 'bk1',
  'gross': 120,
  'platformFee': 18,
  'net': 102,
  'currency': 'EUR',
  'releasedAt': '2026-12-01T10:00:00Z',
  'createdAt': '2026-12-01T10:00:00Z',
};

/// Serveur d'un créateur avec le mode agence.
(FakeServer, FakeAgencyBackend) creatorAgency({Map<String, Object?>? agency}) {
  final server = creatorServer();
  return (server, FakeAgencyBackend(server, agency: agency));
}

/// Serveur d'une marque avec place de marché et mode agence (profil public).
(FakeServer, FakeAgencyBackend) brandAgency() {
  final (server, _) = brandMarket();
  return (server, FakeAgencyBackend(server));
}

/// Réponse 409 du serveur : le créateur est déjà dans une agence.
ResponseBody problem409() => problem(409, 'ALREADY_IN_AGENCY');

/// Fiche courte d'un créateur de la place de marché.
Map<String, Object?> marketCreatorOf(String id, String name) =>
    marketCreator(id: id, name: name);
