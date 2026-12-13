import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Compléments de l'accueil du créateur (`GET /creators/me/home`) : vues du
/// profil (seulement au-delà d'un seuil de confidentialité) et délai habituel
/// de validation. Le reste de l'accueil réutilise les lectures existantes.
class CreatorHomeRepository {
  new(this._api);

  final CreatorHomeApi _api;

  Future<CreatorHomeView> home() => guardApi(() async {
    final response = await _api.creatorHome();
    return response.data ?? CreatorHomeView();
  });
}

final creatorHomeRepositoryProvider = Provider<CreatorHomeRepository>(
  (ref) => CreatorHomeRepository(CreatorHomeApi(ref.watch(dioProvider))),
);
