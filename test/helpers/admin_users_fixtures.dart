import 'f2_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Comptes, historique, rôles d'administration et vérification par lot. Le
/// serveur juge tout ; la fausse version applique les règles minimales pour
/// que les écrans relisent un état cohérent.
class FakeAdminUsersBackend {
  new(this.server, {this.role = 'SUPER', this.sections}) {
    users = [
      _user('u1', 'ines@test.com', 'CREATOR', 'Inès Martin'),
      _user('u2', 'acme@test.com', 'BRAND', 'Acme Studio'),
      _user('u3', 'hugo@test.com', 'CREATOR', 'Hugo Roux', status: 'SUSPENDED'),
      _user('a1', 'root@test.com', 'ADMIN', 'Root', adminRole: 'SUPER'),
      _user('a2', 'staff@test.com', 'ADMIN', 'Staff', adminRole: 'SUPPORT'),
    ];
    history['u3'] = [
      {
        'id': 'h1',
        'fromStatus': 'ACTIVE',
        'toStatus': 'SUSPENDED',
        'reason': 'Fraude suspectée',
        'actorId': 'a1',
        'actorEmail': 'root@test.com',
        'createdAt': '2026-12-01T10:00:00Z',
      },
    ];
    server
      ..on(
        'GET /api/v1/admin/me',
        (_) => jsonResponse(200, {
          'userId': 'a1',
          'email': 'root@test.com',
          'role': role,
          'sections': sections ?? _allSections,
        }),
      )
      ..on('GET /api/v1/admin/users', (r) {
        searches.add(Map.of(r.uri.queryParameters));
        final q = (r.uri.queryParameters['q'] ?? '').toLowerCase();
        final type = r.uri.queryParameters['type'];
        final status = r.uri.queryParameters['status'];
        return jsonResponse(
          200,
          pageJson([
            for (final u in users)
              if ((q.isEmpty ||
                      '${u['email']} ${u['displayName']}'
                          .toLowerCase()
                          .contains(q)) &&
                  (type == null || u['userType'] == type) &&
                  (status == null || u['status'] == status))
                u,
          ]),
        );
      })
      ..on('POST /api/v1/admin/admins', (r) {
        final body = server.bodyOf(r);
        created.add(body);
        if ((body['email']! as String).startsWith('dup')) {
          return problem(409, 'EMAIL_ALREADY_REGISTERED');
        }
        final id = 'a${users.length + 1}';
        users.add(
          _user(
            id,
            body['email']! as String,
            'ADMIN',
            (body['firstName'] as String?) ?? 'Admin',
            adminRole: body['role']! as String,
          ),
        );
        _register(id);
        return jsonResponse(201, _detail(id));
      })
      ..on('POST /api/v1/admin/creators/verify-batch', (r) {
        final body = server.bodyOf(r);
        batches.add(body);
        final ids = (body['creatorIds']! as List).cast<String>();
        final results = [
          for (final id in ids)
            if (id == 'c3')
              {'creatorId': id, 'ok': false, 'code': 'NOT_FOUND'}
            else
              {'creatorId': id, 'ok': true, 'status': body['decision']},
        ];
        for (final c in pendingCreators) {
          if (ids.contains(c['id']) && c['id'] != 'c3') {
            c['verificationStatus'] = body['decision'];
          }
        }
        final ok = results.where((x) => x['ok'] == true).length;
        return jsonResponse(200, {
          'succeeded': ok,
          'failed': results.length - ok,
          'results': results,
        });
      })
      ..on('GET /api/v1/admin/creators', (r) {
        final status = r.uri.queryParameters['status'] ?? 'PENDING';
        return jsonResponse(
          200,
          pageJson([
            for (final c in pendingCreators)
              if (c['verificationStatus'] == status) c,
          ]),
        );
      });
    for (final u in users) {
      _register(u['id']! as String);
    }
  }

  final FakeServer server;
  final String role;
  final List<String>? sections;
  late final List<Map<String, Object?>> users;
  final Map<String, List<Map<String, Object?>>> history = {};
  final List<Map<String, String?>> searches = [];
  final List<Map<String, dynamic>> created = [];
  final List<Map<String, dynamic>> batches = [];
  final List<Map<String, dynamic>> suspensions = [];
  final List<Map<String, dynamic>> reactivations = [];
  final List<Map<String, dynamic>> roleChanges = [];

  final List<Map<String, Object?>> pendingCreators = [
    for (final (id, name) in [
      ('c1', 'Inès Martin'),
      ('c2', 'Hugo Roux'),
      ('c3', 'Zoé Lin'),
    ])
      {
        'id': id,
        'userId': 'u$id',
        'displayName': name,
        'username': name.split(' ').first.toLowerCase(),
        'primaryRole': 'PHOTOGRAPHER',
        'country': 'TN',
        'verificationStatus': 'PENDING',
      },
  ];

  static const _allSections = [
    'dashboard',
    'users',
    'creators',
    'payments',
    'disputes',
    'withdrawals',
    'invoices',
    'promos',
    'subscriptions',
    'support',
    'reports',
    'files',
    'briefs',
    'content',
    'catalog',
    'settings',
    'audit',
    'contractTemplates',
    'admins',
  ];

  Map<String, Object?> _user(
    String id,
    String email,
    String type,
    String name, {
    String status = 'ACTIVE',
    String? adminRole,
  }) => {
    'id': id,
    'email': email,
    'userType': type,
    'status': status,
    'displayName': name,
    'adminRole': ?adminRole,
    'emailVerified': true,
    'createdAt': '2026-11-01T10:00:00Z',
  };

  Map<String, Object?> _detail(String id) {
    final u = users.firstWhere((x) => x['id'] == id);
    return {
      ...u,
      'firstName': 'Prénom',
      'lastName': 'Nom',
      'phone': '+216 20 000 000',
      'history': history[id] ?? <Object?>[],
      if (u['userType'] == 'CREATOR') ...{
        'creatorId': 'c-$id',
        'verificationStatus': 'PENDING',
      },
    };
  }

  void _register(String id) {
    server
      ..on('GET /api/v1/admin/users/$id', (_) => jsonResponse(200, _detail(id)))
      ..on('POST /api/v1/admin/users/$id/suspend', (r) {
        final body = server.bodyOf(r);
        suspensions.add({'id': id, ...body});
        if (id == 'a1') return problem(422, 'CANNOT_SUSPEND_SELF');
        final u = users.firstWhere((x) => x['id'] == id);
        if (u['status'] == 'SUSPENDED') {
          return problem(409, 'USER_ALREADY_SUSPENDED');
        }
        _log(
          id,
          u['status']! as String,
          'SUSPENDED',
          body['reason'] as String?,
        );
        u['status'] = 'SUSPENDED';
        return jsonResponse(200, _detail(id));
      })
      ..on('POST /api/v1/admin/users/$id/reactivate', (r) {
        final body = server.bodyOf(r);
        reactivations.add({'id': id, ...body});
        final u = users.firstWhere((x) => x['id'] == id);
        if (u['status'] != 'SUSPENDED') {
          return problem(409, 'USER_NOT_SUSPENDED');
        }
        _log(id, 'SUSPENDED', 'ACTIVE', body['reason'] as String?);
        u['status'] = 'ACTIVE';
        return jsonResponse(200, _detail(id));
      })
      ..on('PUT /api/v1/admin/users/$id/admin-role', (r) {
        final body = server.bodyOf(r);
        roleChanges.add({'id': id, ...body});
        users.firstWhere((x) => x['id'] == id)['adminRole'] = body['role'];
        return jsonResponse(200, _detail(id));
      });
  }

  void _log(String id, String from, String to, String? reason) =>
      (history[id] ??= []).insert(0, {
        'id': 'h${history.length + 10}',
        'fromStatus': from,
        'toStatus': to,
        'reason': reason,
        'actorId': 'a1',
        'actorEmail': 'root@test.com',
        'createdAt': '2026-12-13T10:00:00Z',
      });
}

(FakeServer, FakeAdminUsersBackend) adminUsers({
  String role = 'SUPER',
  List<String>? sections,
}) {
  final server = serverFor('ADMIN');
  return (
    server,
    FakeAdminUsersBackend(server, role: role, sections: sections),
  );
}
