import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/capsule_header.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/chat/application/conversations_providers.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes conversations : une par booking confirmé (et par campagne active),
/// avec le dernier message et les non lus.
class ChatListPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends ConsumerState<ChatListPage> {
  Timer? _refresh;

  @override
  void initState() {
    super.initState();
    // Pas de canal temps réel pour la liste : relecture périodique tant que
    // l'onglet est affiché.
    _refresh = Timer.periodic(
      const Duration(seconds: 45),
      (_) => ref.invalidate(conversationsProvider),
    );
  }

  @override
  void dispose() {
    _refresh?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final conversations = ref.watch(conversationsProvider);

    return Column(
      children: [
        CapsuleHeader(title: l10n.chatListTitle),
        Expanded(
          child: AsyncValueView<List<ConversationView>>(
            value: conversations,
            onRetry: () => ref.invalidate(conversationsProvider),
            errorMessage: (e) => e is ApiFailure
                ? failureMessage(l10n, e)
                : l10n.errorUnexpected,
            isEmpty: (list) => list.isEmpty,
            empty: EmptyView(
              title: l10n.chatListEmpty,
              message: l10n.chatListEmptyHint,
              icon: Icons.chat_bubble_outline,
            ),
            data: (list) => RefreshIndicator(
              onRefresh: () => ref.refresh(conversationsProvider.future),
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
                          for (final (index, c) in list.indexed)
                            Reveal(
                              index: index,
                              child: _ConversationTile(conversation: c),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ConversationTile extends ConsumerWidget {
  const new({required this.conversation});

  final ConversationView conversation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = conversation.id;
    final bookingId = conversation.bookingId;
    final unread = conversation.unreadCount ?? 0;
    final last = conversation.lastMessage;

    // Titre : l'intitulé du devis, ou de la réservation directe, sinon le lieu
    // de la prestation, relus à la demande (pas d'intitulé dans
    // `ConversationView`).
    final quoteId = conversation.quoteId;
    var title = quoteId != null
        ? l10n.chatTitleQuote
        : conversation.ugcCampaignId != null
        ? l10n.chatTitleCampaign
        : l10n.chatTitleBooking;
    if (quoteId != null) {
      final named = ref.watch(quoteByIdProvider(quoteId)).value?.title?.trim();
      if (named != null && named.isNotEmpty) title = named;
    }
    if (bookingId != null) {
      final booking = ref.watch(bookingByIdProvider(bookingId)).value;
      final named = booking?.title?.trim();
      final place = booking?.shootLocation?.trim();
      if (named != null && named.isNotEmpty) {
        title = named;
      } else if (place != null && place.isNotEmpty) {
        title = place;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: PressScale(
        child: Card(
          child: ListTile(
            minVerticalPadding: AppSpacing.md,
            leading: InitialsAvatar(name: title),
            title: Text(
              title,
              style: unread > 0
                  ? context.text.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    )
                  : context.text.titleMedium,
            ),
            subtitle: Text(
              last == null ? l10n.chatNoMessageYet : messagePreview(l10n, last),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (last?.createdAt != null)
                  Text(
                    messageTime(context, last!.createdAt!),
                    style: context.text.bodySmall,
                  ),
                if (unread > 0)
                  Semantics(
                    label: l10n.chatUnreadCount(unread),
                    child: Badge(label: Text('$unread')),
                  ),
              ],
            ),
            onTap: id == null ? null : () => context.push(AppRoutes.chatOf(id)),
          ),
        ),
      ),
    );
  }
}

/// Aperçu d'un message dans la liste.
String messagePreview(AppLocalizations l10n, MessageView message) {
  if (message.hidden ?? false) return l10n.chatMessageRemoved;
  return switch (message.messageType) {
    MessageType.FILE => l10n.chatAttachment,
    _ => (message.content ?? '').trim(),
  };
}

/// Heure du jour, ou date courte pour un message plus ancien.
String messageTime(BuildContext context, DateTime moment) {
  final locale = Localizations.localeOf(context).languageCode;
  final local = moment.toLocal();
  final now = DateTime.now();
  final sameDay =
      local.year == now.year &&
      local.month == now.month &&
      local.day == now.day;
  return (sameDay ? DateFormat.Hm(locale) : DateFormat.MMMd(locale)).format(
    local,
  );
}
