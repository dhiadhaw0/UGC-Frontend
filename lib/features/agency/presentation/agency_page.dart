import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/agency/application/agency_actions.dart';
import 'package:yougc/features/agency/application/agency_providers.dart';
import 'package:yougc/features/agency/domain/agency_format.dart';
import 'package:yougc/features/agency/presentation/agency_widgets.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Mon agence (`/creator/agency`) : sans agence, on en crée une ou on répond à
/// une invitation ; avec une agence, on voit ses membres et leurs parts.
/// Seul le propriétaire modifie ; un membre peut partir.
class AgencyPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.agencyTitle)),
      body: AsyncValueView<AgencyView?>(
        value: ref.watch(myAgencyProvider),
        onRetry: () => ref.invalidate(myAgencyProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (agency) =>
            agency == null ? const _NoAgency() : _AgencyHome(agency: agency),
      ),
    );
  }
}

// ---------------------------------------------------------------- sans agence

class _NoAgency extends ConsumerStatefulWidget {
  const new();

  @override
  ConsumerState<_NoAgency> createState() => _NoAgencyState();
}

class _NoAgencyState extends ConsumerState<_NoAgency> with ResetAgencyActions {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final text = _description.text.trim();
    final ok = await ref
        .read(agencyActionsProvider.notifier)
        .create(
          name: _name.text.trim(),
          description: text.isEmpty ? null : text,
        );
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).agencyCreated)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(agencyActionsProvider);
    final failure = state.failure;
    return ListView(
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
                Text(l10n.agencyNoneTitle, style: context.text.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                Text(l10n.agencyNoneBody, style: context.text.bodyMedium),
                const SizedBox(height: AppSpacing.lg),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppTextField(
                        label: l10n.agencyFieldName,
                        controller: _name,
                        maxLength: 120,
                        textInputAction: TextInputAction.next,
                        validator: validatorFor(
                          l10n,
                          (v) => FormValidators.requiredText(v, maxLength: 120),
                        ),
                        errorText: serverFieldError(l10n, failure, 'name'),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppTextField(
                        label: l10n.fieldOptional(l10n.agencyFieldDescription),
                        controller: _description,
                        maxLines: 4,
                        maxLength: 2000,
                        keyboardType: TextInputType.multiline,
                        validator: validatorFor(
                          l10n,
                          (v) =>
                              FormValidators.optionalText(v, maxLength: 2000),
                        ),
                        errorText: serverFieldError(
                          l10n,
                          failure,
                          'description',
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      FailureBanner(failure: failure),
                      if (failure != null)
                        const SizedBox(height: AppSpacing.md),
                      AppButton(
                        label: l10n.agencyCreate,
                        isLoading: state.isSubmitting,
                        expand: true,
                        onPressed: () => unawaited(_create()),
                      ),
                    ],
                  ),
                ),
                MarketSectionTitle(l10n.agencyInvitationsTitle),
                InlineAsyncView<List<AgencyInvitationView>>(
                  value: ref.watch(agencyInvitationsProvider),
                  onRetry: () => ref.invalidate(agencyInvitationsProvider),
                  errorMessage: (e) => errorMessageOf(l10n, e),
                  isEmpty: (list) => list.isEmpty,
                  emptyMessage: l10n.agencyInvitationsEmpty,
                  data: (list) => Column(
                    children: [
                      for (final (i, invite) in list.indexed)
                        _InvitationCard(index: i, invitation: invite),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InvitationCard extends ConsumerWidget {
  const new({required this.index, required this.invitation});

  final int index;
  final AgencyInvitationView invitation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(agencyActionsProvider);
    final id = invitation.id ?? '';
    final actions = ref.read(agencyActionsProvider.notifier);
    return MarketCard(
      index: index,
      title: invitation.agencyName ?? '',
      subtitle: l10n.agencyInvitationBy(invitation.owner?.displayName ?? ''),
      actions: [
        AppButton(
          label: l10n.agencyAccept,
          isLoading: state.isSubmitting,
          onPressed: () => unawaited(_accept(context, actions, l10n, id)),
        ),
        AppButton(
          label: l10n.agencyDecline,
          variant: AppButtonVariant.secondary,
          onPressed: state.isSubmitting
              ? null
              : () => unawaited(actions.decline(id)),
        ),
      ],
    );
  }

  Future<void> _accept(
    BuildContext context,
    AgencyActions actions,
    AppLocalizations l10n,
    String id,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    if (await actions.accept(id)) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.agencyJoined)));
    }
  }
}

// ---------------------------------------------------------------- avec agence

class _AgencyHome extends ConsumerWidget {
  const new({required this.agency});

  final AgencyView agency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final state = ref.watch(agencyActionsProvider);
    final owner = agency.ownedByMe ?? false;
    final members = agency.members ?? const <AgencyMemberView>[];
    AgencyMemberView? manager;
    for (final m in members) {
      if (m.accountManager ?? false) manager = m;
    }

    Future<void> leave() async {
      final ok = await showConfirmDialog(
        context,
        title: l10n.agencyLeaveConfirmTitle,
        body: l10n.agencyLeaveConfirmBody,
        confirmLabel: l10n.agencyLeave,
        destructive: true,
      );
      if (!ok || !context.mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      if (await ref.read(agencyActionsProvider.notifier).leave()) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.agencyLeft)));
      }
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(myAgencyProvider);
        await ref.read(myAgencyProvider.future);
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
                  ProfileHeader(
                    name: agency.name ?? '',
                    subtitle: agency.description,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.agencyYourShare(
                      formatShare(agency.myShareBps ?? 0, locale: locale),
                    ),
                    style: context.text.titleMedium,
                  ),
                  if (manager != null)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: Text(
                        l10n.agencyManagerLabel(memberName(manager)),
                        style: context.text.bodyMedium,
                      ),
                    ),
                  const SizedBox(height: AppSpacing.md),
                  if (owner) ...[
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        AppButton(
                          label: l10n.agencyInviteMember,
                          onPressed: () => unawaited(
                            context.push(AppRoutes.creatorAgencyInvite),
                          ),
                        ),
                        AppButton(
                          label: l10n.agencySharesEdit,
                          variant: AppButtonVariant.secondary,
                          onPressed: () => unawaited(
                            context.push(AppRoutes.creatorAgencyShares),
                          ),
                        ),
                        AppButton(
                          label: l10n.agencyEditProfile,
                          variant: AppButtonVariant.secondary,
                          onPressed: () => unawaited(
                            context.push(AppRoutes.creatorAgencyEdit),
                          ),
                        ),
                      ],
                    ),
                  ] else
                    Text(
                      l10n.agencyOwnerOnlyHint,
                      style: context.text.bodySmall,
                    ),
                  MarketSectionTitle(l10n.agencyMembersTitle),
                  for (final (i, m) in members.indexed)
                    _MemberCard(index: i, member: m, canManage: owner),
                  FailureBanner(failure: state.failure),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: l10n.agencyPayoutsLink,
                    variant: AppButtonVariant.secondary,
                    expand: true,
                    onPressed: () =>
                        unawaited(context.push(AppRoutes.creatorAgencyPayouts)),
                  ),
                  if (!owner) ...[
                    const SizedBox(height: AppSpacing.sm),
                    AppButton(
                      label: l10n.agencyLeave,
                      variant: AppButtonVariant.secondary,
                      expand: true,
                      isLoading: state.isSubmitting,
                      onPressed: () => unawaited(leave()),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberCard extends ConsumerWidget {
  const new({
    required this.index,
    required this.member,
    required this.canManage,
  });

  final int index;
  final AgencyMemberView member;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final state = ref.watch(agencyActionsProvider);
    final invited = member.status == AgencyMemberStatus.INVITED;
    final isOwner = member.owner ?? false;
    final creatorId = member.creator?.id;

    StatusBadge? badge;
    if (isOwner) {
      badge = StatusBadge(
        label: l10n.agencyOwnerBadge,
        tone: StatusTone.accent,
      );
    } else if (member.accountManager ?? false) {
      badge = StatusBadge(
        label: l10n.agencyManagerBadge,
        tone: StatusTone.info,
      );
    } else if (invited) {
      badge = StatusBadge(
        label: l10n.agencyInvitedBadge,
        tone: StatusTone.attention,
      );
    }

    Future<void> remove() async {
      if (creatorId == null) return;
      final actions = ref.read(agencyActionsProvider.notifier);
      if (invited) {
        await actions.remove(creatorId);
        return;
      }
      final ok = await showConfirmDialog(
        context,
        title: l10n.agencyRemoveConfirmTitle,
        body: l10n.agencyRemoveConfirmBody,
        confirmLabel: l10n.agencyRemoveMember,
        destructive: true,
      );
      if (ok) await actions.remove(creatorId);
    }

    return MarketCard(
      index: index,
      title: memberName(member),
      badge: badge,
      details: [
        if (!invited)
          l10n.agencyMemberShare(
            formatShare(member.shareBps ?? 0, locale: locale),
          ),
      ],
      actions: [
        if (canManage && !isOwner)
          AppButton(
            label: invited ? l10n.agencyCancelInvite : l10n.agencyRemoveMember,
            variant: AppButtonVariant.secondary,
            onPressed: state.isSubmitting ? null : () => unawaited(remove()),
          ),
      ],
    );
  }
}
