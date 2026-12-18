import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for WalletApi
void main() {
  final instance = YougcApi().getWalletApi();

  group(WalletApi, () {
    // File des retraits (les demandes ouvertes d'abord) avec le compte bancaire en clair pour faire le virement
    //
    //Future<PageResponseWithdrawalView> adminWithdrawals({ WithdrawalStatus status, int page, int size, List<String> sort }) async
    test('test adminWithdrawals', () async {
      // TODO
    });

    // Retire ma demande tant qu'elle n'est pas traitée : le montant revient sur mon solde
    //
    //Future<WithdrawalView> cancelWithdrawal(String withdrawalId) async
    test('test cancelWithdrawal', () async {
      // TODO
    });

    // Export CSV des retraits (au plus 5 000 lignes, filtre status facultatif) ; le numéro de compte n'y figure qu'en 4 derniers caractères
    //
    //Future<String> exportWithdrawals({ WithdrawalStatus status }) async
    test('test exportWithdrawals', () async {
      // TODO
    });

    // Le virement a été fait : le marque payé avec sa référence bancaire (audité)
    //
    //Future<WithdrawalView> markWithdrawalPaid(String withdrawalId, WithdrawalPaidRequest withdrawalPaidRequest) async
    test('test markWithdrawalPaid', () async {
      // TODO
    });

    // Mon portefeuille : mode de versement, soldes par devise, compte bancaire (4 derniers caractères), retrait ouvert
    //
    //Future<WalletView> myWallet() async
    test('test myWallet', () async {
      // TODO
    });

    // Mes demandes de retrait, de la plus récente à la plus ancienne
    //
    //Future<PageResponseWithdrawalView> myWithdrawals({ int page, int size, List<String> sort }) async
    test('test myWithdrawals', () async {
      // TODO
    });

    // Refuse le retrait : le montant retourne au solde du créateur, qui reçoit le motif (audité)
    //
    //Future<WithdrawalView> rejectWithdrawal(String withdrawalId, WithdrawalRejectRequest withdrawalRejectRequest) async
    test('test rejectWithdrawal', () async {
      // TODO
    });

    // Demande un retrait (une seule demande ouverte à la fois ; le montant est retenu aussitôt) — Idempotency-Key obligatoire
    //
    //Future<WithdrawalView> requestWithdrawal(WithdrawalCreateRequest withdrawalCreateRequest, { String idempotencyKey }) async
    test('test requestWithdrawal', () async {
      // TODO
    });

    // Enregistre mon compte bancaire (RIB ou IBAN, chiffré ; seuls les 4 derniers caractères sont relus)
    //
    //Future<WalletView> saveWalletBankAccount(WalletBankAccountRequest walletBankAccountRequest) async
    test('test saveWalletBankAccount', () async {
      // TODO
    });

    // Choisit STRIPE (transfert automatique, exige un compte prêt) ou WALLET (portefeuille + retrait manuel)
    //
    //Future<WalletView> setPayoutMode(PayoutModeRequest payoutModeRequest) async
    test('test setPayoutMode', () async {
      // TODO
    });

    // Le registre de mon solde (crédits, retraits retenus et rendus), du plus récent au plus ancien
    //
    //Future<PageResponseWalletEntryView> walletEntries({ int page, int size, List<String> sort }) async
    test('test walletEntries', () async {
      // TODO
    });

  });
}
