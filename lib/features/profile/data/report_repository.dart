import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Signalement d'un contenu (`POST /reports`) : message de chat ou élément de
/// portfolio. La décision appartient à la modération (back-office).
class ReportRepository {
  new(this._api);

  final ModerationApi _api;

  Future<void> report({
    required ReportTargetType targetType,
    required String targetId,
    required ReportReason reason,
    String? details,
  }) => guardApi(() async {
    await _api.report(
      reportRequest: ReportRequest(
        targetType: targetType,
        targetId: targetId,
        reason: reason,
        details: details,
      ),
    );
  });

  /// `GET /reports/mine` : mes signalements et leur état (les plus récents
  /// d'abord, d'après le serveur).
  Future<List<ReportView>> mine() => guardApi(() async {
    final response = await _api.mine();
    return response.data ?? const [];
  });
}

final reportRepositoryProvider = Provider<ReportRepository>(
  (ref) => ReportRepository(ModerationApi(ref.watch(dioProvider))),
);
