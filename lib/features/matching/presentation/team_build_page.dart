import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/brief/application/brief_providers.dart';
import 'package:yougc/features/matching/application/proposals_controller.dart';
import 'package:yougc/features/matching/application/team_basket_controller.dart';
import 'package:yougc/features/matching/presentation/creator_search_page.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// « Construire mon équipe » (mode BUILD) : on cherche des créateurs, on les
/// ajoute au panier avec un rôle, et le **total et le reste du budget** sont
/// ceux du serveur, mis à jour à chaque modification.
class TeamBuildPage extends ConsumerWidget {
  const new({required this.briefId, super.key});

  final String briefId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final brief = ref.watch(briefDetailProvider(briefId));
    final basket = ref.watch(teamBasketProvider(briefId));

    ref.listen(proposalChoiceControllerProvider, (previous, next) {
      final bookingId = next.bookingId;
      if (bookingId != null && previous?.bookingId == null) {
        context.go(AppRoutes.brandBooking(bookingId));
      }
    });

    return Scaffold(
      appBar: AppBar(title: Text(l10n.buildTitle)),
      body: AsyncValueView<BriefView>(
        value: brief,
        onRetry: () => ref.invalidate(briefDetailProvider(briefId)),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (view) {
          // Un brief déjà réservé n'a plus de panier à construire.
          if (view.status == BriefStatus.BOOKED) {
            return EmptyView(
              title: l10n.proposalsAlreadyBooked,
              icon: Icons.check_circle_outline,
              actionLabel: l10n.commonBack,
              onAction: () => context.go(AppRoutes.brand),
            );
          }
          return LayoutBuilder(
            builder: (context, constraints) {
              final search = CreatorSearchPane(
                singleColumn: true,
                onOpen: (c) {
                  final id = c.id;
                  if (id != null) {
                    unawaited(context.push(AppRoutes.creatorPublic(id)));
                  }
                },
                actionBuilder: (context, creator) =>
                    _AddButton(briefId: briefId, creator: creator),
              );
              if (constraints.maxWidth >= AppBreakpoints.desktop) {
                return Row(
                  children: [
                    Expanded(flex: 3, child: search),
                    const VerticalDivider(width: 1),
                    SizedBox(
                      width: 400,
                      child: _BasketPanel(briefId: briefId, brief: view),
                    ),
                  ],
                );
              }
              // Mobile : la liste, et une barre qui ouvre le panier.
              return Column(
                children: [
                  Expanded(child: search),
                  _BasketBar(briefId: briefId, brief: view, basket: basket),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Rôles que ce créateur peut tenir (le principal d'abord).
List<CreativeRole> _rolesOf(CreatorSummaryView c) => [
  if (c.primaryRole != null &&
      c.primaryRole != CreativeRole.unknownDefaultOpenApi)
    c.primaryRole!,
  for (final r in c.secondaryRoles ?? const <CreativeRole>[])
    if (r != CreativeRole.unknownDefaultOpenApi && r != c.primaryRole) r,
];

class _AddButton extends ConsumerWidget {
  const new({required this.briefId, required this.creator});

  final String briefId;
  final CreatorSummaryView creator;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final basket = ref.watch(teamBasketProvider(briefId));
    final controller = ref.read(teamBasketProvider(briefId).notifier);
    final id = creator.id;
    final name = creator.displayName ?? '';
    final roles = _rolesOf(creator);
    if (id == null || roles.isEmpty) return const SizedBox.shrink();

    final inBasket = basket.entries.where((e) => e.creatorId == id).toList();
    if (inBasket.isNotEmpty) {
      final entry = inBasket.first;
      return Row(
        children: [
          Icon(Icons.check_circle, color: context.semantic.success),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              '${l10n.buildAdded} · ${creativeRoleLabel(l10n, entry.role)}',
            ),
          ),
          AppButton(
            label: l10n.buildRemove(name),
            variant: AppButtonVariant.text,
            onPressed: () => controller.remove(entry.creatorId, entry.role),
          ),
        ],
      );
    }

    final full = basket.entries.length >= TeamBasketController.maxMembers;
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: AppButton(
        label: l10n.buildAddNamed(name),
        icon: Icons.person_add_alt,
        variant: AppButtonVariant.secondary,
        onPressed: full
            ? null
            : () async {
                final role = roles.length == 1
                    ? roles.first
                    : await _pickRole(context, roles);
                if (role != null) {
                  controller.add(creatorId: id, role: role, displayName: name);
                }
              },
      ),
    );
  }

  Future<CreativeRole?> _pickRole(
    BuildContext context,
    List<CreativeRole> roles,
  ) {
    final l10n = AppLocalizations.of(context);
    return showModalBottomSheet<CreativeRole>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Text(l10n.buildRolePick, style: context.text.titleMedium),
            ),
            for (final r in roles)
              ListTile(
                title: Text(creativeRoleLabel(l10n, r)),
                onTap: () => Navigator.of(context).pop(r),
              ),
          ],
        ),
      ),
    );
  }
}

/// Barre du bas (mobile) : résumé du panier, ouvre le panneau complet.
class _BasketBar extends StatelessWidget {
  const new({required this.briefId, required this.brief, required this.basket});

  final String briefId;
  final BriefView brief;
  final BasketState basket;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final team = basket.server?.team;
    final total = team?.totalCost == null
        ? '—'
        : formatMoney(
            team!.totalCost!,
            currency: team.currency,
            locale: locale,
          );

    return Material(
      elevation: 8,
      color: context.colors.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.buildBasketSummary(basket.entries.length, total),
                  style: context.text.titleSmall,
                ),
              ),
              AppButton(
                label: l10n.buildOpenBasket,
                icon: Icons.shopping_basket_outlined,
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  showDragHandle: true,
                  useSafeArea: true,
                  builder: (_) => _BasketPanel(briefId: briefId, brief: brief),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BasketPanel extends ConsumerWidget {
  const new({required this.briefId, required this.brief});

  final String briefId;
  final BriefView brief;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final basket = ref.watch(teamBasketProvider(briefId));
    final controller = ref.read(teamBasketProvider(briefId).notifier);
    final choice = ref.watch(proposalChoiceControllerProvider);
    final server = basket.server;
    final team = server?.team;
    String money(num? v) => v == null
        ? '—'
        : formatMoney(
            v,
            currency: team?.currency ?? brief.currency,
            locale: locale,
          );

    return Material(
      color: Colors.transparent,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        shrinkWrap: true,
        children: [
          Semantics(
            header: true,
            child: Text(l10n.buildBasket, style: context.text.titleLarge),
          ),
          const SizedBox(height: AppSpacing.md),
          if (!basket.isLoaded)
            const Center(child: CircularProgressIndicator())
          else if (basket.entries.isEmpty)
            Text(l10n.buildBasketEmpty)
          else
            for (final e in basket.entries)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.displayName),
                subtitle: Text(creativeRoleLabel(l10n, e.role)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(e.rate == null ? '…' : money(e.rate)),
                    IconButton(
                      tooltip: l10n.buildRemove(e.displayName),
                      icon: const Icon(Icons.close),
                      onPressed: () => controller.remove(e.creatorId, e.role),
                    ),
                  ],
                ),
              ),
          if (basket.entries.length >= TeamBasketController.maxMembers)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Text(l10n.buildFull),
            ),
          const Divider(),
          _Figure(
            label: l10n.buildBudget,
            value: money(server?.briefBudget ?? brief.budgetAmount),
          ),
          _Figure(
            label: l10n.buildTotal,
            value: basket.entries.isEmpty
                ? money(null)
                : money(team?.totalCost),
            emphasized: true,
          ),
          _Figure(
            label: l10n.buildRemaining,
            value: basket.entries.isEmpty
                ? money(null)
                : money(server?.remaining),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (basket.isSyncing)
            Semantics(
              liveRegion: true,
              child: Row(
                children: [
                  const SizedBox(
                    width: AppSpacing.lg,
                    height: AppSpacing.lg,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(l10n.buildSyncing),
                ],
              ),
            )
          else if (server != null && basket.entries.isNotEmpty)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: server.withinBudget == true
                  ? StatusBadge(
                      label: l10n.buildWithin,
                      tone: StatusTone.positive,
                    )
                  : StatusBadge(
                      label: l10n.buildOver,
                      tone: StatusTone.critical,
                    ),
            ),
          if (basket.failure != null) ...[
            const SizedBox(height: AppSpacing.md),
            FailureBanner(failure: basket.failure),
          ],
          if (choice.failure != null) ...[
            const SizedBox(height: AppSpacing.md),
            FailureBanner(failure: choice.failure),
          ],
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: l10n.buildValidate,
            expand: true,
            isLoading: choice.isSubmitting,
            onPressed: basket.canValidate
                ? () => unawaited(_validate(context, ref, team!, money))
                : null,
          ),
        ],
      ),
    );
  }

  Future<void> _validate(
    BuildContext context,
    WidgetRef ref,
    TeamView team,
    String Function(num?) money,
  ) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.proposalConfirmTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.proposalConfirmTotal(money(team.totalCost)),
              style: context.text.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.proposalConfirmBody),
          ],
        ),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          AppButton(
            label: l10n.proposalConfirm,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
    final teamId = team.id;
    if (ok == true && teamId != null) {
      await ref
          .read(proposalChoiceControllerProvider.notifier)
          .chooseTeam(briefId: briefId, teamId: teamId);
    }
  }
}

class _Figure extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final style = emphasized
        ? context.text.titleMedium
        : context.text.bodyLarge;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}
