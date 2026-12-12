import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ProjectFilesApi
void main() {
  final instance = YougcApi().getProjectFilesApi();

  group(ProjectFilesApi, () {
    // Dépose une nouvelle version d'un fichier (50 au plus) ; les anciennes restent consultables
    //
    //Future<ProjectFileVersionView> addProjectFileVersion(String bookingId, String fileId, ProjectFileVersionRequest projectFileVersionRequest) async
    test('test addProjectFileVersion', () async {
      // TODO
    });

    // Commente une version, avec une position : milliseconde d'une vidéo ou d'un son, page d'un PDF, ou point d'une image (une seule ; 422 *_NOT_APPLICABLE sinon)
    //
    //Future<FileCommentView> commentFileVersion(String bookingId, String fileId, String versionId, FileCommentRequest fileCommentRequest) async
    test('test commentFileVersion', () async {
      // TODO
    });

    // Crée un fichier de projet (version 1) ; 409 PROJECT_FILE_NAME_TAKEN si le nom existe : ajouter une version
    //
    //Future<ProjectFileView> createProjectFile(String bookingId, ProjectFileRequest projectFileRequest) async
    test('test createProjectFile', () async {
      // TODO
    });

    // Supprime un commentaire (la marque, ou son auteur)
    //
    //Future deleteFileComment(String bookingId, String fileId, String versionId, String commentId) async
    test('test deleteFileComment', () async {
      // TODO
    });

    // Supprime un fichier de projet avec ses versions et commentaires (la marque, ou son auteur)
    //
    //Future deleteProjectFile(String bookingId, String fileId) async
    test('test deleteProjectFile', () async {
      // TODO
    });

    // Supprime une version et ses commentaires (la marque, ou celui qui l'a déposée) ; 409 LAST_VERSION pour la dernière
    //
    //Future deleteProjectFileVersion(String bookingId, String fileId, String versionId) async
    test('test deleteProjectFileVersion', () async {
      // TODO
    });

    // Commentaires d'une version, dans l'ordre de lecture (position dans la vidéo, puis date)
    //
    //Future<List<FileCommentView>> fileVersionComments(String bookingId, String fileId, String versionId) async
    test('test fileVersionComments', () async {
      // TODO
    });

    // URL pré-signée pour envoyer un fichier du projet directement dans le stockage
    //
    //Future<PresignedUpload> presignProjectUpload(String bookingId, PresignRequest presignRequest) async
    test('test presignProjectUpload', () async {
      // TODO
    });

    // Historique des versions d'un fichier, de la plus récente à la plus ancienne
    //
    //Future<List<ProjectFileVersionView>> projectFileVersions(String bookingId, String fileId) async
    test('test projectFileVersions', () async {
      // TODO
    });

    // Fichiers du projet avec leur version courante (lien de téléchargement seulement si l'analyse antivirus est saine)
    //
    //Future<List<ProjectFileView>> projectFiles(String bookingId) async
    test('test projectFiles', () async {
      // TODO
    });

    // Rouvre un commentaire résolu
    //
    //Future<FileCommentView> reopenFileComment(String bookingId, String fileId, String versionId, String commentId) async
    test('test reopenFileComment', () async {
      // TODO
    });

    // Marque un commentaire comme résolu
    //
    //Future<FileCommentView> resolveFileComment(String bookingId, String fileId, String versionId, String commentId) async
    test('test resolveFileComment', () async {
      // TODO
    });

  });
}
