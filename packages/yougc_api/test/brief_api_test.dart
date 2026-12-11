import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for BriefApi
void main() {
  final instance = YougcApi().getBriefApi();

  group(BriefApi, () {
    // Crée un brief en brouillon (les réponses peuvent être partielles)
    //
    //Future<BriefView> create1(BriefRequest briefRequest) async
    test('test create1', () async {
      // TODO
    });

    // Un brief de la marque connectée
    //
    //Future<BriefView> get1(String id) async
    test('test get1', () async {
      // TODO
    });

    // Briefs de la marque connectée, filtrables par statut — paginés
    //
    //Future<PageResponseBriefView> list1({ BriefStatus status, int page, int size, List<String> sort }) async
    test('test list1', () async {
      // TODO
    });

    // Soumet le brief (DRAFT → SUBMITTED) après validation de la complétude et du budget
    //
    //Future<BriefView> submit1(String id) async
    test('test submit1', () async {
      // TODO
    });

    // Sauvegarde une étape du brouillon : les champs fournis remplacent les anciens, les absents sont conservés
    //
    //Future<BriefView> update3(String id, BriefRequest briefRequest) async
    test('test update3', () async {
      // TODO
    });

  });
}
