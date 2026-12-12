import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/chat/presentation/chat_list_page.dart'
    show messageTime;
import 'package:yougc/features/support/application/support_providers.dart';
import 'package:yougc/features/support/presentation/support_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// File de l'équipe : les demandes en attente de réponse d'abord (les plus
/// anciennes en tête), filtrables par état. Un ticket s'ouvre dans le fil
/// commun (`/support/tickets/:id`) où l'équipe répond ou ferme.
class AdminSupportPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminSupportPage> createState() => _AdminSupportPageState();
}

class _AdminSupportPageState extends ConsumerState<AdminSupportPage> {
  SupportStatus? _status = SupportStatus.OPEN;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = adminSupportTicketsProvider(_status);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminSupportTitle)),
      body: Column(
        children: [
          AdminFilterChips<SupportStatus?>(
            options: [
              (SupportStatus.OPEN, l10n.supportStatusOpen),
              (SupportStatus.ANSWERED, l10n.supportStatusAnswered),
              (SupportStatus.CLOSED, l10n.supportStatusClosed),
              (null, l10n.contentCategoryAll),
            ],
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
          ),
          Expanded(
            child: AdminPagedList<SupportTicketSummary>(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              onLoadMore: () =>
                  unawaited(ref.read(provider.notifier).fetchMore()),
              emptyMessage: l10n.adminSupportEmpty,
              emptyIcon: Icons.support_agent_outlined,
              itemBuilder: (context, t) {
                final id = t.id;
                final last = t.lastMessageAt;
                return AdminCard(
                  title: t.subject ?? '',
                  subtitle: t.requesterEmail,
                  badge: StatusBadge(
                    label: supportStatusLabel(l10n, t.status),
                    tone: supportStatusTone(t.status),
                  ),
                  details: [
                    supportCategoryLabel(l10n, t.category),
                    if (last != null) messageTime(context, last),
                  ],
                  actions: [
                    AppButton(
                      label: l10n.supportOpenHelp,
                      icon: Icons.open_in_new_rounded,
                      variant: AppButtonVariant.secondary,
                      onPressed: id == null
                          ? null
                          : () => unawaited(
                              context.push(AppRoutes.supportTicket(id)),
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
