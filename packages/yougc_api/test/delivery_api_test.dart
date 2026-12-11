import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for DeliveryApi
void main() {
  final instance = YougcApi().getDeliveryApi();

  group(DeliveryApi, () {
    // La marque approuve : la part du créateur est libérée ; le booking passe COMPLETED quand tout est approuvé
    //
    //Future<DeliveryView> approve1(String id) async
    test('test approve1', () async {
      // TODO
    });

    // Livraisons du booking (un créateur ne voit que la sienne ; les fichiers RAW restent cachés à la marque avant la libération du paiement)
    //
    //Future<List<DeliveryView>> list3(String bookingId) async
    test('test list3', () async {
      // TODO
    });

    // URL pré-signée (type MIME et taille contrôlés) pour envoyer un livrable directement dans le stockage
    //
    //Future<PresignedUpload> presign3(String bookingId, PresignRequest presignRequest) async
    test('test presign3', () async {
      // TODO
    });

    // Demande une révision (plafond max_revisions_per_deliverable, sinon 422 REVISION_LIMIT_REACHED)
    //
    //Future<DeliveryView> requestRevision1(String id, RevisionRequest revisionRequest) async
    test('test requestRevision1', () async {
      // TODO
    });

    // Enregistre les fichiers envoyés et soumet la livraison (passe en revue chez la marque)
    //
    //Future<DeliveryView> submit2(String bookingId, SubmitDeliveryRequest submitDeliveryRequest) async
    test('test submit2', () async {
      // TODO
    });

  });
}
