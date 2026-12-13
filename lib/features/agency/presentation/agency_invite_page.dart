import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/agency/application/agency_actions.dart';
import 'package:yougc/features/agency/presentation/agency_widgets.dart';
import 'package:yougc/features/matching/presentation/creator_search_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Inviter un créateur dans l'agence (`/creator/agency/invite`) : la recherche
/// de créateurs habituelle, avec « Inviter » sous chaque carte.
class AgencyInvitePage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AgencyInvitePage> createState() => _AgencyInvitePageState();
}

class _AgencyInvitePageState extends ConsumerState<AgencyInvitePage>
    with ResetAgencyActions {
  Future<void> _invite(String creatorId) async {
    final messenger = ScaffoldMessenger.of(context);
    final text = AppLocalizations.of(context).agencyInviteSent;
    if (await ref.read(agencyActionsProvider.notifier).invite(creatorId)) {
      messenger.showSnackBar(SnackBar(content: Text(text)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(agencyActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.agencyInviteTitle)),
      body: Column(
        children: [
          if (state.failure != null)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: FailureBanner(failure: state.failure),
            ),
          Expanded(
            child: CreatorSearchPane(
              singleColumn: true,
              onOpen: (creator) {
                final id = creator.id;
                if (id != null) {
                  unawaited(context.push(AppRoutes.creatorPublic(id)));
                }
              },
              actionBuilder: (context, creator) {
                final id = creator.id;
                return AppButton(
                  label: l10n.agencyInviteAction,
                  variant: AppButtonVariant.secondary,
                  onPressed: id == null || state.isSubmitting
                      ? null
                      : () => unawaited(_invite(id)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
