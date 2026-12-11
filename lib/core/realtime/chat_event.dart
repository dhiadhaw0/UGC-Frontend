import 'package:yougc_api/yougc_api.dart';

/// Nature d'un événement diffusé sur `/topic/conversations/{id}`.
enum ChatEventType {
  /// Nouveau message.
  message,

  /// Accusé de lecture d'un participant.
  read,

  /// Un message déjà diffusé a changé (analyse du fichier terminée, message
  /// retiré par la modération) : **remplacer** la copie locale.
  updated,

  /// Type inconnu (backend plus récent) : ignoré.
  unknown,
}

/// `ChatEventView` du backend. Les événements STOMP ne figurent pas dans
/// `openapi.json` (REST seulement) : le modèle est écrit à la main d'après
/// `ChatDtos.ChatEventView`, avec le `MessageView` généré pour le message.
class ChatEvent {
  const new({
    required this.type,
    required this.conversationId,
    this.message,
    this.userId,
    this.at,
  });

  /// Lit un corps de trame ; `null` si le JSON n'a pas la forme attendue.
  static ChatEvent? tryParse(Object? json) {
    if (json is! Map<String, dynamic>) return null;
    final conversationId = json['conversationId'];
    if (conversationId is! String) return null;
    final rawMessage = json['message'];
    final at = json['at'];
    return ChatEvent(
      type: switch (json['type']) {
        'MESSAGE' => ChatEventType.message,
        'READ' => ChatEventType.read,
        'UPDATED' => ChatEventType.updated,
        _ => ChatEventType.unknown,
      },
      conversationId: conversationId,
      message: rawMessage is Map<String, dynamic>
          ? MessageView.fromJson(rawMessage)
          : null,
      userId: json['userId'] is String ? json['userId'] as String : null,
      at: at is String ? DateTime.tryParse(at) : null,
    );
  }

  final ChatEventType type;
  final String conversationId;
  final MessageView? message;

  /// Participant qui a lu (événement `read`).
  final String? userId;
  final DateTime? at;
}
