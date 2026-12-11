import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for AnalyticsApi
void main() {
  final instance = YougcApi().getAnalyticsApi();

  group(AnalyticsApi, () {
    // Enregistre (ou remplace) le jeton obtenu avec le SDK du réseau : il est chiffré et jamais renvoyé
    //
    //Future<SocialConnectionView> connect(SocialPlatform platform, ConnectSocialRequest connectSocialRequest) async
    test('test connect', () async {
      // TODO
    });

    // Révoque la connexion : le jeton est supprimé et les statistiques ne sont plus lues automatiquement
    //
    //Future disconnect(SocialPlatform platform) async
    test('test disconnect', () async {
      // TODO
    });

    // Historique des instantanés d'un contenu (le plus ancien d'abord)
    //
    //Future<List<InsightView>> history(String id) async
    test('test history', () async {
      // TODO
    });

    // Indicateurs de campagne (engagement, CPM, valeur média et ROI estimés) et classement des créateurs
    //
    //Future<CampaignInsightsView> insights(String id) async
    test('test insights', () async {
      // TODO
    });

    // Mes connexions aux réseaux (état seulement, jamais de jeton)
    //
    //Future<List<SocialConnectionView>> mine1() async
    test('test mine1', () async {
      // TODO
    });

    // Saisit les performances d'un contenu publié (vues, likes, commentaires, partages, saves) ; le FINAL doit être approuvé
    //
    //Future<InsightView> record(String id, InsightRequest insightRequest) async
    test('test record', () async {
      // TODO
    });

    // Rapport de campagne à télécharger : format=pdf ou format=csv
    //
    //Future<String> report1(String id, String format) async
    test('test report1', () async {
      // TODO
    });

  });
}
