import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for CreatorEnrichmentApi
void main() {
  final instance = YougcApi().getCreatorEnrichmentApi();

  group(CreatorEnrichmentApi, () {
    // Ajoute une étude de cas (10 au plus ; 422 CASE_STUDY_LIMIT_REACHED ensuite)
    //
    //Future<CaseStudyView> addCaseStudy(CaseStudyRequest caseStudyRequest) async
    test('test addCaseStudy', () async {
      // TODO
    });

    // Ajoute une certification (10 au plus ; 422 CERTIFICATION_LIMIT_REACHED ensuite)
    //
    //Future<CertificationView> addCertification(CertificationRequest certificationRequest) async
    test('test addCertification', () async {
      // TODO
    });

    // Profil enrichi d'un créateur (compétences, langues, certifications, études de cas) avec taux de réussite, temps de réponse et badges calculés par le serveur ; profil visible seulement
    //
    //Future<CreatorEnrichmentView> creatorEnrichment(String creatorId) async
    test('test creatorEnrichment', () async {
      // TODO
    });

    // Retire une de mes études de cas (404 si elle n'est pas à moi)
    //
    //Future deleteCaseStudy(String caseStudyId) async
    test('test deleteCaseStudy', () async {
      // TODO
    });

    // Retire une de mes certifications (404 si elle n'est pas à moi)
    //
    //Future deleteCertification(String certificationId) async
    test('test deleteCertification', () async {
      // TODO
    });

    // Modifie une de mes études de cas (404 si elle n'est pas à moi)
    //
    //Future<CaseStudyView> updateCaseStudy(String caseStudyId, CaseStudyRequest caseStudyRequest) async
    test('test updateCaseStudy', () async {
      // TODO
    });

    // Remplace compétences, langues, secteurs, vidéo de présentation et délai habituel
    //
    //Future<CreatorEnrichmentView> updateEnrichment(EnrichmentUpdate enrichmentUpdate) async
    test('test updateEnrichment', () async {
      // TODO
    });

  });
}
