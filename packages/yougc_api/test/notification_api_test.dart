import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for NotificationApi
void main() {
  final instance = YougcApi().getNotificationApi();

  group(NotificationApi, () {
    // Mes notifications in-app, les plus récentes d'abord (unreadOnly=true pour les non lues)
    //
    //Future<PageResponseNotificationView> list4({ bool unreadOnly, int page, int size, List<String> sort }) async
    test('test list4', () async {
      // TODO
    });

    // Marque toutes mes notifications comme lues
    //
    //Future<UnreadCountView> markAllRead() async
    test('test markAllRead', () async {
      // TODO
    });

    // Marque une notification comme lue
    //
    //Future markRead(String id) async
    test('test markRead', () async {
      // TODO
    });

    // Langue et préférences par canal (IN_APP, EMAIL, PUSH) et type de notification
    //
    //Future<PreferencesView> preferences() async
    test('test preferences', () async {
      // TODO
    });

    // Enregistre le jeton push (FCM) de l'appareil courant
    //
    //Future registerDevice(RegisterDeviceRequest registerDeviceRequest) async
    test('test registerDevice', () async {
      // TODO
    });

    // Nombre de notifications non lues
    //
    //Future<UnreadCountView> unreadCount() async
    test('test unreadCount', () async {
      // TODO
    });

    // Met à jour la langue (fr / en) et/ou les préférences par canal et type
    //
    //Future<PreferencesView> updatePreferences(PreferencesUpdate preferencesUpdate) async
    test('test updatePreferences', () async {
      // TODO
    });

  });
}
