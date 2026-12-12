import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for InvoicesApi
void main() {
  final instance = YougcApi().getInvoicesApi();

  group(InvoicesApi, () {
    // Tous les documents émis, filtrés par type et par année
    //
    //Future<PageResponseInvoiceView> adminInvoices({ InvoiceKind kind, int year, int page, int size, List<String> sort }) async
    test('test adminInvoices', () async {
      // TODO
    });

    // Un document en PDF (destinataire ou admin ; 404 pour un tiers)
    //
    //Future<String> invoicePdf(String invoiceId) async
    test('test invoicePdf', () async {
      // TODO
    });

    // Mon identité de facturation (nom légal, matricule fiscal, adresse) ; 404 tant qu'elle n'est pas saisie
    //
    //Future<BillingProfileView> myBillingProfile() async
    test('test myBillingProfile', () async {
      // TODO
    });

    // Mes factures de commission et relevés de paiement (du plus récent au plus ancien)
    //
    //Future<PageResponseInvoiceView> myInvoices({ InvoiceKind kind, int page, int size, List<String> sort }) async
    test('test myInvoices', () async {
      // TODO
    });

    // Enregistre mon identité de facturation (copiée sur les prochains documents ; les anciens ne changent pas)
    //
    //Future<BillingProfileView> saveBillingProfile(BillingProfileRequest billingProfileRequest) async
    test('test saveBillingProfile', () async {
      // TODO
    });

  });
}
