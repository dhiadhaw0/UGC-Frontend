import 'dart:convert';

import 'package:dio/dio.dart';

/// Erreur de validation d'un champ (`errors: [{field, message}]` du backend).
class FieldViolation {
  const new({required this.field, required this.message, this.code});

  /// Nom du champ côté serveur (`email`, `password`, `rate`…).
  final String field;

  /// Message du serveur, en anglais : **ne jamais l'afficher tel quel**.
  final String message;

  /// Code de la règle métier (422 `RuleViolation`), s'il existe.
  final String? code;
}

/// Nature d'un échec, indépendamment du code métier.
enum FailureKind {
  /// Pas de réponse : réseau coupé, DNS, connexion refusée.
  network,

  /// Délai dépassé.
  timeout,

  /// Réponse du backend (RFC 7807 ou non).
  server,

  /// Tout le reste (bug, réponse illisible).
  unknown,
}

/// Échec d'un appel à l'API, converti depuis une erreur Dio ou une réponse
/// `application/problem+json`.
///
/// Les pages n'affichent jamais [detail] : elles passent par [code] (messages
/// localisés, voir `failure_messages.dart`).
class ApiFailure implements Exception {
  const new({
    required this.kind,
    this.status,
    this.code,
    this.title,
    this.detail,
    this.fieldErrors = const [],
    this.retryAfter,
  });

  /// Échec sans réponse du serveur.
  const new network() : this(kind: FailureKind.network);

  /// Convertit une erreur Dio. Idempotent : une erreur déjà convertie est
  /// renvoyée telle quelle.
  factory fromDio(DioException e) {
    final existing = e.error;
    if (existing is ApiFailure) return existing;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiFailure(kind: FailureKind.timeout);
      case DioExceptionType.connectionError:
        return const ApiFailure.network();
      case DioExceptionType.cancel:
        return const ApiFailure(kind: FailureKind.unknown, code: 'CANCELLED');
      case DioExceptionType.badCertificate:
        return const ApiFailure(kind: FailureKind.network, code: 'BAD_CERT');
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        break;
    }

    final response = e.response;
    if (response == null) {
      // `unknown` sans réponse = erreur locale (sérialisation, bug), pas un
      // réseau coupé : ne pas la présenter comme telle à l'utilisateur.
      return e.type == DioExceptionType.unknown
          ? const ApiFailure(kind: FailureKind.unknown, code: 'LOCAL_ERROR')
          : const ApiFailure.network();
    }
    final status = response.statusCode ?? 0;
    if (status >= 200 && status < 300) {
      // Réponse reçue mais illisible (désérialisation du client généré).
      return ApiFailure(
        kind: FailureKind.unknown,
        status: status,
        code: 'INVALID_RESPONSE',
      );
    }
    return ApiFailure.fromResponse(response);
  }

  /// Lit une réponse d'erreur du backend (RFC 7807 + `code` stable).
  factory fromResponse(Response<dynamic> response) {
    final body = _asMap(response.data);
    final errors = body?['errors'];
    return ApiFailure(
      kind: FailureKind.server,
      status: response.statusCode,
      code: body?['code'] as String?,
      title: body?['title'] as String?,
      detail: body?['detail'] as String?,
      fieldErrors: errors is List
          ? [
              for (final item in errors)
                if (item is Map && item['field'] is String)
                  FieldViolation(
                    field: item['field'] as String,
                    message: (item['message'] as String?) ?? '',
                    code: item['code'] as String?,
                  ),
            ]
          : const [],
      retryAfter: _retryAfter(response.headers.value('retry-after')),
    );
  }

  final FailureKind kind;

  /// Statut HTTP (absent pour les échecs réseau).
  final int? status;

  /// Code stable du backend (`INVALID_CREDENTIALS`, `VALIDATION_FAILED`…).
  final String? code;
  final String? title;

  /// Détail du serveur, en anglais : réservé au diagnostic, jamais affiché.
  final String? detail;
  final List<FieldViolation> fieldErrors;

  /// Délai avant un nouvel essai (`429`). Sur le web le navigateur ne peut pas
  /// lire cet en-tête (CORS) : la valeur est alors `null`.
  final Duration? retryAfter;

  bool get isNetwork =>
      kind == FailureKind.network || kind == FailureKind.timeout;
  bool get isUnauthorized => status == 401;
  bool get isRateLimited => status == 429 || code == 'RATE_LIMITED';

  /// Premier message d'erreur d'un champ, s'il y en a un.
  FieldViolation? violationFor(String field) {
    for (final v in fieldErrors) {
      if (v.field == field) return v;
    }
    return null;
  }

  @override
  String toString() => 'ApiFailure(kind: $kind, status: $status, code: $code)'; // jamais de detail ni de données personnelles

  static Map<String, dynamic>? _asMap(Object? data) {
    if (data is Map<String, dynamic>) return data;
    if (data is String && data.isNotEmpty) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) return decoded;
      } on FormatException {
        return null;
      }
    }
    return null;
  }

  static Duration? _retryAfter(String? header) {
    final seconds = int.tryParse(header ?? '');
    return seconds == null ? null : Duration(seconds: seconds);
  }
}

/// Exécute [action] en convertissant toute erreur Dio en [ApiFailure].
///
/// À utiliser dans les repositories : les couches du dessus ne voient jamais
/// de `DioException`.
Future<T> guardApi<T>(Future<T> Function() action) async {
  try {
    return await action();
  } on DioException catch (e) {
    throw ApiFailure.fromDio(e);
  }
}
