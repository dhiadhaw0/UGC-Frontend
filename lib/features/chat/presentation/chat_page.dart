import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/realtime/chat_socket.dart';
import 'package:yougc/core/storage/file_pick_service.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/chat/application/chat_thread_controller.dart';
import 'package:yougc/features/chat/presentation/chat_list_page.dart';
import 'package:yougc/features/profile/presentation/report_dialog.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Une conversation : historique, temps réel, envoi de texte et de pièces
/// jointes, signalement d'un message.
class ChatPage extends ConsumerStatefulWidget {
  const new({required this.conversationId, super.key});

  final String conversationId;

  @override
  ConsumerState<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  final _scroll = ScrollController();
  final _input = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    _input.dispose();
    super.dispose();
  }

  ChatThreadController get _controller =>
      ref.read(chatThreadProvider(widget.conversationId).notifier);

  /// Liste inversée : le « haut » (messages anciens) est la fin du défilement.
  void _onScroll() {
    if (!_scroll.hasClients) return;
    if (_scroll.position.extentAfter < 300) unawaited(_controller.fetchMore());
  }

  void _send() {
    if (_controller.sendText(_input.text)) _input.clear();
  }

  Future<void> _attach() async {
    final source = await ref.read(filePickServiceProvider).pickAttachment();
    if (source != null) _controller.attach(source);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final thread = ref.watch(chatThreadProvider(widget.conversationId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.chatTitle)),
      body: AsyncValueView<ChatThreadState>(
        value: thread,
        onRetry: () =>
            ref.invalidate(chatThreadProvider(widget.conversationId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (state) => Column(
          children: [
            if (state.connection != SocketStatus.connected)
              _ConnectionBanner(status: state.connection),
            Expanded(
              child: _MessageList(
                state: state,
                scroll: _scroll,
                onLoadMore: () => unawaited(_controller.fetchMore()),
                onRetry: _controller.retry,
                onDiscard: _controller.discard,
              ),
            ),
            _Composer(controller: _input, onSend: _send, onAttach: _attach),
          ],
        ),
      ),
    );
  }
}

class _ConnectionBanner extends StatelessWidget {
  const new({required this.status});

  final SocketStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        color: context.colors.secondaryContainer,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(
              Icons.sync,
              size: AppSpacing.lg,
              color: context.colors.onSecondaryContainer,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                status == SocketStatus.connecting
                    ? l10n.chatConnecting
                    : l10n.chatOffline,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageList extends ConsumerWidget {
  const new({
    required this.state,
    required this.scroll,
    required this.onLoadMore,
    required this.onRetry,
    required this.onDiscard,
  });

  final ChatThreadState state;
  final ScrollController scroll;
  final VoidCallback onLoadMore;
  final void Function(int id) onRetry;
  final void Function(int id) onDiscard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final me = ref.watch(currentUserIdProvider);

    if (state.messages.isEmpty && state.pending.isEmpty) {
      return EmptyView(
        title: l10n.chatEmpty,
        message: l10n.chatEmptyHint,
        icon: Icons.chat_bubble_outline,
      );
    }

    // Le plus récent de mes messages lus par l'autre partie : un seul « Lu ».
    final latestRead = _latestReadOfMine(me);

    // Liste inversée (index 0 en bas) : envois en cours (le plus récent
    // d'abord), puis messages du plus récent au plus ancien, puis le pied
    // « charger plus » tout en haut.
    final pending = state.pending.reversed.toList();
    final count = pending.length + state.messages.length + 1;

    return ListView.builder(
      controller: scroll,
      reverse: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: count,
      itemBuilder: (context, index) {
        if (index < pending.length) {
          return _PendingBubble(
            message: pending[index],
            onRetry: () => onRetry(pending[index].id),
            onDiscard: () => onDiscard(pending[index].id),
          );
        }
        final i = index - pending.length;
        if (i < state.messages.length) {
          final message = state.messages[i];
          return _MessageBubble(
            message: message,
            mine: me != null && message.senderId == me,
            showRead: message.id != null && message.id == latestRead?.id,
          );
        }
        return _Top(state: state, onLoadMore: onLoadMore);
      },
    );
  }

  MessageView? _latestReadOfMine(String? me) {
    if (me == null || state.readBy.isEmpty) return null;
    final lastRead = state.readBy.values.reduce((a, b) => a.isAfter(b) ? a : b);
    for (final m in state.messages) {
      final at = m.createdAt;
      if (m.senderId == me && at != null && !at.isAfter(lastRead)) return m;
    }
    return null;
  }
}

class _Top extends StatelessWidget {
  const new({required this.state, required this.onLoadMore});

  final ChatThreadState state;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (state.isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.loadMoreFailure != null || state.hasMore) {
      return Center(
        child: AppButton(
          label: state.loadMoreFailure != null
              ? l10n.commonRetry
              : l10n.chatLoadOlder,
          variant: AppButtonVariant.text,
          onPressed: onLoadMore,
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

class _MessageBubble extends ConsumerWidget {
  const new({
    required this.message,
    required this.mine,
    required this.showRead,
  });

  final MessageView message;
  final bool mine;
  final bool showRead;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final type = message.messageType ?? MessageType.unknownDefaultOpenApi;
    final hidden = message.hidden ?? false;

    if (type == MessageType.SYSTEM && !hidden) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Center(
          child: Text(
            message.content ?? '',
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    final foreground = mine ? colors.onPrimary : colors.onSurface;
    final Widget body;
    if (hidden) {
      body = Text(
        l10n.chatMessageRemoved,
        style: context.text.bodyMedium?.copyWith(
          fontStyle: FontStyle.italic,
          color: colors.onSurfaceVariant,
        ),
      );
    } else if (type == MessageType.FILE) {
      body = _Attachment(message: message, color: foreground);
    } else {
      body = SelectableText(
        message.content ?? '',
        style: context.text.bodyLarge?.copyWith(color: foreground),
      );
    }

    final id = message.id;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Align(
        alignment: mine
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.8,
          ),
          child: Column(
            crossAxisAlignment: mine
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: mine ? colors.primary : colors.surfaceContainerHighest,
                  // Coin « queue » côté expéditeur : jaune à la fin (droite en
                  // français, gauche en arabe), gris au début.
                  borderRadius: BorderRadiusDirectional.only(
                    topStart: const Radius.circular(AppRadii.lg),
                    topEnd: const Radius.circular(AppRadii.lg),
                    bottomStart: Radius.circular(
                      mine ? AppRadii.lg : AppRadii.sm,
                    ),
                    bottomEnd: Radius.circular(
                      mine ? AppRadii.sm : AppRadii.lg,
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!mine && (message.senderName ?? '').isNotEmpty)
                        Text(
                          message.senderName!,
                          style: context.text.labelMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      body,
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (message.createdAt != null)
                    Text(
                      messageTime(context, message.createdAt!),
                      style: context.text.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  if (showRead) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      l10n.chatRead,
                      style: context.text.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (!mine && !hidden && id != null)
                    IconButton(
                      tooltip: l10n.chatReportMessage,
                      iconSize: AppSpacing.lg,
                      icon: const Icon(Icons.flag_outlined),
                      onPressed: () => unawaited(
                        showReportMessageDialog(context, messageId: id),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pièce jointe : disponible seulement quand l'analyse du fichier est `CLEAN`
/// (le serveur ne renvoie `fileUrl` qu'à ce moment-là).
class _Attachment extends StatelessWidget {
  const new({required this.message, required this.color});

  final MessageView message;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final url = message.fileUrl;
    final scan = message.scanStatus ?? FileScanStatus.unknownDefaultOpenApi;

    final (IconData icon, String label, VoidCallback? onTap) = switch (scan) {
      FileScanStatus.CLEAN when url != null => (
        Icons.attach_file,
        l10n.chatAttachmentOpen,
        () => unawaited(launchUrl(Uri.parse(url))),
      ),
      FileScanStatus.INFECTED ||
      FileScanStatus.ERROR => (Icons.block, l10n.chatAttachmentBlocked, null),
      _ => (Icons.hourglass_top_outlined, l10n.chatAttachmentScanning, null),
    };

    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.minTapTarget),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
              child: Text(
                label,
                style: context.text.bodyLarge?.copyWith(
                  color: color,
                  decoration: onTap == null ? null : TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PendingBubble extends StatelessWidget {
  const new({
    required this.message,
    required this.onRetry,
    required this.onDiscard,
  });

  final PendingMessage message;
  final VoidCallback onRetry;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final failed = message.status == PendingStatus.failed;
    final source = message.source;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Align(
        alignment: AlignmentDirectional.centerEnd,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.8,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: failed ? colors.errorContainer : colors.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    source?.name ?? message.text ?? '',
                    style: context.text.bodyLarge,
                  ),
                  if (source != null && !failed)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.sm),
                      child: LinearProgressIndicator(
                        value: message.progress > 0 ? message.progress : null,
                      ),
                    ),
                  const SizedBox(height: AppSpacing.xs),
                  if (failed) ...[
                    Text(
                      message.error is ApiFailure
                          ? failureMessage(l10n, message.error! as ApiFailure)
                          : uploadErrorMessage(l10n, message.error ?? ''),
                      style: context.text.bodySmall?.copyWith(
                        color: colors.onErrorContainer,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppButton(
                          label: l10n.chatDiscard,
                          variant: AppButtonVariant.text,
                          onPressed: onDiscard,
                        ),
                        AppButton(
                          label: l10n.commonRetry,
                          variant: AppButtonVariant.text,
                          onPressed: onRetry,
                        ),
                      ],
                    ),
                  ] else
                    Text(l10n.chatSending, style: context.text.bodySmall),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const new({
    required this.controller,
    required this.onSend,
    required this.onAttach,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onAttach;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            IconButton(
              tooltip: l10n.chatAttach,
              icon: const Icon(Icons.attach_file),
              onPressed: onAttach,
            ),
            Expanded(
              child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 5,
                maxLength: ChatThreadController.maxTextLength,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: l10n.chatMessageHint,
                  counterText: '',
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.chatSend,
              icon: const Icon(Icons.send),
              onPressed: onSend,
            ),
          ],
        ),
      ),
    );
  }
}
