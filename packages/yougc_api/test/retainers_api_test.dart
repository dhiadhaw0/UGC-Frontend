import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for RetainersApi
void main() {
  final instance = YougcApi().getRetainersApi();

  group(RetainersApi, () {
    // Le créateur accepte : l'engagement devient actif et la réservation du premier mois est créée si elle est due
    //
    //Future<RetainerView> acceptRetainer(String retainerId) async
    test('test acceptRetainer', () async {
      // TODO
    });

    // Le créateur refuse la proposition
    //
    //Future<RetainerView> declineRetainer(String retainerId) async
    test('test declineRetainer', () async {
      // TODO
    });

    // Met fin à l'engagement (marque ou créateur) : plus aucune réservation ne sera créée, l'existant reste
    //
    //Future<RetainerView> endRetainer(String retainerId, { RetainerEndRequest retainerEndRequest }) async
    test('test endRetainer', () async {
      // TODO
    });

    // Mes engagements mensuels (ceux de ma marque, ou ceux qui me concernent), du plus récent au plus ancien
    //
    //Future<PageResponseRetainerView> myRetainers({ RetainerStatus status, int page, int size, List<String> sort }) async
    test('test myRetainers', () async {
      // TODO
    });

    // Propose un engagement mensuel à un créateur vérifié
    //
    //Future<RetainerView> proposeRetainer(RetainerProposeRequest retainerProposeRequest) async
    test('test proposeRetainer', () async {
      // TODO
    });

    // Un engagement et ses mensualités (404 pour un tiers)
    //
    //Future<RetainerView> retainer(String retainerId) async
    test('test retainer', () async {
      // TODO
    });

  });
}
