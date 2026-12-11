import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for JobsApi
void main() {
  final instance = YougcApi().getJobsApi();

  group(JobsApi, () {
    // Retient une candidature : crée la réservation directe, ferme la mission, refuse les autres (en-tête Idempotency-Key obligatoire)
    //
    //Future<ApplicationView> acceptJobApplication(String id, { String idempotencyKey }) async
    test('test acceptJobApplication', () async {
      // TODO
    });

    // Postule à une mission avec un prix, un délai et un message (créateur vérifié)
    //
    //Future<ApplicationView> applyToJob(String id, ApplyRequest applyRequest) async
    test('test applyToJob', () async {
      // TODO
    });

    // Annule la mission : les candidatures en cours sont refusées
    //
    //Future<JobView> cancelJob(String id) async
    test('test cancelJob', () async {
      // TODO
    });

    // Ferme les candidatures (on peut encore retenir un candidat déjà reçu)
    //
    //Future<JobView> closeJob(String id) async
    test('test closeJob', () async {
      // TODO
    });

    // Publie une mission ouverte aux candidatures des créateurs vérifiés
    //
    //Future<JobView> createJob(JobRequest jobRequest) async
    test('test createJob', () async {
      // TODO
    });

    // Détail d'une mission : la marque propriétaire, un créateur (mission ouverte ou déjà candidat) ou l'admin
    //
    //Future<JobView> getJob(String id) async
    test('test getJob', () async {
      // TODO
    });

    // Candidatures reçues par une de mes missions
    //
    //Future<List<ApplicationView>> listJobApplications(String id) async
    test('test listJobApplications', () async {
      // TODO
    });

    // Mes candidatures (créateur), avec le titre et l'état de la mission
    //
    //Future<PageResponseApplicationView> myJobApplications({ ApplicationStatus status, int page, int size, List<String> sort }) async
    test('test myJobApplications', () async {
      // TODO
    });

    // Mes missions (marque), avec le nombre de candidatures
    //
    //Future<PageResponseJobView> myJobs({ JobStatus status, int page, int size, List<String> sort }) async
    test('test myJobs', () async {
      // TODO
    });

    // Refuse une candidature (le créateur est prévenu)
    //
    //Future<ApplicationView> rejectJobApplication(String id) async
    test('test rejectJobApplication', () async {
      // TODO
    });

    // Rouvre les candidatures d'une mission fermée
    //
    //Future<JobView> reopenJob(String id) async
    test('test reopenJob', () async {
      // TODO
    });

    // Missions ouvertes (filtres : rôle, catégorie, texte, budget maximum au moins égal)
    //
    //Future<PageResponseJobView> searchJobs({ CreativeRole role, ProductionCategory category, String q, num minBudget, int page, int size, List<String> sort }) async
    test('test searchJobs', () async {
      // TODO
    });

    // Présélectionne une candidature
    //
    //Future<ApplicationView> shortlistJobApplication(String id) async
    test('test shortlistJobApplication', () async {
      // TODO
    });

    // Modifie une mission ouverte ou fermée
    //
    //Future<JobView> updateJob(String id, JobRequest jobRequest) async
    test('test updateJob', () async {
      // TODO
    });

    // Retire ma candidature
    //
    //Future<ApplicationView> withdrawJobApplication(String id) async
    test('test withdrawJobApplication', () async {
      // TODO
    });

  });
}
