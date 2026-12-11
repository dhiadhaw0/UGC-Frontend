import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/features/notifications/data/notification_repository.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Cloche des notifications avec pastille de non lues. Relit le compteur
/// toutes les minutes tant qu'elle est affichée (pas de canal temps réel pour
/// les notifications in-app ; le push, lui, arrive avec FCM).
class NotificationBell extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<NotificationBell> createState() => _NotificationBellState();
}

class _NotificationBellState extends ConsumerState<NotificationBell> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => ref.invalidate(unreadNotificationsProvider),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;

    return IconButton(
      tooltip: unread > 0
          ? l10n.notificationsBellUnread(unread)
          : l10n.notificationsTitle,
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text(unread > 99 ? '99+' : '$unread'),
        child: const Icon(Icons.notifications_none),
      ),
      onPressed: () async {
        await context.push(AppRoutes.notifications);
        ref.invalidate(unreadNotificationsProvider);
      },
    );
  }
}
