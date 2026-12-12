import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/storage/file_pick_service.dart';
import 'package:yougc/core/storage/upload_service.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/features/project_files/data/project_files_repository.dart';
import 'package:yougc_api/yougc_api.dart';

// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore_for_file: specify_nonobvious_property_types

/// Fichiers du projet (relus à chaque ouverture).
final projectFilesProvider = FutureProvider.autoDispose
    .family<List<ProjectFileView>, String>(
      (ref, bookingId) =>
          ref.watch(projectFilesRepositoryProvider).files(bookingId),
    );

/// Versions d'un fichier, de la plus récente à la plus ancienne.
final fileVersionsProvider = FutureProvider.autoDispose
    .family<List<ProjectFileVersionView>, ({String bookingId, String fileId})>(
      (ref, key) => ref
          .watch(projectFilesRepositoryProvider)
          .versions(key.bookingId, key.fileId),
    );

/// Commentaires d'une version.
final fileCommentsProvider = FutureProvider.autoDispose
    .family<
      List<FileCommentView>,
      ({String bookingId, String fileId, String versionId})
    >(
      (ref, key) => ref
          .watch(projectFilesRepositoryProvider)
          .comments(key.bookingId, key.fileId, key.versionId),
    );

/// État d'un envoi de fichier.
class FileUploadState {
  const new({
    this.isSubmitting = false,
    this.progress,
    this.failure,
    this.uploadError,
    this.succeeded = false,
  });

  final bool isSubmitting;

  /// Fraction envoyée (0 à 1) pendant le transfert, sinon `null`.
  final double? progress;
  final ApiFailure? failure;

  /// Échec propre au transfert (type refusé, trop gros, lien expiré).
  final UploadFailure? uploadError;
  final bool succeeded;
}

/// Actions sur les fichiers du projet. Après **chaque** action, réussie ou
/// refusée, on relit le serveur : il tranche.
class ProjectFilesActions extends Notifier<FileUploadState> {
  CancelToken? _cancel;

  @override
  FileUploadState build() {
    ref.onDispose(() => _cancel?.cancel());
    return const FileUploadState();
  }

  /// Remet l'état à zéro à l'ouverture d'un écran (état partagé).
  void reset() => state = const FileUploadState();

  void cancelUpload() => _cancel?.cancel();

  void _refresh() {
    ref
      ..invalidate(projectFilesProvider)
      ..invalidate(fileVersionsProvider)
      ..invalidate(fileCommentsProvider);
  }

  /// Envoie [source] puis l'enregistre avec [confirm].
  Future<bool> _upload(
    String bookingId,
    UploadSource source,
    Future<void> Function(ProjectFilesRepository r, String storageKey) confirm,
  ) async {
    if (state.isSubmitting) return false;
    state = const FileUploadState(isSubmitting: true, progress: 0);
    final repository = ref.read(projectFilesRepositoryProvider);
    final token = _cancel = CancelToken();
    try {
      await ref
          .read(uploadServiceProvider)
          .upload<void>(
            source: source,
            cancelToken: token,
            presign: (type, size) => repository.presign(bookingId, type, size),
            confirm: (key) => confirm(repository, key),
            onProgress: (p) {
              if (ref.mounted) {
                state = FileUploadState(isSubmitting: true, progress: p);
              }
            },
          );
      if (ref.mounted) state = const FileUploadState(succeeded: true);
      return true;
    } on UploadFailure catch (e) {
      if (ref.mounted) state = FileUploadState(uploadError: e);
      return false;
    } on ApiFailure catch (e) {
      if (ref.mounted) state = FileUploadState(failure: e);
      return false;
    } finally {
      _cancel = null;
      if (ref.mounted) _refresh();
    }
  }

  Future<bool> uploadNew(
    String bookingId,
    UploadSource source, {
    required String name,
    String? note,
  }) => _upload(
    bookingId,
    source,
    (r, key) => r.create(bookingId, name: name, storageKey: key, note: note),
  );

  Future<bool> uploadVersion(
    String bookingId,
    String fileId,
    UploadSource source, {
    String? note,
  }) => _upload(
    bookingId,
    source,
    (r, key) => r.addVersion(bookingId, fileId, storageKey: key, note: note),
  );

  Future<bool> _act(
    Future<void> Function(ProjectFilesRepository r) call,
  ) async {
    if (state.isSubmitting) return false;
    state = const FileUploadState(isSubmitting: true);
    try {
      await call(ref.read(projectFilesRepositoryProvider));
      if (ref.mounted) state = const FileUploadState(succeeded: true);
      return true;
    } on ApiFailure catch (e) {
      if (ref.mounted) state = FileUploadState(failure: e);
      return false;
    } finally {
      if (ref.mounted) _refresh();
    }
  }

  Future<bool> delete(String bookingId, String fileId) =>
      _act((r) => r.delete(bookingId, fileId));

  Future<bool> deleteVersion(
    String bookingId,
    String fileId,
    String versionId,
  ) => _act((r) => r.deleteVersion(bookingId, fileId, versionId));

  Future<bool> comment(
    String bookingId,
    String fileId,
    String versionId,
    String message, {
    int? timecodeMs,
    int? pageNumber,
    int? pinX,
    int? pinY,
  }) => _act(
    (r) => r.comment(
      bookingId,
      fileId,
      versionId,
      message: message,
      timecodeMs: timecodeMs,
      pageNumber: pageNumber,
      pinX: pinX,
      pinY: pinY,
    ),
  );

  Future<bool> setResolved(
    String bookingId,
    String fileId,
    String versionId,
    String commentId, {
    required bool resolved,
  }) => _act(
    (r) => r.setResolved(
      bookingId,
      fileId,
      versionId,
      commentId,
      resolved: resolved,
    ),
  );

  Future<bool> deleteComment(
    String bookingId,
    String fileId,
    String versionId,
    String commentId,
  ) => _act((r) => r.deleteComment(bookingId, fileId, versionId, commentId));

  /// Choix d'un fichier sur l'appareil (`null` si l'utilisateur annule).
  Future<UploadSource?> pick() =>
      ref.read(filePickServiceProvider).pickAttachment();
}

final NotifierProvider<ProjectFilesActions, FileUploadState>
projectFilesActionsProvider =
    NotifierProvider.autoDispose<ProjectFilesActions, FileUploadState>(
      ProjectFilesActions.new,
    );
