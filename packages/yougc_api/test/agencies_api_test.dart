import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for AgenciesApi
void main() {
  final instance = YougcApi().getAgenciesApi();

  group(AgenciesApi, () {
    // Accepte une invitation : je rejoins l'agence avec une part de 0 % jusqu'à ce que le propriétaire la fixe
    //
    //Future<AgencyView> acceptAgencyInvitation(String id) async
    test('test acceptAgencyInvitation', () async {
      // TODO
    });

    // Mes invitations à rejoindre une agence
    //
    //Future<List<AgencyInvitationView>> agencyInvitations() async
    test('test agencyInvitations', () async {
      // TODO
    });

    // Crée mon agence (je suis propriétaire, avec 100 % des revenus)
    //
    //Future<AgencyView> createAgency(AgencyCreateRequest agencyCreateRequest) async
    test('test createAgency', () async {
      // TODO
    });

    // Profil public de l'agence dont ce créateur est propriétaire (sans pourcentages) ; 404 sinon
    //
    //Future<AgencyPublicView> creatorAgency(String creatorId) async
    test('test creatorAgency', () async {
      // TODO
    });

    // Refuse une invitation
    //
    //Future declineAgencyInvitation(String id) async
    test('test declineAgencyInvitation', () async {
      // TODO
    });

    // Invite un créateur dans mon agence (propriétaire)
    //
    //Future<AgencyView> inviteAgencyMember(AgencyInviteRequest agencyInviteRequest) async
    test('test inviteAgencyMember', () async {
      // TODO
    });

    // Quitte mon agence (impossible pour le propriétaire)
    //
    //Future leaveAgency() async
    test('test leaveAgency', () async {
      // TODO
    });

    // Mon agence (propriétaire ou membre actif), parts comprises ; 404 si je n'en ai pas
    //
    //Future<AgencyView> myAgency() async
    test('test myAgency', () async {
      // TODO
    });

    // Ce que j'ai reçu en tant que membre d'une agence, part libérée par part libérée
    //
    //Future<PageResponseAgencyPayoutView> myAgencyPayouts({ int page, int size, List<String> sort }) async
    test('test myAgencyPayouts', () async {
      // TODO
    });

    // Retire un membre (ou annule son invitation) ; sa part revient au propriétaire
    //
    //Future<AgencyView> removeAgencyMember(String creatorId) async
    test('test removeAgencyMember', () async {
      // TODO
    });

    // Fixe la part de chaque membre actif (somme 100 %) ; n'agit que sur les réservations futures
    //
    //Future<AgencyView> setAgencyShares(AgencySharesRequest agencySharesRequest) async
    test('test setAgencyShares', () async {
      // TODO
    });

    // Modifie le profil de mon agence et son responsable de compte (propriétaire)
    //
    //Future<AgencyView> updateMyAgency(AgencyUpdateRequest agencyUpdateRequest) async
    test('test updateMyAgency', () async {
      // TODO
    });

  });
}
