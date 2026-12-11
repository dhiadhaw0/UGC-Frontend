import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/notifications/application/notifications_controller.dart';
import 'package:yougc/features/notifications/data/notification_repository.dart';
import 'package:yougc/features/notifications/domain/notification_link.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Notifications in-app : lues ou non, tap = lue + écran concerné.
class NotificationsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notifications = ref.watch(notificationsControllerProvider);
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        actions: [
          if (unread > 0)
            TextButton(
              onPressed: () => unawaited(
                ref
                    .read(notificationsControllerProvider.notifier)
                    .markAllRead(),
              ),
              child: Text(l10n.notificationsMarkAllRead),
            ),
        ],
      ),
      body: AsyncValueView<Paged<NotificationView>>(
        value: notifications,
        onRetry: () => ref.invalidate(notificationsControllerProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        isEmpty: (page) => page.items.isEmpty,
        empty: EmptyView(
          title: l10n.notificationsEmpty,
          message: l10n.notificationsEmptyHint,
          icon: Icons.notifications_none,
        ),
        data: (page) => _List(page: page),
      ),
    );
  }
}

class _List extends ConsumerWidget {
  const new({required this.page});

  final Paged<NotificationView> page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentRoleProvider) ?? AppRole.brand;

    return RefreshIndicator(
      onRefresh: () async {
        ref
          ..invalidate(unreadNotificationsProvider)
          ..invalidate(notificationsControllerProvider);
        await ref.read(notificationsControllerProvider.future);
      },
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.contentMax,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, n) in page.items.indexed)
                    Reveal(
                      index: index,
                      child: _Tile(notification: n, role: role),
                    ),
                  if (page.isLoadingMore)
                    const Padding(
                      padding: EdgeInsets.all(AppSpacing.lg),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (page.loadMoreFailure != null || page.hasMore)
                    Center(
                      child: AppButton(
                        label: page.loadMoreFailure != null
                            ? l10n.commonRetry
                            : l10n.brandHomeLoadMore,
                        variant: AppButtonVariant.text,
                        onPressed: () => unawaited(
                          ref
                              .read(notificationsControllerProvider.notifier)
                              .fetchMore(),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends ConsumerWidget {
  const new({required this.notification, required this.role});

  final NotificationView notification;
  final AppRole role;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final unread = notification.readAt == null;
    final title = (notification.title ?? '').trim();
    final body = (notification.body ?? '').trim();
    final route = routeForNotification(
      role: role,
      type: notification.type,
      data: notification.data,
    );
    final id = notification.id;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        minVerticalPadding: AppSpacing.md,
        // Le texte vient du serveur, déjà dans la langue des préférences.
        title: Text(
          title.isEmpty ? l10n.notificationUntitled : title,
          style: unread
              ? context.text.titleSmall?.copyWith(fontWeight: FontWeight.w700)
              : context.text.titleSmall,
        ),
        subtitle: Text.rich(
          TextSpan(
            children: [
              if (body.isNotEmpty) TextSpan(text: '$body\n'),
              if (notification.createdAt != null)
                TextSpan(
                  text: shortDate(context, notification.createdAt!.toLocal()),
                  style: context.text.bodySmall,
                ),
            ],
          ),
        ),
        leading: Semantics(
          label: unread ? l10n.notificationUnread : null,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: unread
                  ? context.colors.primary
                  : context.colors.surfaceContainerHigh,
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Icon(
                unread
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_none_rounded,
                color: unread
                    ? context.colors.onPrimary
                    : context.colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
        trailing: route == null ? null : const Icon(Icons.chevron_right),
        onTap: () {
          if (unread && id != null) {
            unawaited(
              ref.read(notificationsControllerProvider.notifier).markRead(id),
            );
          }
          if (route != null) unawaited(context.push(route));
        },
      ),
    );
  }
}
