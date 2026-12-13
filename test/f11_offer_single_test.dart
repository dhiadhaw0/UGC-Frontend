import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/core/preferences/app_preferences.dart';

import 'helpers/f7_fixtures.dart';
import 'helpers/fakes.dart';
import 'helpers/ui_helpers.dart';

/// Une offre se lit seule (`GET /ugc/offers/{id}`) : plus besoin de la liste.
void main() {
  final overrides = [
    preferencesStoreProvider.overrideWithValue(MemoryPreferencesStore()),
  ];

  testWidgets('ouvrir une offre directement la lit seule, sans la liste', (
    tester,
  ) async {
    final (backend, server) = creatorUgc();
    var listCalls = 0;
    server.on('GET /api/v1/ugc/offers', (_) {
      listCalls++;
      return problem(500, 'INTERNAL_ERROR');
    });

    await openAt(tester, server, '/creator/offers/cc1', overrides: overrides);

    expect(backend.offerReads, 1);
    // une seule lecture de la liste : celle de l'accueil, ouvert avant l'offre
    // (carte « À traiter ») ; l'écran de l'offre n'en ajoute aucune.
    expect(listCalls, 1);
    expect(text('Lancement été'), findsWidgets);
    expect(text("Accepter l'offre"), findsOneWidget);
  });

  testWidgets('offre introuvable : message clair', (tester) async {
    final (_, server) = creatorUgc();
    server.on(
      'GET /api/v1/ugc/offers/cc9',
      (_) => problem(404, 'RESOURCE_NOT_FOUND'),
    );

    await openAt(tester, server, '/creator/offers/cc9', overrides: overrides);

    expect(text('Cette offre est introuvable.'), findsOneWidget);
  });

  testWidgets('erreur de lecture : « Réessayer » relit l’offre', (
    tester,
  ) async {
    final (backend, server) = creatorUgc();
    var calls = 0;
    server.on('GET /api/v1/ugc/offers/cc1', (_) {
      calls++;
      return calls == 1
          ? problem(500, 'INTERNAL_ERROR')
          : jsonResponse(200, backend.offer);
    });

    await openAt(tester, server, '/creator/offers/cc1', overrides: overrides);
    await tapLabel(tester, 'Réessayer');

    expect(calls, 2);
    expect(text("Accepter l'offre"), findsOneWidget);
  });

  testWidgets('accepter relit l’offre : le statut vient du serveur', (
    tester,
  ) async {
    final (backend, server) = creatorUgc();

    await openAt(tester, server, '/creator/offers/cc1', overrides: overrides);
    await tapLabel(tester, "Accepter l'offre");

    expect(backend.accepts, 1);
    expect(backend.offerReads, greaterThanOrEqualTo(2)); // avant + après
    expect(text("Accepter l'offre"), findsNothing);
  });
}
