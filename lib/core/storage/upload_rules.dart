/// Nature d'un fichier envoyé.
enum UploadKind { image, video, audio, document }

/// Problème détecté **avant** l'envoi (mêmes règles que le backend).
enum UploadIssue { empty, unsupportedType, tooLarge }

/// Règles d'envoi de fichiers, miroir de `StorageService` du backend :
/// images et documents (PDF, Word, Excel, PowerPoint, texte, CSV) jusqu'à 15 Mo, vidéos et audio jusqu'à 500 Mo.
abstract final class UploadRules {
  static const int maxImageBytes = 15 * 1024 * 1024;
  static const int maxVideoBytes = 500 * 1024 * 1024;

  static const Map<String, UploadKind> _types = {
    'image/jpeg': UploadKind.image,
    'image/png': UploadKind.image,
    'image/webp': UploadKind.image,
    'image/gif': UploadKind.image,
    'video/mp4': UploadKind.video,
    'video/quicktime': UploadKind.video,
    'video/webm': UploadKind.video,
    'audio/mpeg': UploadKind.audio,
    'audio/wav': UploadKind.audio,
    'audio/mp4': UploadKind.audio,
    'application/pdf': UploadKind.document,
    _docx: UploadKind.document,
    _xlsx: UploadKind.document,
    _pptx: UploadKind.document,
    'text/plain': UploadKind.document,
    'text/csv': UploadKind.document,
  };

  static const String _docx =
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
  static const String _xlsx =
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
  static const String _pptx =
      'application/vnd.openxmlformats-officedocument.presentationml.presentation';

  static const Map<String, String> _extensions = {
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'png': 'image/png',
    'webp': 'image/webp',
    'gif': 'image/gif',
    'mp4': 'video/mp4',
    'mov': 'video/quicktime',
    'webm': 'video/webm',
    'mp3': 'audio/mpeg',
    'wav': 'audio/wav',
    'm4a': 'audio/mp4',
    'pdf': 'application/pdf',
    'docx': _docx,
    'xlsx': _xlsx,
    'pptx': _pptx,
    'txt': 'text/plain',
    'csv': 'text/csv',
  };

  /// Extensions proposées par le sélecteur selon l'usage.
  static const List<String> imageAndVideoExtensions = [
    'jpg',
    'jpeg',
    'png',
    'webp',
    'gif',
    'mp4',
    'mov',
    'webm',
  ];

  /// Toutes les extensions acceptées (pièces jointes du chat).
  static List<String> get allExtensions => _extensions.keys.toList();

  static UploadKind? kindOf(String contentType) =>
      _types[contentType.toLowerCase().split(';').first.trim()];

  /// Type MIME déduit de l'extension du nom de fichier (`null` si inconnue).
  static String? mimeFromName(String name) {
    final dot = name.lastIndexOf('.');
    if (dot < 0 || dot == name.length - 1) return null;
    return _extensions[name.substring(dot + 1).toLowerCase()];
  }

  static int maxBytes(UploadKind kind) =>
      kind == UploadKind.image || kind == UploadKind.document
      ? maxImageBytes
      : maxVideoBytes;

  /// `null` si le fichier peut être envoyé.
  static UploadIssue? validate({
    required String contentType,
    required int sizeBytes,
  }) {
    final kind = kindOf(contentType);
    if (kind == null) return UploadIssue.unsupportedType;
    if (sizeBytes <= 0) return UploadIssue.empty;
    if (sizeBytes > maxBytes(kind)) return UploadIssue.tooLarge;
    return null;
  }
}
