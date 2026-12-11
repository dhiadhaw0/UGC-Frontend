import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ChatApi
void main() {
  final instance = YougcApi().getChatApi();

  group(ChatApi, () {
    // Mes conversations, avec dernier message et nombre de messages non lus
    //
    //Future<List<ConversationView>> conversations() async
    test('test conversations', () async {
      // TODO
    });

    // Historique paginé des messages (du plus récent au plus ancien)
    //
    //Future<PageResponseMessageView> messages(String id, { int page, int size, List<String> sort }) async
    test('test messages', () async {
      // TODO
    });

    // URL pré-signée pour téléverser une pièce jointe (puis envoyer un message FILE avec la storageKey)
    //
    //Future<PresignedUpload> presign2(String id, PresignRequest presignRequest) async
    test('test presign2', () async {
      // TODO
    });

    // Accusé de lecture : marque la conversation comme lue
    //
    //Future read(String id) async
    test('test read', () async {
      // TODO
    });

    // Envoie un message TEXT ou FILE (diffusé en temps réel aux abonnés du WebSocket)
    //
    //Future<MessageView> send(String id, SendMessageRequest sendMessageRequest) async
    test('test send', () async {
      // TODO
    });

  });
}
