import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/async/action_state.dart';
import 'package:yougc/features/enrichment/data/enrichment_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil enrichi d'un créateur (`autoDispose` : relu à chaque ouverture).
// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final creatorEnrichmentProvider = FutureProvider.autoDispose
    .family<CreatorEnrichmentView, String>(
      (ref, creatorId) =>
          ref.watch(enrichmentRepositoryProvider).ofCreator(creatorId),
    );

/// Modifications du profil enrichi par le créateur. Après **chaque** action,
/// réussie ou refusée, on relit le serveur : c'est lui qui tranche.
class EnrichmentActions extends ActionNotifier {
  Future<bool> _act(Future<void> Function(EnrichmentRepository r) call) =>
      run(() async {
        try {
          await call(ref.read(enrichmentRepositoryProvider));
        } finally {
          ref.invalidate(creatorEnrichmentProvider);
        }
      });

  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const ActionState();

  Future<bool> saveBasics(EnrichmentUpdate update) =>
      _act((r) => r.update(update));

  Future<bool> addCertification(CertificationRequest request) =>
      _act((r) => r.addCertification(request));

  Future<bool> deleteCertification(String id) =>
      _act((r) => r.deleteCertification(id));

  Future<bool> addCaseStudy(CaseStudyRequest request) =>
      _act((r) => r.addCaseStudy(request));

  Future<bool> updateCaseStudy(String id, CaseStudyRequest request) =>
      _act((r) => r.updateCaseStudy(id, request));

  Future<bool> deleteCaseStudy(String id) => _act((r) => r.deleteCaseStudy(id));
}

final NotifierProvider<EnrichmentActions, ActionState>
enrichmentActionsProvider =
    NotifierProvider.autoDispose<EnrichmentActions, ActionState>(
      EnrichmentActions.new,
    );
