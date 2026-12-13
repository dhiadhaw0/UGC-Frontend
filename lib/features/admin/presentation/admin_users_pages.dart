import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Comptes : recherche (texte libre + type + état), puis détail, suspension et
/// réactivation. Le serveur décide de ce que le rôle de l'administrateur permet.
class AdminUsersPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends ConsumerState<AdminUsersPage> {
  final _text = TextEditingController();
  Timer? _debounce;
  String _query = '';
  UserType? _type;
  AccountStatus? _status;

  @override
  void dispose() {
    _debounce?.cancel();
    _text.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _query = value.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final search = UserSearch(query: _query, type: _type, status: _status);
    final list = ref.watch(adminUsersProvider(search));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminUsersTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              0,
            ),
            child: AppTextField(
              label: l10n.adminUsersSearch,
              controller: _text,
              onChanged: _onChanged,
              onSubmitted: (v) {
                _debounce?.cancel();
                setState(() => _query = v.trim());
              },
              textInputAction: TextInputAction.search,
              suffixIcon: const Icon(Icons.search),
            ),
          ),
          AdminFilterChips<UserType?>(
            selected: _type,
            onSelected: (t) => setState(() => _type = t),
            options: [
              (null, l10n.adminUsersFilterAll),
              (UserType.BRAND, l10n.userTypeBrand),
              (UserType.CREATOR, l10n.userTypeCreator),
              (UserType.ADMIN, l10n.userTypeAdmin),
            ],
          ),
          AdminFilterChips<AccountStatus?>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              (null, l10n.adminUsersFilterAll),
              (AccountStatus.ACTIVE, l10n.adminUserStatusActive),
              (AccountStatus.SUSPENDED, l10n.adminUserStatusSuspended),
              (AccountStatus.DELETED, l10n.adminUserStatusDeleted),
            ],
          ),
          Expanded(
            child: AdminPagedList<AdminUserRow>(
              value: list,
              onRetry: () => ref.invalidate(adminUsersProvider(search)),
              onLoadMore: () => unawaited(
                ref.read(adminUsersProvider(search).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminUsersEmpty,
              emptyIcon: Icons.person_search_outlined,
              itemBuilder: (context, u) => _UserCard(user: u),
            ),
          ),
        ],
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  const new({required this.user});

  final AdminUserRow user;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = user.status ?? AccountStatus.unknownDefaultOpenApi;
    final id = user.id;
    return AdminCard(
      title: user.displayName ?? user.email ?? '',
      subtitle: user.email,
      badge: StatusBadge(
        label: accountStatusLabel(l10n, status),
        tone: accountStatusTone(status),
      ),
      details: [
        if (user.userType != null) userTypeLabel(l10n, user.userType!),
        if (user.adminRole != null) adminRoleLabel(l10n, user.adminRole!),
        if (user.emailVerified ?? false)
          l10n.adminUserEmailVerified
        else
          l10n.adminUserEmailNotVerified,
      ],
      actions: [
        AppButton(
          label: l10n.commonOpen,
          icon: Icons.open_in_new,
          variant: AppButtonVariant.secondary,
          onPressed: id == null
              ? null
              : () => unawaited(context.push(AppRoutes.adminUser(id))),
        ),
      ],
    );
  }
}

/// Détail d'un compte : identité, état, historique des changements d'état,
/// suspension / réactivation (motif) et, pour un administrateur, son rôle.
class AdminUserDetailPage extends ConsumerStatefulWidget {
  const new({required this.userId, super.key});

  final String userId;

  @override
  ConsumerState<AdminUserDetailPage> createState() =>
      _AdminUserDetailPageState();
}

class _AdminUserDetailPageState extends ConsumerState<AdminUserDetailPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(adminActionsProvider.notifier).reset();
      }),
    );
  }

  Future<void> _suspend(AdminUserDetail u) async {
    final l10n = AppLocalizations.of(context);
    final reason = await showReasonDialog(
      context,
      title: l10n.adminUserSuspendTitle,
      body: l10n.adminUserSuspendBody,
      label: l10n.adminUserSuspendReason,
      confirmLabel: l10n.adminUserSuspend,
      requiredMessage: l10n.adminReasonRequired,
      destructive: true,
    );
    if (reason == null || u.id == null) return;
    await ref.read(adminActionsProvider.notifier).suspendUser(u.id!, reason);
  }

  Future<void> _reactivate(AdminUserDetail u) async {
    final l10n = AppLocalizations.of(context);
    final note = await showReasonDialog(
      context,
      title: l10n.adminUserReactivateTitle,
      body: l10n.adminUserReactivateBody,
      label: l10n.adminUserReactivateReason,
      confirmLabel: l10n.adminUserReactivate,
    );
    if (note == null || u.id == null) return;
    await ref
        .read(adminActionsProvider.notifier)
        .reactivateUser(u.id!, reason: note.isEmpty ? null : note);
  }

  Future<void> _changeRole(AdminUserDetail u) async {
    final role = await showAdminRoleDialog(
      context,
      current: u.adminRole ?? AdminRole.SUPER,
    );
    if (role == null || role == u.adminRole || u.id == null) return;
    await ref.read(adminActionsProvider.notifier).changeAdminRole(u.id!, role);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(adminActionsProvider);
    final selfId = ref.watch(adminSelfProvider).value?.userId;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminUserDetailTitle)),
      body: AsyncValueView<AdminUserDetail>(
        value: ref.watch(adminUserDetailProvider(widget.userId)),
        onRetry: () => ref.invalidate(adminUserDetailProvider(widget.userId)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (u) {
          final status = u.status ?? AccountStatus.unknownDefaultOpenApi;
          final isSelf = selfId != null && selfId == u.id;
          final busy = action.isSubmitting;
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
                      _Identity(user: u, status: status),
                      const SizedBox(height: AppSpacing.lg),
                      FailureBanner(failure: action.failure),
                      if (action.failure != null)
                        const SizedBox(height: AppSpacing.md),
                      if (!isSelf && status == AccountStatus.ACTIVE)
                        AppButton(
                          label: l10n.adminUserSuspend,
                          icon: Icons.block,
                          variant: AppButtonVariant.destructive,
                          onPressed: busy ? null : () => unawaited(_suspend(u)),
                        ),
                      if (!isSelf && status == AccountStatus.SUSPENDED)
                        AppButton(
                          label: l10n.adminUserReactivate,
                          icon: Icons.lock_open_outlined,
                          onPressed: busy
                              ? null
                              : () => unawaited(_reactivate(u)),
                        ),
                      if (!isSelf &&
                          u.userType == UserType.ADMIN &&
                          status == AccountStatus.ACTIVE) ...[
                        const SizedBox(height: AppSpacing.sm),
                        AppButton(
                          label: l10n.adminUserChangeRole,
                          icon: Icons.admin_panel_settings_outlined,
                          variant: AppButtonVariant.secondary,
                          onPressed: busy
                              ? null
                              : () => unawaited(_changeRole(u)),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        l10n.adminUserHistory,
                        style: context.text.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if ((u.history ?? const []).isEmpty)
                        Text(l10n.adminUserHistoryEmpty)
                      else
                        for (final h in u.history!) _HistoryTile(entry: h),
                      const SizedBox(height: AppSpacing.xxl * 2),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Identity extends StatelessWidget {
  const new({required this.user, required this.status});

  final AdminUserDetail user;
  final AccountStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String date(DateTime? d) => d == null
        ? l10n.adminUserNeverLoggedIn
        : shortDate(context, d.toLocal());
    final name = [
      user.firstName,
      user.lastName,
    ].whereType<String>().where((s) => s.isNotEmpty).join(' ');
    final rows = <(String, String)>[
      (l10n.adminUserFieldEmail, user.email ?? ''),
      if (user.userType != null)
        (l10n.adminUserFieldType, userTypeLabel(l10n, user.userType!)),
      if (name.isNotEmpty) (l10n.adminUserFieldName, name),
      if ((user.phone ?? '').isNotEmpty)
        (l10n.adminUserFieldPhone, user.phone!),
      (
        l10n.adminUserFieldCreated,
        user.createdAt == null
            ? ''
            : shortDate(context, user.createdAt!.toLocal()),
      ),
      (l10n.adminUserFieldLastLogin, date(user.lastLoginAt)),
      if (user.verificationStatus != null)
        (
          l10n.adminUserFieldVerification,
          verificationLabel(l10n, user.verificationStatus!),
        ),
      if (user.adminRole != null)
        (l10n.adminUserFieldRole, adminRoleLabel(l10n, user.adminRole!)),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              user.displayName ?? user.email ?? '',
              style: context.text.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: StatusBadge(
                label: accountStatusLabel(l10n, status),
                tone: accountStatusTone(status),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            for (final (label, value) in rows)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: context.text.labelMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                    SelectableText(value, style: context.text.bodyMedium),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const new({required this.entry});

  final UserStatusEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final from = entry.fromStatus ?? AccountStatus.unknownDefaultOpenApi;
    final to = entry.toStatus ?? AccountStatus.unknownDefaultOpenApi;
    final when = entry.createdAt == null
        ? ''
        : shortDate(context, entry.createdAt!.toLocal());
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.adminUserHistoryLine(
                accountStatusLabel(l10n, from),
                accountStatusLabel(l10n, to),
              ),
              style: context.text.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            if ((entry.reason ?? '').isNotEmpty) Text(entry.reason!),
            Text(
              l10n.adminUserHistoryBy(entry.actorEmail ?? '', when),
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Choix du rôle d'un administrateur. `null` : annulé.
Future<AdminRole?> showAdminRoleDialog(
  BuildContext context, {
  required AdminRole current,
}) => showDialog<AdminRole>(
  context: context,
  builder: (_) => _RoleDialog(current: current),
);

class _RoleDialog extends StatefulWidget {
  const new({required this.current});

  final AdminRole current;

  @override
  State<_RoleDialog> createState() => _RoleDialogState();
}

class _RoleDialogState extends State<_RoleDialog> {
  late AdminRole _role = widget.current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.adminUserChangeRoleTitle),
      content: SingleChildScrollView(
        child: AdminRolePicker(
          value: _role,
          onChanged: (r) => setState(() => _role = r),
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.commonSave,
          onPressed: () => Navigator.of(context).pop(_role),
        ),
      ],
    );
  }
}

/// Puces de rôle + description du rôle choisi.
class AdminRolePicker extends StatelessWidget {
  const new({required this.value, required this.onChanged, super.key});

  final AdminRole value;
  final ValueChanged<AdminRole> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final r in assignableAdminRoles)
              ChoiceChip(
                label: Text(adminRoleLabel(l10n, r)),
                selected: value == r,
                onSelected: (_) => onChanged(r),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(adminRoleDescription(l10n, value), style: context.text.bodySmall),
      ],
    );
  }
}

/// Équipe d'administration : les comptes administrateurs, leur rôle, et la
/// création d'un nouvel administrateur (rubrique réservée au super
/// administrateur : le serveur refuse les autres).
class AdminTeamPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    const search = UserSearch(type: UserType.ADMIN);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminTeamTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.adminTeamNew)),
        icon: const Icon(Icons.person_add_alt_1_outlined),
        label: Text(l10n.adminTeamNew),
      ),
      body: AdminPagedList<AdminUserRow>(
        value: ref.watch(adminUsersProvider(search)),
        onRetry: () => ref.invalidate(adminUsersProvider(search)),
        onLoadMore: () => unawaited(
          ref.read(adminUsersProvider(search).notifier).fetchMore(),
        ),
        emptyMessage: l10n.adminTeamEmpty,
        emptyIcon: Icons.admin_panel_settings_outlined,
        itemBuilder: (context, u) => _UserCard(user: u),
      ),
    );
  }
}

/// Création d'un administrateur avec son rôle.
class AdminTeamFormPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminTeamFormPage> createState() => _AdminTeamFormPageState();
}

class _AdminTeamFormPageState extends ConsumerState<AdminTeamFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _password = TextEditingController();
  AdminRole _role = AdminRole.SUPPORT;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(adminActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _first.dispose();
    _last.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    String? orNull(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    final ok = await ref
        .read(adminActionsProvider.notifier)
        .createAdministrator(
          CreateAdministratorRequest(
            email: _email.text.trim(),
            password: _password.text,
            firstName: orNull(_first),
            lastName: orNull(_last),
            role: _role,
          ),
        );
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adminUserUpdated)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminTeam);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(adminActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminTeamNew)),
      body: Form(
        key: _formKey,
        child: FormLayout(
          footer: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FailureBanner(failure: state.failure),
              if (state.failure != null) const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: l10n.commonSave,
                expand: true,
                isLoading: state.isSubmitting,
                onPressed: () => unawaited(_save()),
              ),
            ],
          ),
          children: [
            FormSection(
              title: l10n.adminTeamSectionIdentity,
              icon: Icons.badge_outlined,
              children: [
                AppTextField(
                  label: l10n.fieldEmail,
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  validator: validatorFor(l10n, FormValidators.email),
                ),
                AppTextField(
                  label: l10n.fieldOptional(l10n.fieldFirstName),
                  controller: _first,
                  validator: validatorFor(l10n, FormValidators.optionalText),
                ),
                AppTextField(
                  label: l10n.fieldOptional(l10n.fieldLastName),
                  controller: _last,
                  validator: validatorFor(l10n, FormValidators.optionalText),
                ),
                AppTextField(
                  label: l10n.fieldPassword,
                  controller: _password,
                  obscureText: true,
                  helperText: l10n.adminTeamPasswordHint,
                  validator: validatorFor(l10n, FormValidators.newPassword),
                ),
              ],
            ),
            FormSection(
              title: l10n.adminTeamSectionAccess,
              icon: Icons.admin_panel_settings_outlined,
              children: [
                AdminRolePicker(
                  value: _role,
                  onChanged: (r) => setState(() => _role = r),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
