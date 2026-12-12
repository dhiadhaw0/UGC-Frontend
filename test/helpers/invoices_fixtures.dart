import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'f2_fixtures.dart';
import 'f8_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Factures, relevés et identité de facturation. Montants et numéros sont
/// ceux d'un « serveur » : l'app ne calcule rien.
class FakeInvoicesBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/invoices', (r) => _page(r, mine: true))
      ..on('GET /api/v1/admin/invoices', (r) => _page(r, mine: false))
      ..on('GET /api/v1/me/billing-profile', (_) {
        final current = profile;
        return current == null
            ? problem(404, 'RESOURCE_NOT_FOUND')
            : jsonResponse(200, current);
      })
      ..on('PUT /api/v1/me/billing-profile', (r) {
        final body = server.bodyOf(r);
        saves.add(body);
        final failure = saveFailure;
        if (failure != null) return failure;
        profile = Map<String, Object?>.of(body);
        return jsonResponse(200, profile);
      });
    for (final id in ['i1', 'i2', 'i3', 'i4']) {
      server.on('GET /api/v1/invoices/$id/pdf', (_) {
        pdfDownloads++;
        return ResponseBody.fromBytes(
          Uint8List.fromList('%PDF-1.4 $id'.codeUnits),
          200,
          headers: {
            Headers.contentTypeHeader: ['application/pdf'],
          },
        );
      });
    }
  }

  final FakeServer server;

  /// Facture de commission (HT 63,03 + TVA 11,97 = TTC 75,00) et relevé d'une
  /// même part, plus un relevé plus ancien.
  final List<Map<String, Object?>> invoices = [
    invoice('i1', 'COMMISSION_INVOICE', 'FA-2026-000001'),
    invoice('i2', 'PAYOUT_STATEMENT', 'RV-2026-000001'),
    invoice('i3', 'PAYOUT_STATEMENT', 'RV-2026-000002'),
    // Retenue à la source de 10 % : 500 − 75 = 425 ; retenue 42,50 ; net 382,50.
    invoice('i4', 'WITHHOLDING_CERTIFICATE', 'CR-2026-000001', withheld: true),
  ];

  Map<String, Object?>? profile;
  final List<Map<String, dynamic>> saves = [];
  ResponseBody? saveFailure;
  int pdfDownloads = 0;
  final List<Uri> listCalls = [];

  ResponseBody _page(RequestOptions r, {required bool mine}) {
    listCalls.add(r.uri);
    final kind = r.uri.queryParameters['kind'];
    final rows = [
      for (final i in invoices)
        if (kind == null || i['kind'] == kind) i,
    ];
    return jsonResponse(200, {
      'content': rows,
      'page': 0,
      'size': 20,
      'totalElements': rows.length,
      'totalPages': 1,
    });
  }

  static Map<String, Object?> invoice(
    String id,
    String kind,
    String number, {
    bool withheld = false,
  }) {
    final isInvoice = kind == 'COMMISSION_INVOICE';
    return {
      'id': id,
      'number': number,
      'kind': kind,
      'issuedAt': '2026-12-01T10:00:00Z',
      'currency': 'EUR',
      'gross': 500,
      'commissionTtc': 75,
      'commissionHt': 63.03,
      'vatPercent': 19,
      'vatAmount': 11.97,
      'netPaid': withheld ? 382.5 : 425,
      'withholdingPercent': withheld ? 10 : 0,
      'withholdingAmount': withheld ? 42.5 : 0,
      'description': isInvoice ? 'Commission de la mission' : 'Mission photo',
      'issuerName': 'YouGC SARL',
      'issuerTaxId': '1234567A',
      'recipientName': 'Sana Ben Ali',
      'recipientTaxId': null,
      'recipientAddress': 'Tunis',
      'bookingId': 'bk1',
      'ugcCampaignId': null,
    };
  }
}

(FakeInvoicesBackend, FakeServer) creatorInvoices() {
  final server = creatorServer();
  return (FakeInvoicesBackend(server), server);
}

(FakeInvoicesBackend, FakeServer) adminInvoices() {
  final (_, server) = adminBackend();
  return (FakeInvoicesBackend(server), server);
}
