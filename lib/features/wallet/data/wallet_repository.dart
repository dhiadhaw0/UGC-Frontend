import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Seul accès au portefeuille du créateur et à la file de retraits de l'admin
/// (`/creators/me/wallet/*`, `/admin/withdrawals*`). Soldes, retenues et statuts
/// viennent du serveur : l'app n'additionne ni ne déduit rien.
class WalletRepository {
  new(this._api, this._dio);

  final WalletApi _api;
  final Dio _dio;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<WalletView> wallet() => guardApi(() async {
    final response = await _api.myWallet();
    return response.data ?? (throw _invalid);
  });

  Future<PageChunk<WalletEntryView>> entries({int page = 0}) =>
      guardApi(() async {
        final body = (await _api.walletEntries(page: page)).data;
        return PageChunk(
          items: body?.content ?? const [],
          page: body?.page ?? page,
          totalPages: body?.totalPages ?? 0,
          totalElements: body?.totalElements ?? 0,
        );
      });

  Future<PageChunk<WithdrawalView>> withdrawals({int page = 0}) =>
      guardApi(() async {
        final body = (await _api.myWithdrawals(page: page)).data;
        return _withdrawalChunk(body, page);
      });

  Future<WalletView> setPayoutMode(PayoutMode mode) => guardApi(() async {
    final response = await _api.setPayoutMode(
      payoutModeRequest: PayoutModeRequest(mode: mode),
    );
    return response.data ?? (throw _invalid);
  });

  Future<WalletView> saveBankAccount(WalletBankAccountRequest body) =>
      guardApi(() async {
        final response = await _api.saveWalletBankAccount(
          walletBankAccountRequest: body,
        );
        return response.data ?? (throw _invalid);
      });

  /// `POST /creators/me/wallet/withdrawals` : [idempotencyKey] obligatoire.
  Future<WithdrawalView> requestWithdrawal(
    WithdrawalCreateRequest body, {
    required String idempotencyKey,
  }) => guardApi(() async {
    final response = await _api.requestWithdrawal(
      withdrawalCreateRequest: body,
      idempotencyKey: idempotencyKey,
    );
    return response.data ?? (throw _invalid);
  });

  Future<WithdrawalView> cancelWithdrawal(String id) => guardApi(() async {
    final response = await _api.cancelWithdrawal(withdrawalId: id);
    return response.data ?? (throw _invalid);
  });

  // ------------------------------------------------------------------ admin

  Future<PageChunk<WithdrawalView>> adminWithdrawals({
    WithdrawalStatus? status,
    int page = 0,
  }) => guardApi(() async {
    final body = (await _api.adminWithdrawals(status: status, page: page)).data;
    return _withdrawalChunk(body, page);
  });

  Future<WithdrawalView> markPaid(
    String id, {
    required String reference,
    String? note,
  }) => guardApi(() async {
    final response = await _api.markWithdrawalPaid(
      withdrawalId: id,
      withdrawalPaidRequest: WithdrawalPaidRequest(
        reference: reference,
        note: note,
      ),
    );
    return response.data ?? (throw _invalid);
  });

  Future<WithdrawalView> reject(String id, {required String reason}) =>
      guardApi(() async {
        final response = await _api.rejectWithdrawal(
          withdrawalId: id,
          withdrawalRejectRequest: WithdrawalRejectRequest(reason: reason),
        );
        return response.data ?? (throw _invalid);
      });

  /// `GET /admin/withdrawals/export` : octets du CSV (retraits, tous les
  /// statuts ou un seul). Exception assumée au client généré, comme les PDF :
  /// il décode toute réponse en texte. Le numéro de compte n'y est que tronqué
  /// (4 derniers caractères) ; la décision vient du serveur.
  Future<Uint8List> exportWithdrawalsCsv({WithdrawalStatus? status}) =>
      guardApi(() async {
        final response = await _dio.get<List<int>>(
          '/api/v1/admin/withdrawals/export',
          queryParameters: {if (status != null) 'status': status.value},
          options: Options(responseType: ResponseType.bytes),
        );
        return Uint8List.fromList(response.data ?? (throw _invalid));
      });

  PageChunk<WithdrawalView> _withdrawalChunk(
    PageResponseWithdrawalView? body,
    int page,
  ) => PageChunk(
    items: body?.content ?? const [],
    page: body?.page ?? page,
    totalPages: body?.totalPages ?? 0,
    totalElements: body?.totalElements ?? 0,
  );
}

final walletRepositoryProvider = Provider<WalletRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return WalletRepository(WalletApi(dio), dio);
});
