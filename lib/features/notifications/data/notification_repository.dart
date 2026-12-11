import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/api/dio_client.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc_api/yougc_api.dart';

/// Notifications in-app (`/notifications`) et enregistrement de l'appareil
/// (`/devices`).
class NotificationRepository {
  new(this._api);

  final NotificationApi _api;

  /// `GET /notifications` : les plus récentes d'abord. Le client généré le
  /// nomme `list4`.
  Future<PageChunk<NotificationView>> list({
    bool unreadOnly = false,
    int page = 0,
    int size = 20,
  }) => guardApi(() async {
    final response = await _api.list4(
      unreadOnly: unreadOnly,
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

  /// `GET /notifications/unread-count`.
  Future<int> unreadCount() => guardApi(() async {
    final response = await _api.unreadCount();
    return response.data?.unread ?? 0;
  });

  /// `POST /notifications/{id}/read`.
  Future<void> markRead(String id) => guardApi(() async {
    await _api.markRead(id: id);
  });

  /// `POST /notifications/read-all` : renvoie le nouveau nombre de non lues.
  Future<int> markAllRead() => guardApi(() async {
    final response = await _api.markAllRead();
    return response.data?.unread ?? 0;
  });

  /// `GET /notifications/preferences` : langue des messages et choix déjà
  /// enregistrés par canal et type.
  Future<PreferencesView> preferences() => guardApi(() async {
    final response = await _api.preferences();
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });

  /// `PUT /notifications/preferences` : langue (`fr` / `en`) et/ou choix.
  /// Renvoie la vue complète à jour.
  Future<PreferencesView> updatePreferences({
    String? locale,
    List<PreferenceItem>? items,
  }) => guardApi(() async {
    final response = await _api.updatePreferences(
      preferencesUpdate: PreferencesUpdate(locale: locale, items: items),
    );
    return response.data ??
        (throw const ApiFailure(
          kind: FailureKind.unknown,
          code: 'INVALID_RESPONSE',
        ));
  });

  /// Prévient le serveur de la langue choisie (celle des e-mails et des push).
  /// Sans conséquence si cela échoue : la langue de l'écran est déjà changée
  /// et le prochain changement renverra la valeur.
  Future<void> syncLocale(String locale) async {
    try {
      await updatePreferences(locale: locale);
    } on ApiFailure {
      return;
    }
  }

  /// `POST /devices` : enregistre le jeton push de l'appareil courant.
  Future<void> registerDevice({
    required String token,
    required DevicePlatform platform,
  }) => guardApi(() async {
    await _api.registerDevice(
      registerDeviceRequest: RegisterDeviceRequest(
        token: token,
        platform: platform,
      ),
    );
  });
}

final notificationRepositoryProvider = Provider<NotificationRepository>(
  (ref) => NotificationRepository(NotificationApi(ref.watch(dioProvider))),
);

/// Nombre de notifications non lues (pastille de la cloche). Relu à
/// l'ouverture de l'accueil et après chaque lecture ; pas de canal temps réel.
final FutureProvider<int> unreadNotificationsProvider =
    FutureProvider.autoDispose<int>(
      (ref) => ref.watch(notificationRepositoryProvider).unreadCount(),
    );
