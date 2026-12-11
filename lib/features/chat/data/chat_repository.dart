import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Messagerie en REST : historique, envoi, accusé de lecture, pièces jointes.
/// Le temps réel passe par `ChatSocket`.
class ChatRepository {
  new(this._api);

  final ChatApi _api;

  /// `GET /conversations` : mes conversations (dernier message et non lus).
  Future<List<ConversationView>> conversations() => guardApi(() async {
    final response = await _api.conversations();
    return response.data ?? const [];
  });

  /// `GET /conversations/{id}/messages` : du plus récent au plus ancien.
  Future<PageChunk<MessageView>> messages(
    String conversationId, {
    int page = 0,
    int size = 30,
  }) => guardApi(() async {
    final response = await _api.messages(
      id: conversationId,
      page: page,
      size: size,
    );
    final body = response.data;
    if (body == null) {
      throw const ApiFailure(
        kind: FailureKind.unknown,
        code: 'INVALID_RESPONSE',
      );
    }
    return PageChunk(
      items: body.content ?? const [],
      page: body.page ?? page,
      totalPages: body.totalPages ?? 0,
      totalElements: body.totalElements ?? 0,
    );
  });

  /// `POST /conversations/{id}/messages` (TEXT). Le serveur diffuse aussi sur
  /// le WebSocket : l'expéditeur reçoit son propre message, à dédupliquer.
  Future<MessageView> sendText(String conversationId, String content) => _send(
    conversationId,
    SendMessageRequest(messageType: MessageType.TEXT, content: content),
  );

  /// `POST /conversations/{id}/messages` (FILE) avec la clé de stockage d'un
  /// fichier déjà envoyé.
  Future<MessageView> sendFile(String conversationId, String storageKey) =>
      _send(
        conversationId,
        SendMessageRequest(
          messageType: MessageType.FILE,
          storageKey: storageKey,
        ),
      );

  Future<MessageView> _send(String conversationId, SendMessageRequest body) =>
      guardApi(() async {
        final response = await _api.send(
          id: conversationId,
          sendMessageRequest: body,
        );
        return response.data ??
            (throw const ApiFailure(
              kind: FailureKind.unknown,
              code: 'INVALID_RESPONSE',
            ));
      });

  /// `POST /conversations/{id}/uploads/presign`.
  Future<PresignedUpload> presign(
    String conversationId,
    String contentType,
    int sizeBytes,
  ) => guardApi(() async {
    final response = await _api.presign2(
      id: conversationId,
      presignRequest: PresignRequest(
        contentType: contentType,
        sizeBytes: sizeBytes,
      ),
    );
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });

  /// `POST /conversations/{id}/read` : accusé de lecture.
  Future<void> markRead(String conversationId) => guardApi(() async {
    await _api.read(id: conversationId);
  });
}

final chatRepositoryProvider = Provider<ChatRepository>(
  (ref) => ChatRepository(ChatApi(ref.watch(dioProvider))),
);
