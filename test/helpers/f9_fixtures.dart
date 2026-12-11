import 'dart:convert';

import 'package:dio/dio.dart';

import 'fakes.dart';
import 'pump_yougc.dart';

/// Compte de l'utilisateur connecté : informations, export, effacement.
class FakeAccountBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/me', (_) => jsonResponse(200, me))
      ..on('PUT /api/v1/me', (r) {
        final body = server.bodyOf(r);
        updates.add(body);
        final failure = updateFailure;
        if (failure != null) return failure;
        me
          ..['firstName'] = body['firstName']
          ..['lastName'] = body['lastName']
          ..['phone'] = body['phone'];
        return jsonResponse(200, me);
      })
      ..on('GET /api/v1/me/export', (_) {
        exports++;
        return ResponseBody.fromString(
          exportJson,
          200,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        );
      })
      ..on('POST /api/v1/me/erasure', (r) {
        erasures.add(server.bodyOf(r));
        return erasureResult ?? jsonResponse(204, null);
      });
  }

  final FakeServer server;

  Map<String, Object?> me = {
    'id': 'u1',
    'email': 'user@example.com',
    'userType': 'BRAND',
    'firstName': 'Camille',
    'lastName': 'Durand',
    'phone': '+33 6 12 34 56 78',
    'emailVerified': true,
  };

  String exportJson = jsonEncode({
    'profile': {'email': 'user@example.com'},
    'messages': <Object?>[],
  });

  final List<Map<String, dynamic>> updates = [];
  final List<Map<String, dynamic>> erasures = [];
  int exports = 0;
  ResponseBody? updateFailure;
  ResponseBody? erasureResult;
}
