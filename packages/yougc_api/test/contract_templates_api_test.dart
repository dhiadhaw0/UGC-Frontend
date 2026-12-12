import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ContractTemplatesApi
void main() {
  final instance = YougcApi().getContractTemplatesApi();

  group(ContractTemplatesApi, () {
    // Modèles de contrat actifs (texte avec variables), par code et langue
    //
    //Future<List<ContractTemplateView>> activeContractTemplates() async
    test('test activeContractTemplates', () async {
      // TODO
    });

    // Tous les modèles de contrat, actifs ou non
    //
    //Future<List<ContractTemplateView>> adminContractTemplates() async
    test('test adminContractTemplates', () async {
      // TODO
    });

    // Crée un modèle (422 TEMPLATE_UNKNOWN_VARIABLE si une variable {{...}} est inconnue)
    //
    //Future<ContractTemplateView> createContractTemplate(ContractTemplateRequest contractTemplateRequest) async
    test('test createContractTemplate', () async {
      // TODO
    });

    // Supprime un modèle (les contrats existants ne sont pas touchés)
    //
    //Future deleteContractTemplate(String templateId) async
    test('test deleteContractTemplate', () async {
      // TODO
    });

    // Modifie un modèle : les contrats déjà proposés ou signés gardent leur texte gelé
    //
    //Future<ContractTemplateView> updateContractTemplate(String templateId, ContractTemplateRequest contractTemplateRequest) async
    test('test updateContractTemplate', () async {
      // TODO
    });

  });
}
