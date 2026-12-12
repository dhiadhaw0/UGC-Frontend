import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil enrichi d'un créateur : compétences, langues, certifications, études
/// de cas, et chiffres de fiabilité + badges **calculés par le serveur**
/// (`/creators/{id}/enrichment`, `/creators/me/…`). L'app n'en calcule rien.
class EnrichmentRepository {
  new(this._api);

  final CreatorEnrichmentApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<CreatorEnrichmentView> ofCreator(String creatorId) =>
      guardApi(() async {
        final r = await _api.creatorEnrichment(creatorId: creatorId);
        return r.data ?? (throw _invalid);
      });

  Future<void> update(EnrichmentUpdate update) =>
      guardApi(() => _api.updateEnrichment(enrichmentUpdate: update));

  Future<void> addCertification(CertificationRequest request) =>
      guardApi(() => _api.addCertification(certificationRequest: request));

  Future<void> deleteCertification(String id) =>
      guardApi(() => _api.deleteCertification(certificationId: id));

  Future<void> addCaseStudy(CaseStudyRequest request) =>
      guardApi(() => _api.addCaseStudy(caseStudyRequest: request));

  Future<void> updateCaseStudy(String id, CaseStudyRequest request) => guardApi(
    () => _api.updateCaseStudy(caseStudyId: id, caseStudyRequest: request),
  );

  Future<void> deleteCaseStudy(String id) =>
      guardApi(() => _api.deleteCaseStudy(caseStudyId: id));
}

final enrichmentRepositoryProvider = Provider<EnrichmentRepository>(
  (ref) => EnrichmentRepository(CreatorEnrichmentApi(ref.watch(dioProvider))),
);
