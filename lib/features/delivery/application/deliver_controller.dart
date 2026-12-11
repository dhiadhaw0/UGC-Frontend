import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/features/booking/application/booking_list_controller.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/delivery/data/delivery_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Nombre maximal de fichiers par soumission (contrat : `maxItems: 20`).
const int maxDeliveryFiles = 20;

enum DeliverFileStatus { queued, uploading, uploaded, failed }

/// Un fichier de la livraison en préparation.
class DeliverFile {
  const new({
    required this.id,
    required this.source,
    this.type = DeliverableType.FINAL,
    this.status = DeliverFileStatus.queued,
    this.progress = 0,
    this.storageKey,
    this.error,
  });

  final int id;
  final UploadSource source;

  /// DRAFT (aperçu), FINAL (rendu) ou RAW (brut, caché à la marque avant la
  /// libération de la part).
  final DeliverableType type;
  final DeliverFileStatus status;
  final double progress;

  /// Clé de stockage une fois le fichier envoyé (à enregistrer à la soumission).
  final String? storageKey;

  /// [UploadFailure] ou [ApiFailure] si [status] est `failed`.
  final Object? error;

  DeliverFile copyWith({
    DeliverableType? type,
    DeliverFileStatus? status,
    double? progress,
    String? storageKey,
    Object? error,
    bool clearError = false,
  }) => DeliverFile(
    id: id,
    source: source,
    type: type ?? this.type,
    status: status ?? this.status,
    progress: progress ?? this.progress,
    storageKey: storageKey ?? this.storageKey,
    error: clearError ? null : (error ?? this.error),
  );
}

class DeliverState {
  const new({
    this.files = const [],
    this.submitting = false,
    this.failure,
    this.submitted = false,
  });

  final List<DeliverFile> files;
  final bool submitting;
  final ApiFailure? failure;

  /// Le serveur a enregistré la soumission.
  final bool submitted;

  bool get hasUploading => files.any(
    (f) =>
        f.status == DeliverFileStatus.queued ||
        f.status == DeliverFileStatus.uploading,
  );

  bool get hasFailed => files.any((f) => f.status == DeliverFileStatus.failed);

  /// Au moins un DRAFT ou FINAL (des RAW seuls ne se relisent pas : 422
  /// `NOTHING_TO_REVIEW`).
  bool get hasReviewable => files.any((f) => f.type != DeliverableType.RAW);

  bool get canSubmit =>
      !submitting &&
      files.isNotEmpty &&
      !hasUploading &&
      !hasFailed &&
      hasReviewable;

  DeliverState copyWith({
    List<DeliverFile>? files,
    bool? submitting,
    ApiFailure? failure,
    bool clearFailure = false,
    bool? submitted,
  }) => DeliverState(
    files: files ?? this.files,
    submitting: submitting ?? this.submitting,
    failure: clearFailure ? null : (failure ?? this.failure),
    submitted: submitted ?? this.submitted,
  );
}

/// Préparation et soumission de la livraison d'un créateur.
///
/// Les fichiers partent **un à la fois** vers le stockage (URL pré-signée,
/// progression, annulation, reprise manuelle) ; rien n'est enregistré côté
/// serveur avant « Soumettre », qui envoie toutes les clés d'un coup. Quitter
/// l'écran annule les envois en cours (contrôleur `autoDispose`).
class DeliverController extends Notifier<DeliverState> {
  new(this.bookingId);

  final String bookingId;
  final Map<int, CancelToken> _tokens = {};
  int _nextId = 0;
  bool _running = false;

  @override
  DeliverState build() {
    ref.onDispose(() {
      for (final token in _tokens.values) {
        token.cancel();
      }
      _tokens.clear();
    });
    return const DeliverState();
  }

  /// Ajoute des fichiers (au plus [maxDeliveryFiles] au total) ; chacun est
  /// validé (type, taille) avant tout appel réseau.
  void add(List<UploadSource> sources) {
    if (sources.isEmpty || state.submitting) return;
    final room = maxDeliveryFiles - state.files.length;
    if (room <= 0) return;
    state = state.copyWith(
      clearFailure: true,
      files: [
        ...state.files,
        for (final source in sources.take(room))
          DeliverFile(id: _nextId++, source: source),
      ],
    );
    unawaited(_pump());
  }

  void setType(int id, DeliverableType type) {
    if (state.submitting) return;
    _update(id, (f) => f.copyWith(type: type));
  }

  /// Retire un fichier (annule son envoi s'il est en cours).
  void remove(int id) {
    if (state.submitting) return;
    _tokens[id]?.cancel();
    state = state.copyWith(
      files: [
        for (final f in state.files)
          if (f.id != id) f,
      ],
    );
  }

  /// Relance un envoi échoué depuis le début (nouvelle URL signée).
  void retry(int id) {
    _update(
      id,
      (f) => f.copyWith(
        status: DeliverFileStatus.queued,
        progress: 0,
        clearError: true,
      ),
    );
    unawaited(_pump());
  }

  void _update(int id, DeliverFile Function(DeliverFile) change) {
    if (!ref.mounted) return;
    state = state.copyWith(
      files: [
        for (final f in state.files)
          if (f.id == id) change(f) else f,
      ],
    );
  }

  Future<void> _pump() async {
    if (_running) return;
    _running = true;
    try {
      while (ref.mounted) {
        DeliverFile? next;
        for (final f in state.files) {
          if (f.status == DeliverFileStatus.queued) {
            next = f;
            break;
          }
        }
        if (next == null) return;
        await _send(next);
      }
    } finally {
      _running = false;
    }
  }

  Future<void> _send(DeliverFile file) async {
    final id = file.id;
    final token = _tokens[id] = CancelToken();
    _update(id, (f) => f.copyWith(status: DeliverFileStatus.uploading));
    final repository = ref.read(deliveryRepositoryProvider);
    try {
      final key = await ref
          .read(uploadServiceProvider)
          .upload<String>(
            source: file.source,
            cancelToken: token,
            presign: (type, size) => repository.presign(bookingId, type, size),
            // Pas d'enregistrement ici : la clé est gardée pour la soumission.
            confirm: (key) async => key,
            onProgress: (p) => _update(id, (f) => f.copyWith(progress: p)),
          );
      _update(
        id,
        (f) => f.copyWith(
          status: DeliverFileStatus.uploaded,
          progress: 1,
          storageKey: key,
        ),
      );
    } on UploadFailure catch (failure) {
      if (failure.isCancelled) return; // retiré par remove()
      _update(
        id,
        (f) => f.copyWith(status: DeliverFileStatus.failed, error: failure),
      );
    } on ApiFailure catch (failure) {
      _update(
        id,
        (f) => f.copyWith(status: DeliverFileStatus.failed, error: failure),
      );
    } finally {
      _tokens.remove(id);
    }
  }

  /// Enregistre les fichiers envoyés et soumet la livraison.
  ///
  /// Après l'appel, réussi ou refusé, on relit les livraisons : le serveur est
  /// la source de vérité (une soumission déjà prise en compte, par exemple
  /// après une coupure, apparaît alors « en revue »).
  Future<bool> submit() async {
    if (!state.canSubmit) return false;
    state = state.copyWith(submitting: true, clearFailure: true);
    final files = [
      for (final f in state.files) (storageKey: f.storageKey!, type: f.type),
    ];
    var ok = false;
    try {
      await ref.read(deliveryRepositoryProvider).submit(bookingId, files);
      ok = true;
      if (ref.mounted) {
        state = const DeliverState(submitted: true);
      }
    } on ApiFailure catch (failure) {
      if (ref.mounted) {
        state = state.copyWith(submitting: false, failure: failure);
      }
    } finally {
      refreshDeliveryData(ref, bookingId);
    }
    return ok;
  }
}

/// Relit tout ce qu'une action de livraison peut avoir changé.
void refreshDeliveryData(Ref ref, String bookingId) {
  ref
    ..invalidate(bookingDeliveriesProvider(bookingId))
    ..invalidate(bookingByIdProvider(bookingId))
    ..invalidate(bookingHistoryProvider(bookingId))
    ..invalidate(bookingListProvider);
}

// Le type d'un provider `family` n'est pas exporté : on le laisse inféré.
// ignore: specify_nonobvious_property_types
final deliverControllerProvider = NotifierProvider.autoDispose
    .family<DeliverController, DeliverState, String>(DeliverController.new);
