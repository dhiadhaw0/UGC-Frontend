import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Seul accès aux factures, relevés et à l'identité de facturation
/// (`/invoices`, `/admin/invoices`, `/me/billing-profile`). Les montants, la
/// TVA et la numérotation viennent du serveur : l'app n'en calcule aucun.
class InvoicesRepository {
  new(this._api, this._dio);

  final InvoicesApi _api;
  final Dio _dio;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  PageChunk<InvoiceView> _chunk(PageResponseInvoiceView? body, int page) =>
      PageChunk(
        items: body?.content ?? const [],
        page: body?.page ?? page,
        totalPages: body?.totalPages ?? 0,
        totalElements: body?.totalElements ?? 0,
      );

  /// Mes documents (créateur), du plus récent au plus ancien (tri serveur).
  Future<PageChunk<InvoiceView>> mine({InvoiceKind? kind, int page = 0}) =>
      guardApi(() async {
        final response = await _api.myInvoices(kind: kind, page: page);
        return _chunk(response.data, page);
      });

  /// Tous les documents (admin).
  Future<PageChunk<InvoiceView>> all({
    InvoiceKind? kind,
    int? year,
    int page = 0,
  }) => guardApi(() async {
    final response = await _api.adminInvoices(
      kind: kind,
      year: year,
      page: page,
    );
    return _chunk(response.data, page);
  });

  /// `GET /invoices/{id}/pdf` : octets du PDF.
  ///
  /// Exception assumée au client généré : il décode toute réponse en texte,
  /// ce qui corrompt un PDF (comme pour les contrats et le rapport de campagne).
  Future<Uint8List> pdf(String invoiceId) => guardApi(() async {
    final response = await _dio.get<List<int>>(
      '/api/v1/invoices/$invoiceId/pdf',
      options: Options(responseType: ResponseType.bytes),
    );
    return Uint8List.fromList(response.data ?? (throw _invalid));
  });

  /// Identité de facturation ; `null` tant qu'elle n'est pas renseignée (404).
  Future<BillingProfileView?> billingProfile() async {
    try {
      return await guardApi(() async {
        final response = await _api.myBillingProfile();
        return response.data;
      });
    } on ApiFailure catch (failure) {
      if (failure.status == 404) return null;
      rethrow;
    }
  }

  Future<BillingProfileView> saveBillingProfile(BillingProfileRequest body) =>
      guardApi(() async {
        final response = await _api.saveBillingProfile(
          billingProfileRequest: body,
        );
        return response.data ?? (throw _invalid);
      });
}

final invoicesRepositoryProvider = Provider<InvoicesRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return InvoicesRepository(InvoicesApi(dio), dio);
});
