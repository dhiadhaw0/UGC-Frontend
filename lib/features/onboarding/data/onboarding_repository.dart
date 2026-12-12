import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil guidé : `GET /onboarding`. La liste des étapes et ce qui est fait
/// sont ceux du serveur (rien n'est stocké ni deviné dans l'app).
class OnboardingRepository {
  new(this._api);

  final OnboardingApi _api;

  Future<OnboardingChecklist> checklist() => guardApi(() async {
    final r = await _api.onboardingChecklist();
    return r.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });
}

final onboardingRepositoryProvider = Provider<OnboardingRepository>(
  (ref) => OnboardingRepository(OnboardingApi(ref.watch(dioProvider))),
);
