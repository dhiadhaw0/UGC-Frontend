import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/features/notifications/data/notification_repository.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes notifications in-app, les plus récentes d'abord.
class NotificationsController extends AsyncNotifier<Paged<NotificationView>> {
  @override
  Future<Paged<NotificationView>> build() async {
    final chunk = await ref.read(notificationRepositoryProvider).list();
    return Paged(
      items: chunk.items,
      page: chunk.page,
      totalPages: chunk.totalPages,
      totalElements: chunk.totalElements,
    );
  }

  Future<void> fetchMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;
    state = AsyncData(
      current.copyWith(isLoadingMore: true, clearFailure: true),
    );
    try {
      final chunk = await ref
          .read(notificationRepositoryProvider)
          .list(page: current.page + 1);
      if (!ref.mounted) return;
      final known = {for (final n in current.items) n.id};
      state = AsyncData(
        current.copyWith(
          items: [
            ...current.items,
            for (final n in chunk.items)
              if (!known.contains(n.id)) n,
          ],
          page: chunk.page,
          totalPages: chunk.totalPages,
          totalElements: chunk.totalElements,
          isLoadingMore: false,
        ),
      );
    } on ApiFailure catch (failure) {
      if (!ref.mounted) return;
      state = AsyncData(
        current.copyWith(isLoadingMore: false, loadMoreFailure: failure),
      );
    }
  }

  /// Marque une notification lue. Un échec est sans conséquence (elle restera
  /// non lue) : on relit les compteurs dans tous les cas.
  Future<void> markRead(String id) async {
    try {
      await ref.read(notificationRepositoryProvider).markRead(id);
      final current = state.value;
      if (current != null && ref.mounted) {
        final now = DateTime.now().toUtc();
        state = AsyncData(
          current.copyWith(
            items: [
              for (final n in current.items)
                if (n.id == id && n.readAt == null)
                  NotificationView(
                    id: n.id,
                    type: n.type,
                    title: n.title,
                    body: n.body,
                    data: n.data,
                    readAt: now,
                    createdAt: n.createdAt,
                  )
                else
                  n,
            ],
          ),
        );
      }
    } on ApiFailure {
      // Non bloquant.
    } finally {
      if (ref.mounted) ref.invalidate(unreadNotificationsProvider);
    }
  }

  /// `POST /notifications/read-all` puis relecture.
  Future<bool> markAllRead() async {
    try {
      await ref.read(notificationRepositoryProvider).markAllRead();
    } on ApiFailure {
      return false;
    }
    if (ref.mounted) {
      ref
        ..invalidate(unreadNotificationsProvider)
        ..invalidateSelf();
    }
    return true;
  }
}

final AsyncNotifierProvider<NotificationsController, Paged<NotificationView>>
notificationsControllerProvider =
    AsyncNotifierProvider.autoDispose<
      NotificationsController,
      Paged<NotificationView>
    >(NotificationsController.new);
