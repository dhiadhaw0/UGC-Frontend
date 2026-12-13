import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil de l'administrateur (`GET /admin/home`) : les blocs de son rôle
/// (alertes, finance, modération ou support) et les courbes de croissance.
/// Lecture seule : l'app n'additionne rien entre devises et ne recalcule rien.
class AdminHomeRepository {
  new(this._api);

  final AdminHomeApi _api;

  Future<AdminHomeView> home() => guardApi(() async {
    final response = await _api.adminHome();
    return response.data ?? AdminHomeView();
  });
}

final adminHomeRepositoryProvider = Provider<AdminHomeRepository>(
  (ref) => AdminHomeRepository(AdminHomeApi(ref.watch(dioProvider))),
);
