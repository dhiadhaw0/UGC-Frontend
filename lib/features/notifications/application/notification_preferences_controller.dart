import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/features/notifications/data/notification_repository.dart';
import 'package:yougc/features/notifications/domain/notification_preferences.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes préférences de notification. L'état est toujours celui que le serveur
/// a renvoyé : on n'affiche jamais un choix qu'il n'a pas confirmé.
class NotificationPreferencesController extends AsyncNotifier<PreferencesView> {
  @override
  Future<PreferencesView> build() =>
      ref.read(notificationRepositoryProvider).preferences();

  /// Met toute la famille [group] sur [enabled] pour [channel].
  ///
  /// Renvoie l'échec à afficher, ou `null` si le serveur a accepté (son état
  /// à jour remplace alors le nôtre). En cas d'échec l'ancien état reste.
  Future<ApiFailure?> setGroup(
    NotificationGroup group,
    NotificationChannel channel, {
    required bool enabled,
  }) async {
    try {
      final view = await ref
          .read(notificationRepositoryProvider)
          .updatePreferences(
            items: groupChange(group, channel, enabled: enabled),
          );
      if (ref.mounted) state = AsyncData(view);
      return null;
    } on ApiFailure catch (failure) {
      return failure;
    }
  }
}

final AsyncNotifierProvider<NotificationPreferencesController, PreferencesView>
notificationPreferencesProvider =
    AsyncNotifierProvider.autoDispose<
      NotificationPreferencesController,
      PreferencesView
    >(NotificationPreferencesController.new);
