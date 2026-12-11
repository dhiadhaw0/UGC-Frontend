import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/storage/upload_rules.dart';
import 'package:yougc/core/storage/upload_source.dart';

/// Choix de fichiers sur l'appareil (remplaçable dans les tests).
abstract interface class FilePickService {
  /// Fichiers choisis ; liste vide si l'utilisateur annule.
  Future<List<UploadSource>> pickImagesAndVideos({bool multiple = true});

  /// Plusieurs fichiers de livraison : image, vidéo, audio ou PDF. Liste vide
  /// si l'utilisateur annule.
  Future<List<UploadSource>> pickDeliveryFiles();

  /// Une pièce jointe : image, vidéo, audio ou PDF. `null` si l'utilisateur annule.
  Future<UploadSource?> pickAttachment();
}

class DeviceFilePickService implements FilePickService {
  const new();

  @override
  Future<List<UploadSource>> pickImagesAndVideos({bool multiple = true}) async {
    final files = multiple
        ? await FilePicker.pickFiles(
            type: FileType.custom,
            allowedExtensions: UploadRules.imageAndVideoExtensions,
          )
        : [
            ?await FilePicker.pickFile(
              type: FileType.custom,
              allowedExtensions: UploadRules.imageAndVideoExtensions,
            ),
          ];
    return await Future.wait(files.map(UploadSource.fromPlatformFile));
  }

  @override
  Future<List<UploadSource>> pickDeliveryFiles() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: UploadRules.allExtensions,
    );
    return await Future.wait(files.map(UploadSource.fromPlatformFile));
  }

  @override
  Future<UploadSource?> pickAttachment() async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: UploadRules.allExtensions,
    );
    return file == null ? null : await UploadSource.fromPlatformFile(file);
  }
}

final filePickServiceProvider = Provider<FilePickService>(
  (ref) => const DeviceFilePickService(),
);
