import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:yougc/core/storage/upload_rules.dart';

/// Fichier prêt à être envoyé, indépendant de la plateforme (chemin sur mobile,
/// octets sur le web).
///
/// [open] renvoie un **nouveau** flux à chaque appel : une reprise après
/// échec relit le fichier depuis le début.
class UploadSource {
  const new({
    required this.name,
    required this.size,
    required this.contentType,
    required this.open,
  });

  /// Source en mémoire (web, tests).
  factory fromBytes(String name, Uint8List bytes, {String? contentType}) =>
      UploadSource(
        name: name,
        size: bytes.length,
        contentType:
            contentType ??
            UploadRules.mimeFromName(name) ??
            'application/octet-stream',
        open: () => Stream<List<int>>.value(bytes),
      );

  /// Fichier choisi avec `file_picker`.
  static Future<UploadSource> fromPlatformFile(PlatformFile file) async =>
      UploadSource(
        name: file.name,
        size: await file.length() ?? 0,
        contentType:
            UploadRules.mimeFromName(file.name) ?? 'application/octet-stream',
        open: file.readAsByteStream,
      );

  final String name;
  final int size;
  final String contentType;
  final Stream<List<int>> Function() open;

  /// Problème de taille ou de type, détecté avant tout appel réseau.
  UploadIssue? get issue =>
      UploadRules.validate(contentType: contentType, sizeBytes: size);

  UploadKind? get kind => UploadRules.kindOf(contentType);
}
