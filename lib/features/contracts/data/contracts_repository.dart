import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Contrats de cession des droits d'utilisation d'un projet
/// (`/bookings/{id}/project/contracts/…`) et leurs modèles. Le serveur décide
/// des droits, des états et de l'empreinte : l'app ne calcule rien.
class ContractsRepository {
  new(this._api, this._templates, this._dio);

  final ProjectContractsApi _api;
  final ContractTemplatesApi _templates;
  final Dio _dio;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<List<ContractSummaryView>> list(String bookingId) =>
      guardApi(() async {
        final r = await _api.projectContracts(bookingId: bookingId);
        return r.data ?? (throw _invalid);
      });

  Future<ContractView> get(String bookingId, String contractId) =>
      guardApi(() async {
        final r = await _api.projectContract(
          bookingId: bookingId,
          contractId: contractId,
        );
        return r.data ?? (throw _invalid);
      });

  Future<List<ContractTemplateView>> activeTemplates() => guardApi(() async {
    final r = await _templates.activeContractTemplates();
    return r.data ?? (throw _invalid);
  });

  // ---- Administration des modèles (`/admin/contract-templates`)

  Future<List<ContractTemplateView>> adminTemplates() => guardApi(() async {
    final r = await _templates.adminContractTemplates();
    return r.data ?? (throw _invalid);
  });

  Future<void> createTemplate(ContractTemplateRequest request) => guardApi(
    () => _templates.createContractTemplate(contractTemplateRequest: request),
  );

  Future<void> updateTemplate(String id, ContractTemplateRequest request) =>
      guardApi(
        () => _templates.updateContractTemplate(
          templateId: id,
          contractTemplateRequest: request,
        ),
      );

  Future<void> deleteTemplate(String id) =>
      guardApi(() => _templates.deleteContractTemplate(templateId: id));

  Future<void> create(String bookingId, ContractCreateRequest request) =>
      guardApi(
        () => _api.createProjectContract(
          bookingId: bookingId,
          contractCreateRequest: request,
        ),
      );

  Future<void> update(
    String bookingId,
    String contractId,
    ContractTerms terms,
  ) => guardApi(
    () => _api.updateProjectContract(
      bookingId: bookingId,
      contractId: contractId,
      contractTerms: terms,
    ),
  );

  Future<void> delete(String bookingId, String contractId) => guardApi(
    () => _api.deleteProjectContract(
      bookingId: bookingId,
      contractId: contractId,
    ),
  );

  Future<void> propose(
    String bookingId,
    String contractId,
    String signedName,
  ) => guardApi(
    () => _api.proposeProjectContract(
      bookingId: bookingId,
      contractId: contractId,
      contractSignRequest: ContractSignRequest(
        signedName: signedName,
        accepted: true,
      ),
    ),
  );

  Future<void> withdraw(String bookingId, String contractId) => guardApi(
    () => _api.withdrawProjectContract(
      bookingId: bookingId,
      contractId: contractId,
    ),
  );

  Future<void> sign(String bookingId, String contractId, String signedName) =>
      guardApi(
        () => _api.signProjectContract(
          bookingId: bookingId,
          contractId: contractId,
          contractSignRequest: ContractSignRequest(
            signedName: signedName,
            accepted: true,
          ),
        ),
      );

  Future<void> decline(String bookingId, String contractId, String reason) =>
      guardApi(
        () => _api.declineProjectContract(
          bookingId: bookingId,
          contractId: contractId,
          contractDeclineRequest: ContractDeclineRequest(reason: reason),
        ),
      );

  /// `GET …/pdf` : octets du PDF.
  ///
  /// Exception assumée au client généré : il décode toute réponse en texte,
  /// ce qui corrompt un PDF (comme pour le rapport de campagne).
  Future<Uint8List> pdf(String bookingId, String contractId) =>
      guardApi(() async {
        final response = await _dio.get<List<int>>(
          '/api/v1/bookings/$bookingId/project/contracts/$contractId/pdf',
          options: Options(responseType: ResponseType.bytes),
        );
        return Uint8List.fromList(response.data ?? (throw _invalid));
      });
}

final contractsRepositoryProvider = Provider<ContractsRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return ContractsRepository(
    ProjectContractsApi(dio),
    ContractTemplatesApi(dio),
    dio,
  );
});
