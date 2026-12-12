import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/chat/presentation/chat_list_page.dart'
    show messageTime;
import 'package:yougc/features/support/application/support_providers.dart';
import 'package:yougc/features/support/presentation/support_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mes demandes d'aide : liste, ouverture d'une nouvelle demande, accès à
/// l'aide (FAQ) pour qui n'a pas besoin d'écrire.
class SupportPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = mySupportTicketsProvider;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.supportMyTickets)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.supportNew)),
        icon: const Icon(Icons.edit_outlined),
        label: Text(l10n.supportNew),
      ),
      body: PagedListView<SupportTicketSummary>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        onLoadMore: () => unawaited(ref.read(provider.notifier).fetchMore()),
        emptyIcon: Icons.support_agent_outlined,
        emptyTitle: l10n.supportEmpty,
        emptyMessage: l10n.supportEmptyHint,
        emptyActionLabel: l10n.supportOpenHelp,
        onEmptyAction: () => unawaited(context.push(AppRoutes.help)),
        itemBuilder: (context, ticket, index) =>
            _TicketCard(ticket: ticket, index: index),
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  const new({required this.ticket, required this.index});

  final SupportTicketSummary ticket;
  final int index;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = ticket.id;
    final last = ticket.lastMessageAt;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: id == null
              ? null
              : () => unawaited(context.push(AppRoutes.supportTicket(id))),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ticket.subject ?? '', style: context.text.titleMedium),
                const SizedBox(height: AppSpacing.sm),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: StatusBadge(
                    label: supportStatusLabel(l10n, ticket.status),
                    tone: supportStatusTone(ticket.status),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  [
                    supportCategoryLabel(l10n, ticket.category),
                    if (last != null) messageTime(context, last),
                  ].join(' · '),
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
