import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Backend « Mes créateurs » (favoris, listes, récemment vus, recommandations)
/// de la marque. L'état est en mémoire, comme le vrai serveur ; les créateurs
/// sont `c1` (Léa, profil complet) à `c3`.
class FakeCollectionsBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/brands/me/favorite-ids', (_) {
        return idsFailure ?? jsonResponse(200, {'creatorIds': favorites.toList()});
      })
      ..on(
        'GET /api/v1/brands/me/favorites',
        (_) => jsonResponse(
          200,
          pageJson([for (final id in favorites) summaryOf(id)]),
        ),
      )
      ..on(
        'GET /api/v1/brands/me/recently-viewed',
        (_) => jsonResponse(200, [for (final id in viewed) summaryOf(id)]),
      )
      ..on('GET /api/v1/brands/me/recommended-creators', (_) {
        return recommendedFailure ??
            jsonResponse(200, [for (final id in recommended) summaryOf(id)]);
      })
      ..on(
        'GET /api/v1/brands/me/creator-lists',
        (_) => jsonResponse(200, [
          for (final l in lists)
            {
              'id': l.id,
              'name': l.name,
              'memberCount': l.members.length,
            },
        ]),
      )
      ..on('POST /api/v1/brands/me/creator-lists', (r) {
        final name = (server.bodyOf(r)['name']! as String).trim();
        if (listFailure != null) return listFailure!;
        final list = _List('l${++seq}', name);
        lists.add(list);
        return jsonResponse(201, {'id': list.id, 'name': name, 'memberCount': 0});
      });
    for (final id in ['c1', 'c2', 'c3']) {
      server
        ..on('PUT /api/v1/brands/me/favorites/$id', (_) {
          if (favoriteFailure != null) return favoriteFailure!;
          favorites.add(id);
          return jsonResponse(204, null);
        })
        ..on('DELETE /api/v1/brands/me/favorites/$id', (_) {
          favorites.remove(id);
          return jsonResponse(204, null);
        })
        ..on('POST /api/v1/brands/me/recently-viewed/$id', (_) {
          viewRecords.add(id);
          viewed
            ..remove(id)
            ..insert(0, id);
          return jsonResponse(204, null);
        });
    }
    for (var n = 1; n <= 4; n++) {
      final listId = 'l$n';
      server
        ..on('PUT /api/v1/brands/me/creator-lists/$listId', (r) {
          final name = (server.bodyOf(r)['name']! as String).trim();
          _find(listId).name = name;
          return jsonResponse(200, {'id': listId, 'name': name});
        })
        ..on('DELETE /api/v1/brands/me/creator-lists/$listId', (_) {
          lists.removeWhere((l) => l.id == listId);
          return jsonResponse(204, null);
        })
        ..on(
          'GET /api/v1/brands/me/creator-lists/$listId/creators',
          (_) => jsonResponse(
            200,
            pageJson([for (final id in _find(listId).members) summaryOf(id)]),
          ),
        );
      for (final id in ['c1', 'c2', 'c3']) {
        server
          ..on('PUT /api/v1/brands/me/creator-lists/$listId/creators/$id', (_) {
            added.add((listId, id));
            _find(listId).members.add(id);
            return jsonResponse(204, null);
          })
          ..on('DELETE /api/v1/brands/me/creator-lists/$listId/creators/$id', (
            _,
          ) {
            _find(listId).members.remove(id);
            return jsonResponse(204, null);
          });
      }
    }
  }

  final FakeServer server;
  final favorites = <String>{};
  final viewed = <String>[];
  final viewRecords = <String>[];
  final recommended = <String>['c2', 'c3'];
  final lists = <_List>[];
  final added = <(String, String)>[];
  int seq = 0;
  ResponseBody? idsFailure;
  ResponseBody? favoriteFailure;
  ResponseBody? listFailure;
  ResponseBody? recommendedFailure;

  _List _find(String id) => lists.firstWhere((l) => l.id == id);

  /// Une liste déjà créée côté serveur.
  void seedList(String name, {List<String> members = const []}) {
    final list = _List('l${++seq}', name)..members.addAll(members);
    lists.add(list);
  }

  Map<String, Object?> summaryOf(String id) =>
      summaryJson(int.parse(id.substring(1)));
}

class _List {
  new(this.id, this.name);

  final String id;
  String name;
  final members = <String>[];
}

/// Une marque connectée avec « Mes créateurs ».
(FakeServer, FakeCollectionsBackend) brandCollections() {
  final server = brandServer();
  return (server, FakeCollectionsBackend(server));
}
