import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Enregistrement d'un fichier produit par l'app (rapport PDF ou CSV) :
/// boîte « Enregistrer sous » sur mobile et ordinateur, téléchargement sur le
/// web. Remplaçable dans les tests.
abstract interface class FileSaveService {
  /// `true` si le fichier a été enregistré, `false` si l'utilisateur annule.
  Future<bool> save({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  });
}

class DeviceFileSaveService implements FileSaveService {
  const new();

  @override
  Future<bool> save({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  }) async {
    final saved = await FilePicker.saveFile(
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
    );
    return saved != null;
  }
}

final fileSaveServiceProvider = Provider<FileSaveService>(
  (ref) => const DeviceFileSaveService(),
);
