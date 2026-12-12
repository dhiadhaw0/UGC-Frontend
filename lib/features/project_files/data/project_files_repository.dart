import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc_api/yougc_api.dart';

/// Fichiers partagés d'un projet, leurs versions et leurs commentaires
/// (`/bookings/{id}/project/files/…`). Le serveur décide des droits et du lien
/// de téléchargement (jamais avant que l'analyse antivirus soit saine).
class ProjectFilesRepository {
  new(this._api);

  final ProjectFilesApi _api;

  static const _invalid = ApiFailure(
    kind: FailureKind.unknown,
    code: 'INVALID_RESPONSE',
  );

  Future<List<ProjectFileView>> files(String bookingId) => guardApi(() async {
    final r = await _api.projectFiles(bookingId: bookingId);
    return r.data ?? (throw _invalid);
  });

  Future<List<ProjectFileVersionView>> versions(
    String bookingId,
    String fileId,
  ) => guardApi(() async {
    final r = await _api.projectFileVersions(
      bookingId: bookingId,
      fileId: fileId,
    );
    return r.data ?? (throw _invalid);
  });

  Future<List<FileCommentView>> comments(
    String bookingId,
    String fileId,
    String versionId,
  ) => guardApi(() async {
    final r = await _api.fileVersionComments(
      bookingId: bookingId,
      fileId: fileId,
      versionId: versionId,
    );
    return r.data ?? (throw _invalid);
  });

  Future<PresignedUpload> presign(
    String bookingId,
    String contentType,
    int sizeBytes,
  ) => guardApi(() async {
    final r = await _api.presignProjectUpload(
      bookingId: bookingId,
      presignRequest: PresignRequest(
        contentType: contentType,
        sizeBytes: sizeBytes,
      ),
    );
    return r.data ?? (throw _invalid);
  });

  Future<void> create(
    String bookingId, {
    required String name,
    required String storageKey,
    String? note,
  }) => guardApi(
    () => _api.createProjectFile(
      bookingId: bookingId,
      projectFileRequest: ProjectFileRequest(
        name: name,
        storageKey: storageKey,
        note: note,
      ),
    ),
  );

  Future<void> addVersion(
    String bookingId,
    String fileId, {
    required String storageKey,
    String? note,
  }) => guardApi(
    () => _api.addProjectFileVersion(
      bookingId: bookingId,
      fileId: fileId,
      projectFileVersionRequest: ProjectFileVersionRequest(
        storageKey: storageKey,
        note: note,
      ),
    ),
  );

  Future<void> delete(String bookingId, String fileId) => guardApi(
    () => _api.deleteProjectFile(bookingId: bookingId, fileId: fileId),
  );

  Future<void> deleteVersion(
    String bookingId,
    String fileId,
    String versionId,
  ) => guardApi(
    () => _api.deleteProjectFileVersion(
      bookingId: bookingId,
      fileId: fileId,
      versionId: versionId,
    ),
  );

  Future<void> comment(
    String bookingId,
    String fileId,
    String versionId, {
    required String message,
    int? timecodeMs,
    int? pageNumber,
    int? pinX,
    int? pinY,
  }) => guardApi(
    () => _api.commentFileVersion(
      bookingId: bookingId,
      fileId: fileId,
      versionId: versionId,
      fileCommentRequest: FileCommentRequest(
        message: message,
        timecodeMs: timecodeMs,
        pageNumber: pageNumber,
        pinX: pinX,
        pinY: pinY,
      ),
    ),
  );

  Future<void> setResolved(
    String bookingId,
    String fileId,
    String versionId,
    String commentId, {
    required bool resolved,
  }) => guardApi(
    () => resolved
        ? _api.resolveFileComment(
            bookingId: bookingId,
            fileId: fileId,
            versionId: versionId,
            commentId: commentId,
          )
        : _api.reopenFileComment(
            bookingId: bookingId,
            fileId: fileId,
            versionId: versionId,
            commentId: commentId,
          ),
  );

  Future<void> deleteComment(
    String bookingId,
    String fileId,
    String versionId,
    String commentId,
  ) => guardApi(
    () => _api.deleteFileComment(
      bookingId: bookingId,
      fileId: fileId,
      versionId: versionId,
      commentId: commentId,
    ),
  );
}

final projectFilesRepositoryProvider = Provider<ProjectFilesRepository>(
  (ref) => ProjectFilesRepository(ProjectFilesApi(ref.watch(dioProvider))),
);
