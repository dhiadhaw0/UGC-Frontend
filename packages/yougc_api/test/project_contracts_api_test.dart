import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ProjectContractsApi
void main() {
  final instance = YougcApi().getProjectContractsApi();

  group(ProjectContractsApi, () {
    // Prépare un brouillon pour un créateur de l'équipe, depuis un modèle actif (409 s'il existe déjà un contrat vivant)
    //
    //Future<ContractView> createProjectContract(String bookingId, ContractCreateRequest contractCreateRequest) async
    test('test createProjectContract', () async {
      // TODO
    });

    // Le créateur refuse son contrat avec un motif
    //
    //Future<ContractView> declineProjectContract(String bookingId, String contractId, ContractDeclineRequest contractDeclineRequest) async
    test('test declineProjectContract', () async {
      // TODO
    });

    // Supprime un brouillon
    //
    //Future deleteProjectContract(String bookingId, String contractId) async
    test('test deleteProjectContract', () async {
      // TODO
    });

    // Un contrat : texte, conditions, signatures et empreinte (404 pour le contrat d'un autre créateur)
    //
    //Future<ContractView> projectContract(String bookingId, String contractId) async
    test('test projectContract', () async {
      // TODO
    });

    // Le contrat en PDF (texte, signatures, empreinte)
    //
    //Future<String> projectContractPdf(String bookingId, String contractId) async
    test('test projectContractPdf', () async {
      // TODO
    });

    // Contrats de la réservation (un créateur ne voit que les siens)
    //
    //Future<List<ContractSummaryView>> projectContracts(String bookingId) async
    test('test projectContracts', () async {
      // TODO
    });

    // La marque signe et propose le contrat : le contenu est gelé avec son empreinte SHA-256
    //
    //Future<ContractView> proposeProjectContract(String bookingId, String contractId, ContractSignRequest contractSignRequest) async
    test('test proposeProjectContract', () async {
      // TODO
    });

    // Le créateur signe son contrat (nom saisi et acceptation explicite) ; 409 CONTRACT_TAMPERED si le contenu a changé
    //
    //Future<ContractView> signProjectContract(String bookingId, String contractId, ContractSignRequest contractSignRequest) async
    test('test signProjectContract', () async {
      // TODO
    });

    // Modifie les conditions d'un brouillon (le texte est rendu à nouveau depuis le modèle)
    //
    //Future<ContractView> updateProjectContract(String bookingId, String contractId, ContractTerms contractTerms) async
    test('test updateProjectContract', () async {
      // TODO
    });

    // Retire une proposition non encore signée : on peut en préparer une nouvelle version
    //
    //Future<ContractView> withdrawProjectContract(String bookingId, String contractId) async
    test('test withdrawProjectContract', () async {
      // TODO
    });

  });
}
