import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/brief/domain/brief_status_label.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Briefs en mode « sur mesure » à traiter par l'administrateur.
class AdminCuratedPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminCuratedPage> createState() => _AdminCuratedPageState();
}

class _AdminCuratedPageState extends ConsumerState<AdminCuratedPage> {
  BriefStatus? _status = BriefStatus.SUBMITTED;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final list = ref.watch(adminBriefsProvider(_status));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminCuratedTitle)),
      body: Column(
        children: [
          AdminFilterChips<BriefStatus?>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              (null, l10n.adminFilterAll),
              for (final s in const [
                BriefStatus.SUBMITTED,
                BriefStatus.MATCHED,
                BriefStatus.BOOKED,
              ])
                (s, briefStatusLabel(l10n, s)),
            ],
          ),
          Expanded(
            child: AdminPagedList<AdminBriefView>(
              value: list,
              onRetry: () => ref.invalidate(adminBriefsProvider(_status)),
              onLoadMore: () => unawaited(
                ref.read(adminBriefsProvider(_status).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminCuratedEmpty,
              emptyIcon: Icons.auto_awesome_outlined,
              itemBuilder: (context, b) {
                final status = b.status ?? BriefStatus.unknownDefaultOpenApi;
                return AdminCard(
                  title: (b.objective ?? '').isNotEmpty
                      ? b.objective!
                      : l10n.adminPaymentBooking(shortId(b.id)),
                  subtitle: b.location,
                  badge: StatusBadge(
                    label: briefStatusLabel(l10n, status),
                    tone: briefStatusTone(status),
                  ),
                  details: [
                    if (b.budgetTier != null)
                      budgetTierLabel(l10n, b.budgetTier!),
                    if (b.budgetAmount != null)
                      formatMoney(b.budgetAmount!, locale: locale),
                    if (b.timelineStart != null && b.timelineEnd != null)
                      l10n.availabilityRange(
                        shortDate(context, b.timelineStart!.toLocal()),
                        shortDate(context, b.timelineEnd!.toLocal()),
                      ),
                  ],
                  actions: [
                    if (b.id != null &&
                        (status == BriefStatus.SUBMITTED ||
                            status == BriefStatus.MATCHED))
                      AppButton(
                        label: l10n.adminCuratedCreate,
                        icon: Icons.group_add_outlined,
                        onPressed: () =>
                            context.push(AppRoutes.adminCuratedTeam(b.id!)),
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

class _Member {
  new({required this.creatorId, required this.name, required this.role});

  final String creatorId;
  final String name;
  CreativeRole role;
}

/// Équipe sur mesure d'un brief : nom, description, moodboard et membres
/// (créateurs validés, avec leur rôle).
class AdminCuratedTeamPage extends ConsumerStatefulWidget {
  const new({required this.briefId, super.key});

  final String briefId;

  @override
  ConsumerState<AdminCuratedTeamPage> createState() =>
      _AdminCuratedTeamPageState();
}

class _AdminCuratedTeamPageState extends ConsumerState<AdminCuratedTeamPage> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _moodboard = TextEditingController();
  final List<_Member> _members = [];
  String? _nameError;
  String? _membersError;
  bool _created = false;

  @override
  void initState() {
    super.initState();
    // Efface un échec resté d'une autre action.
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(adminActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _moodboard.dispose();
    super.dispose();
  }

  Future<void> _add() async {
    final picked = await showDialog<AdminCreatorView>(
      context: context,
      builder: (_) => const _CreatorPicker(),
    );
    final id = picked?.id;
    if (picked == null || id == null || !mounted) return;
    if (_members.any((m) => m.creatorId == id)) return;
    setState(() {
      _membersError = null;
      _members.add(
        _Member(
          creatorId: id,
          name: picked.displayName ?? picked.username ?? '',
          role: picked.primaryRole ?? CreativeRole.PHOTOGRAPHER,
        ),
      );
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim();
    setState(() {
      _nameError = name.isEmpty ? l10n.adminTeamNameRequired : null;
      _membersError = _members.isEmpty ? l10n.adminTeamNeedMembers : null;
    });
    if (name.isEmpty || _members.isEmpty) return;
    String? clean(TextEditingController c) {
      final t = c.text.trim();
      return t.isEmpty ? null : t;
    }

    final team = await ref
        .read(adminActionsProvider.notifier)
        .createCuratedTeam(
          widget.briefId,
          CuratedTeamRequest(
            name: name,
            description: clean(_description),
            moodboardUrl: clean(_moodboard),
            members: [
              for (final m in _members)
                MemberSelection(creatorId: m.creatorId, role: m.role),
            ],
          ),
        );
    if (team != null && mounted) setState(() => _created = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(adminActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminTeamTitle)),
      body: ListView(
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
                  AppTextField(
                    label: l10n.adminTeamName,
                    controller: _name,
                    errorText: _nameError,
                    enabled: !_created,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: l10n.adminTeamDescription,
                    controller: _description,
                    maxLines: 3,
                    enabled: !_created,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: l10n.adminTeamMoodboard,
                    controller: _moodboard,
                    keyboardType: TextInputType.url,
                    enabled: !_created,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(l10n.adminTeamMembers, style: context.text.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  if (_members.isEmpty)
                    Text(l10n.adminTeamNoMembers)
                  else
                    for (final m in _members)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      m.name,
                                      style: context.text.titleSmall,
                                    ),
                                    DropdownButton<CreativeRole>(
                                      value: m.role,
                                      isExpanded: true,
                                      onChanged: _created
                                          ? null
                                          : (r) => setState(
                                              () => m.role = r ?? m.role,
                                            ),
                                      items: [
                                        for (final r in selectableCreativeRoles)
                                          DropdownMenuItem(
                                            value: r,
                                            child: Text(
                                              creativeRoleLabel(l10n, r),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: l10n.adminTeamRemoveMember,
                                icon: const Icon(Icons.close),
                                onPressed: _created
                                    ? null
                                    : () => setState(() => _members.remove(m)),
                              ),
                            ],
                          ),
                        ),
                      ),
                  if (_membersError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: Text(
                        _membersError!,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.error,
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: l10n.adminTeamAddMember,
                    icon: Icons.person_add_alt_outlined,
                    variant: AppButtonVariant.secondary,
                    onPressed: _created ? null : () => unawaited(_add()),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  FailureBanner(failure: action.failure),
                  if (_created) ...[
                    SuccessBanner(message: l10n.adminTeamCreated),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: l10n.commonBack,
                      expand: true,
                      onPressed: () => context.pop(),
                    ),
                  ] else
                    AppButton(
                      label: l10n.adminTeamSave,
                      expand: true,
                      isLoading: action.isSubmitting,
                      onPressed: () => unawaited(_save()),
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

/// Liste des créateurs **validés** pour composer une équipe.
class _CreatorPicker extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(adminCreatorsProvider(VerificationStatus.VERIFIED));
    return AlertDialog(
      title: Text(l10n.adminTeamPickTitle),
      content: SizedBox(
        width: AppBreakpoints.contentMax,
        height: AppBreakpoints.contentMax,
        child: AsyncValueView<Paged<AdminCreatorView>>(
          value: list,
          onRetry: () => ref.invalidate(
            adminCreatorsProvider(VerificationStatus.VERIFIED),
          ),
          errorMessage: (e) => errorMessageOf(l10n, e),
          isEmpty: (page) => page.items.isEmpty,
          empty: EmptyView(
            icon: Icons.people_outline,
            message: l10n.adminTeamPickEmpty,
          ),
          data: (page) => ListView(
            children: [
              for (final c in page.items)
                ListTile(
                  title: Text(c.displayName ?? c.username ?? ''),
                  subtitle: Text(
                    creativeRoleLabel(
                      l10n,
                      c.primaryRole ?? CreativeRole.unknownDefaultOpenApi,
                    ),
                  ),
                  onTap: () => Navigator.of(context).pop(c),
                ),
              if (page.hasMore)
                Center(
                  child: AppButton(
                    label: l10n.brandHomeLoadMore,
                    variant: AppButtonVariant.text,
                    onPressed: () => unawaited(
                      ref
                          .read(
                            adminCreatorsProvider(VerificationStatus.VERIFIED)
                                .notifier,
                          )
                          .fetchMore(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
