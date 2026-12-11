import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_rules.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc_api/yougc_api.dart';

/// Raison d'un échec d'envoi propre au transfert (hors erreurs d'API).
enum UploadFailureReason {
  /// Type de fichier non accepté (détecté avant l'envoi).
  unsupportedType,

  /// Fichier trop gros (détecté avant l'envoi).
  tooLarge,

  /// Fichier vide.
  empty,

  /// Le stockage a refusé le transfert (lien expiré, en-têtes, taille).
  rejected,

  /// Échec inattendu.
  failed,

  /// Annulé par l'utilisateur.
  cancelled,
}

class UploadFailure implements Exception {
  const new(this.reason);

  final UploadFailureReason reason;

  bool get isCancelled => reason == UploadFailureReason.cancelled;

  @override
  String toString() => 'UploadFailure($reason)';
}

/// Envoi de fichiers en trois temps (spec §8) :
///
/// 1. **presign** : le backend renvoie une URL signée ;
/// 2. **envoi direct** au stockage (S3) avec **exactement** les en-têtes
///    renvoyés, sans jeton Bearer, avec progression et annulation ;
/// 3. **confirmation** auprès du backend avec la `storageKey`.
///
/// Réutilisé par le portfolio, les livraisons, les contenus UGC et le chat.
/// Une reprise après échec repart de zéro (nouvelle URL signée) : proposée à
/// l'utilisateur, jamais automatique.
class UploadService {
  new(this._dio);

  final Dio _dio;

  /// Envoie [source] puis appelle [confirm] avec la clé de stockage.
  ///
  /// - [presign] : appel de présignature du contexte (portfolio, livraison…) ;
  /// - [onProgress] : fraction envoyée, de 0 à 1 ;
  /// - lève [UploadFailure] (validation, refus, annulation) ou [ApiFailure]
  ///   (réseau, présignature ou confirmation refusées).
  Future<T> upload<T>({
    required UploadSource source,
    required Future<PresignedUpload> Function(String contentType, int sizeBytes)
    presign,
    required Future<T> Function(String storageKey) confirm,
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  }) async {
    final issue = source.issue;
    if (issue != null) throw UploadFailure(_reasonOf(issue));

    final PresignedUpload target;
    try {
      target = await presign(source.contentType, source.size);
    } on DioException catch (e) {
      throw ApiFailure.fromDio(e);
    }
    final url = target.uploadUrl;
    final key = target.storageKey;
    if (url == null || key == null) {
      throw const UploadFailure(UploadFailureReason.failed);
    }

    await _put(
      url: url,
      method: target.method ?? 'PUT',
      signedHeaders: target.headers ?? const {},
      source: source,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
    onProgress?.call(1);

    try {
      return await confirm(key);
    } on DioException catch (e) {
      throw ApiFailure.fromDio(e);
    }
  }

  Future<void> _put({
    required String url,
    required String method,
    required Map<String, String> signedHeaders,
    required UploadSource source,
    required void Function(double)? onProgress,
    required CancelToken? cancelToken,
  }) async {
    // En-têtes signés tels quels ; le type MIME est ajouté s'il manque.
    final headers = <String, dynamic>{...signedHeaders};
    final hasContentType = headers.keys.any(
      (k) => k.toLowerCase() == Headers.contentTypeHeader,
    );
    if (!hasContentType) {
      headers[Headers.contentTypeHeader] = source.contentType;
    }
    headers[Headers.contentLengthHeader] = source.size;

    try {
      await _dio.request<void>(
        url,
        data: source.open(),
        cancelToken: cancelToken,
        options: Options(method: method, headers: headers),
        onSendProgress: (sent, total) {
          final size = total > 0 ? total : source.size;
          if (size > 0) onProgress?.call((sent / size).clamp(0, 1));
        },
      );
    } on DioException catch (e) {
      throw _transferFailure(e);
    }
  }

  Exception _transferFailure(DioException e) {
    switch (e.type) {
      case DioExceptionType.cancel:
        return const UploadFailure(UploadFailureReason.cancelled);
      case DioExceptionType.connectionError:
        return const ApiFailure.network();
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiFailure(kind: FailureKind.timeout);
      case DioExceptionType.badResponse:
        final status = e.response?.statusCode ?? 0;
        return UploadFailure(
          status >= 500
              ? UploadFailureReason.failed
              : UploadFailureReason.rejected,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return const UploadFailure(UploadFailureReason.failed);
    }
  }

  static UploadFailureReason _reasonOf(UploadIssue issue) => switch (issue) {
    UploadIssue.unsupportedType => UploadFailureReason.unsupportedType,
    UploadIssue.tooLarge => UploadFailureReason.tooLarge,
    UploadIssue.empty => UploadFailureReason.empty,
  };
}

/// Client sans intercepteur : le stockage est un autre hôte et ne doit jamais
/// recevoir le jeton de l'utilisateur.
final uploadDioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 20),
      // Pas de limite d'envoi : une vidéo de 500 Mo sur un réseau lent.
      receiveTimeout: const Duration(seconds: 60),
    ),
  );
  final adapter = ref.watch(httpAdapterProvider);
  if (adapter != null) dio.httpClientAdapter = adapter;
  return dio;
});

final uploadServiceProvider = Provider<UploadService>(
  (ref) => UploadService(ref.watch(uploadDioProvider)),
);
