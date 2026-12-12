import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/chat/presentation/chat_list_page.dart'
    show messageTime;
import 'package:yougc/features/support/application/support_providers.dart';
import 'package:yougc/features/support/presentation/support_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un ticket : fil de messages avec l'équipe, réponse, fermeture et
/// réouverture. Le fil est relu périodiquement (pas de canal temps réel).
class SupportTicketPage extends ConsumerStatefulWidget {
  const new({required this.ticketId, super.key});

  final String ticketId;

  @override
  ConsumerState<SupportTicketPage> createState() => _SupportTicketPageState();
}

class _SupportTicketPageState extends ConsumerState<SupportTicketPage> {
  final _reply = TextEditingController();
  Timer? _refresh;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(supportActionsProvider.notifier).reset();
      }),
    );
    _refresh = Timer.periodic(
      const Duration(seconds: 30),
      (_) => ref.invalidate(supportTicketProvider(widget.ticketId)),
    );
  }

  @override
  void dispose() {
    _refresh?.cancel();
    _reply.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _reply.text.trim();
    if (text.isEmpty) return;
    final ok = await ref
        .read(supportActionsProvider.notifier)
        .reply(widget.ticketId, text);
    if (ok) _reply.clear();
  }

  Future<void> _close() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l10n.supportCloseTitle,
      body: l10n.supportCloseBody,
      confirmLabel: l10n.supportClose,
    );
    if (ok) {
      await ref.read(supportActionsProvider.notifier).close(widget.ticketId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = supportTicketProvider(widget.ticketId);
    final value = ref.watch(provider);
    final state = ref.watch(supportActionsProvider);
    final detail = value.value;
    final ticket = detail?.ticket;
    return Scaffold(
      appBar: AppBar(
        title: Text(ticket?.subject ?? l10n.supportTitle),
        leading: context.canPop()
            ? null
            : IconButton(
                icon: const Icon(Icons.home_outlined),
                tooltip: l10n.contentBack,
                onPressed: () => context.go(AppRoutes.splash),
              ),
        actions: [
          if (detail != null && (detail.canClose ?? false))
            TextButton(
              onPressed: state.isSubmitting ? null : () => unawaited(_close()),
              child: Text(l10n.supportClose),
            ),
        ],
      ),
      body: AsyncValueView<SupportTicketDetail>(
        value: value,
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (d) => Column(
          children: [
            _Header(detail: d),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  for (final m in d.messages ?? const <SupportMessageView>[])
                    _MessageBubble(message: m),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FailureBanner(failure: state.failure),
                    if (d.canReply ?? false)
                      _Composer(
                        controller: _reply,
                        sending: state.isSubmitting,
                        onSend: () => unawaited(_send()),
                      )
                    else ...[
                      Text(
                        l10n.supportClosedNotice,
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                      if (d.canReopen ?? false)
                        AppButton(
                          label: l10n.supportReopen,
                          variant: AppButtonVariant.secondary,
                          expand: true,
                          isLoading: state.isSubmitting,
                          onPressed: () => unawaited(
                            ref
                                .read(supportActionsProvider.notifier)
                                .reopen(widget.ticketId),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const new({required this.detail});

  final SupportTicketDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final ticket = detail.ticket;
    final bookingId = ticket?.bookingId;
    final role = ref.watch(currentRoleProvider);
    final email = ticket?.requesterEmail;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        0,
      ),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          StatusBadge(
            label: supportStatusLabel(l10n, ticket?.status),
            tone: supportStatusTone(ticket?.status),
          ),
          Text(
            supportCategoryLabel(l10n, ticket?.category),
            style: context.text.labelLarge,
          ),
          if (email != null)
            Text(
              '${l10n.supportRequester} : $email',
              style: context.text.bodySmall,
            ),
          if (bookingId != null && role != null && role != AppRole.admin)
            TextButton.icon(
              icon: const Icon(Icons.link_rounded),
              label: Text(l10n.supportOpenBooking),
              onPressed: () => unawaited(
                context.push(
                  role == AppRole.brand
                      ? AppRoutes.brandBooking(bookingId)
                      : AppRoutes.creatorBooking(bookingId),
                ),
              ),
            )
          else if (bookingId != null)
            Text(l10n.supportLinkedBooking, style: context.text.bodySmall),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const new({required this.message});

  final SupportMessageView message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final mine = message.mine ?? false;
    final staff = message.staff ?? false;
    final foreground = mine ? colors.onPrimary : colors.onSurface;
    final created = message.createdAt;
    final author = mine
        ? l10n.supportYou
        : (staff ? l10n.supportTeam : l10n.supportRequester);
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
                      Text(
                        author,
                        style: context.text.labelMedium?.copyWith(
                          color: mine
                              ? colors.onPrimary
                              : colors.onSurfaceVariant,
                        ),
                      ),
                      SelectableText(
                        message.body ?? '',
                        style: context.text.bodyLarge?.copyWith(
                          color: foreground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (created != null)
                Text(
                  messageTime(context, created),
                  style: context.text.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const new({
    required this.controller,
    required this.sending,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool sending;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            minLines: 1,
            maxLines: 5,
            maxLength: 4000,
            decoration: InputDecoration(
              labelText: l10n.supportReplyLabel,
              counterText: '',
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        IconButton.filled(
          tooltip: l10n.supportSend,
          icon: const Icon(Icons.send_rounded),
          onPressed: sending ? null : onSend,
        ),
      ],
    );
  }
}
