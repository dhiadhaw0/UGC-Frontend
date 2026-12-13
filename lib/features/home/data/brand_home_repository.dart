import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Synthèse de l'accueil de la marque (`GET /brands/me/home`). Lecture seule :
/// l'app n'additionne, ne compare et ne classe rien, elle affiche ce que le
/// serveur fournit.
class BrandHomeRepository {
  new(this._api);

  final BrandHomeApi _api;

  Future<BrandHomeView> home() => guardApi(() async {
    final response = await _api.brandHome();
    return response.data ?? BrandHomeView();
  });
}

final brandHomeRepositoryProvider = Provider<BrandHomeRepository>(
  (ref) => BrandHomeRepository(BrandHomeApi(ref.watch(dioProvider))),
);
