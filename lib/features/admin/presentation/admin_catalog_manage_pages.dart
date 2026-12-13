import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/catalog/domain/catalog_labels.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Types de production : liste (actifs ou non), création, modification,
/// activation. Un type ne se supprime pas : on le désactive (il quitte le
/// catalogue, les briefs existants le gardent).
class AdminProductionTypesPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminCatalogTypesTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.adminTypeNew)),
        icon: const Icon(Icons.add),
        label: Text(l10n.adminTypeNew),
      ),
      body: AsyncValueView<List<ProductionTypeView>>(
        value: ref.watch(adminProductionTypesProvider),
        onRetry: () => ref.invalidate(adminProductionTypesProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.adminTypeEmpty,
          icon: Icons.category_outlined,
        ),
        data: (list) => ListView(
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
                    for (final t in list)
                      AdminCard(
                        title: t.name ?? '',
                        subtitle: t.category == null
                            ? null
                            : productionCategoryLabel(l10n, t.category!),
                        badge: (t.active ?? false)
                            ? null
                            : StatusBadge(
                                label: l10n.adminTypeInactive,
                                tone: StatusTone.neutral,
                              ),
                        details: [
                          if (t.complexity != null)
                            complexityLabel(l10n, t.complexity!),
                          if (t.campaign ?? false) l10n.adminTypeCampaign,
                          l10n.adminTypeSummary(
                            (t.bookingModes ?? const []).length,
                            (t.defaultRoles ?? const []).length,
                          ),
                        ],
                        actions: [
                          AppButton(
                            label: l10n.commonEdit,
                            icon: Icons.edit_outlined,
                            variant: AppButtonVariant.secondary,
                            onPressed: t.id == null
                                ? null
                                : () => unawaited(
                                    context.push(AppRoutes.adminType(t.id!)),
                                  ),
                          ),
                        ],
                      ),
                    const SizedBox(height: AppSpacing.xxl * 2),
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

/// Création ou modification d'un type ([typeId] renseigné).
class AdminProductionTypeFormPage extends ConsumerStatefulWidget {
  const new({this.typeId, super.key});

  final String? typeId;

  @override
  ConsumerState<AdminProductionTypeFormPage> createState() =>
      _AdminProductionTypeFormPageState();
}

class _AdminProductionTypeFormPageState
    extends ConsumerState<AdminProductionTypeFormPage> {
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
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.typeId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l10n.adminTypeEdit : l10n.adminTypeNew),
      ),
      body: editing
          ? AsyncValueView<List<ProductionTypeView>>(
              value: ref.watch(adminProductionTypesProvider),
              onRetry: () => ref.invalidate(adminProductionTypesProvider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (list) {
                final type = list
                    .where((t) => t.id == widget.typeId)
                    .firstOrNull;
                if (type == null) {
                  return EmptyView(
                    message: l10n.errorNotFound,
                    icon: Icons.search_off,
                  );
                }
                return _TypeForm(existing: type);
              },
            )
          : const _TypeForm(),
    );
  }
}

/// Ligne éditable d'une équipe (métier, obligatoire ou non, quantité).
class _RoleRow {
  new({this.role, this.required = true, int quantity = 1})
    : quantity = TextEditingController(text: '$quantity');

  CreativeRole? role;
  bool required;
  final TextEditingController quantity;
}

class _TypeForm extends ConsumerStatefulWidget {
  const new({this.existing});

  final ProductionTypeView? existing;

  @override
  ConsumerState<_TypeForm> createState() => _TypeFormState();
}

class _TypeFormState extends ConsumerState<_TypeForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _description = TextEditingController(
    text: widget.existing?.description,
  );
  late ProductionCategory _category =
      widget.existing?.category ?? ProductionCategory.PHOTO_PRODUCTION;
  late ProductionComplexity _complexity =
      widget.existing?.complexity ?? ProductionComplexity.STANDARD;
  late bool _active = widget.existing?.active ?? true;
  late final Set<BookingMode> _modes = {
    ...?widget.existing?.bookingModes,
    if (widget.existing == null) BookingMode.BUILD,
  };
  late final List<_RoleRow> _roles = [
    for (final r in widget.existing?.defaultRoles ?? const <DefaultRoleView>[])
      _RoleRow(
        role: r.role,
        required: r.required_ ?? true,
        quantity: r.quantity ?? 1,
      ),
  ];
  String? _rolesError;
  String? _modesError;

  bool get _isCampaign => widget.existing != null
      ? (widget.existing!.campaign ?? false)
      : _category == ProductionCategory.CAMPAIGN_PRODUCTION;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    for (final r in _roles) {
      r.quantity.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final valid = _formKey.currentState?.validate() ?? false;
    final modes = _isCampaign
        ? _modes.where((m) => m != BookingMode.BUILD).toSet()
        : _modes;
    final roles = [
      for (final r in _roles)
        if (r.role != null) r,
    ];
    setState(() {
      _modesError = modes.isEmpty ? l10n.adminTypeModesNeeded : null;
      _rolesError = roles.isEmpty
          ? l10n.adminTypeRolesNeeded
          : roles.every((r) => !r.required)
          ? l10n.adminTypeRolesNeedRequired
          : null;
    });
    if (!valid || _modesError != null || _rolesError != null) return;
    final body = ProductionTypeRequest(
      name: _name.text.trim(),
      category: _category,
      complexity: _complexity,
      description: _description.text.trim().isEmpty
          ? null
          : _description.text.trim(),
      active: _active,
      bookingModes: modes.toList(),
      defaultRoles: [
        for (final r in roles)
          DefaultRoleRequest(
            role: r.role!,
            required_: r.required,
            quantity: int.tryParse(r.quantity.text.trim()) ?? 1,
          ),
      ],
    );
    final ok = await ref
        .read(adminActionsProvider.notifier)
        .saveProductionType(body, id: widget.existing?.id);
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adminTypeSaved)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminTypes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(adminActionsProvider);
    final editing = widget.existing != null;
    // Une campagne reste une campagne (et inversement) : seules les catégories
    // du même genre sont proposées à la modification.
    final categories = [
      for (final c in ProductionCategory.values)
        if (c != ProductionCategory.unknownDefaultOpenApi &&
            (!editing ||
                (c == ProductionCategory.CAMPAIGN_PRODUCTION) == _isCampaign))
          c,
    ];
    final modes = [
      for (final m in BookingMode.values)
        if (m != BookingMode.unknownDefaultOpenApi &&
            !(_isCampaign && m == BookingMode.BUILD))
          m,
    ];
    return Form(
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
            title: l10n.adminTypeSectionIdentity,
            icon: Icons.category_outlined,
            children: [
              AppTextField(
                label: l10n.adminTypeName,
                controller: _name,
                maxLength: 100,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 100),
                ),
              ),
              DropdownButtonFormField<ProductionCategory>(
                initialValue: categories.contains(_category)
                    ? _category
                    : categories.first,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.adminTypeCategory),
                items: [
                  for (final c in categories)
                    DropdownMenuItem(
                      value: c,
                      child: Text(productionCategoryLabel(l10n, c)),
                    ),
                ],
                onChanged: (c) => setState(() {
                  _category = c ?? _category;
                  if (_isCampaign) _modes.remove(BookingMode.BUILD);
                }),
              ),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final c in const [
                    ProductionComplexity.SIMPLE,
                    ProductionComplexity.STANDARD,
                    ProductionComplexity.ADVANCED,
                  ])
                    ChoiceChip(
                      label: Text(complexityLabel(l10n, c)),
                      selected: _complexity == c,
                      onSelected: (_) => setState(() => _complexity = c),
                    ),
                ],
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.adminTypeDescription),
                controller: _description,
                maxLines: 3,
                maxLength: 2000,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.adminTypeActive),
                value: _active,
                onChanged: (v) => setState(() => _active = v),
              ),
            ],
          ),
          FormSection(
            title: l10n.adminTypeSectionBooking,
            icon: Icons.event_available_outlined,
            subtitle: _isCampaign ? l10n.adminTypeBookingHint : null,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final m in modes)
                    FilterChip(
                      label: Text(bookingModeLabel(l10n, m)),
                      selected: _modes.contains(m),
                      onSelected: (on) => setState(() {
                        if (on) {
                          _modes.add(m);
                        } else {
                          _modes.remove(m);
                        }
                      }),
                    ),
                ],
              ),
              if (_modesError != null)
                FailureBannerMessage(message: _modesError!),
            ],
          ),
          FormSection(
            title: l10n.adminTypeSectionRoles,
            icon: Icons.groups_outlined,
            children: [
              _RolesEditor(
                rows: _roles,
                showRequired: true,
                onChanged: () => setState(() {}),
              ),
              if (_rolesError != null)
                FailureBannerMessage(message: _rolesError!),
            ],
          ),
        ],
      ),
    );
  }
}

/// Éditeur de liste « métier + quantité (+ obligatoire) » partagé par les
/// types de production et les tailles de campagne.
class _RolesEditor extends StatelessWidget {
  const new({
    required this.rows,
    required this.showRequired,
    required this.onChanged,
  });

  final List<_RoleRow> rows;
  final bool showRequired;
  final VoidCallback onChanged;

  static const int _maxRows = 30;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, row) in rows.indexed)
          Padding(
            key: ObjectKey(row),
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Material(
              color: context.colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadii.md),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<CreativeRole>(
                      initialValue: row.role,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.adminTypeSectionRoles,
                      ),
                      items: [
                        for (final r in selectableCreativeRoles)
                          DropdownMenuItem(
                            value: r,
                            child: Text(creativeRoleLabel(l10n, r)),
                          ),
                      ],
                      onChanged: (r) {
                        row.role = r;
                        onChanged();
                      },
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      label: l10n.adminTypeRoleQuantity,
                      controller: row.quantity,
                      keyboardType: TextInputType.number,
                      validator: validatorFor(
                        l10n,
                        (v) => FormValidators.requiredInt(v, max: 50),
                      ),
                    ),
                    if (showRequired)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.adminTypeRoleRequired),
                        value: row.required,
                        onChanged: (v) {
                          row.required = v;
                          onChanged();
                        },
                      ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: IconButton(
                        tooltip: l10n.adminTypeRemoveRole,
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () {
                          rows.removeAt(i).quantity.dispose();
                          onChanged();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (rows.length < _maxRows)
          AppButton(
            label: l10n.adminTypeAddRole,
            icon: Icons.add,
            variant: AppButtonVariant.secondary,
            onPressed: () {
              rows.add(_RoleRow(required: showRequired && rows.isEmpty));
              onChanged();
            },
          ),
      ],
    );
  }
}

/// Tailles de campagne S, M et L : budget, volumes de livrables, équipe de départ.
class AdminCampaignSizesPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminCatalogSizesTitle)),
      body: AsyncValueView<List<CampaignSizeView>>(
        value: ref.watch(adminCampaignSizesProvider),
        onRetry: () => ref.invalidate(adminCampaignSizesProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.adminTypeEmpty,
          icon: Icons.straighten_outlined,
        ),
        data: (list) => ListView(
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
                    for (final s in list)
                      AdminCard(
                        title: l10n.adminSizeLine(s.size?.value ?? ''),
                        subtitle: formatMoneyRange(
                          s.minBudget,
                          s.maxBudget,
                          currency: s.currency,
                          locale: locale,
                        ),
                        details: [
                          l10n.adminSizePhotos(
                            s.minPhotos ?? 0,
                            s.maxPhotos ?? 0,
                          ),
                          l10n.adminSizeVideos(
                            s.minVideos ?? 0,
                            s.maxVideos ?? 0,
                          ),
                          for (final r in s.roles ?? const <SizeRoleView>[])
                            '${creativeRoleLabel(l10n, r.role ?? CreativeRole.unknownDefaultOpenApi)} × ${r.quantity ?? 1}',
                        ],
                        actions: [
                          AppButton(
                            label: l10n.commonEdit,
                            icon: Icons.edit_outlined,
                            variant: AppButtonVariant.secondary,
                            onPressed: s.id == null
                                ? null
                                : () => unawaited(
                                    context.push(AppRoutes.adminSize(s.id!)),
                                  ),
                          ),
                        ],
                      ),
                    const SizedBox(height: AppSpacing.xxl),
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

class AdminCampaignSizeFormPage extends ConsumerStatefulWidget {
  const new({required this.sizeId, super.key});

  final String sizeId;

  @override
  ConsumerState<AdminCampaignSizeFormPage> createState() =>
      _AdminCampaignSizeFormPageState();
}

class _AdminCampaignSizeFormPageState
    extends ConsumerState<AdminCampaignSizeFormPage> {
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
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminCatalogSizesTitle)),
      body: AsyncValueView<List<CampaignSizeView>>(
        value: ref.watch(adminCampaignSizesProvider),
        onRetry: () => ref.invalidate(adminCampaignSizesProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (list) {
          final size = list.where((s) => s.id == widget.sizeId).firstOrNull;
          if (size == null) {
            return EmptyView(
              message: l10n.errorNotFound,
              icon: Icons.search_off,
            );
          }
          return _SizeForm(size: size);
        },
      ),
    );
  }
}

class _SizeForm extends ConsumerStatefulWidget {
  const new({required this.size});

  final CampaignSizeView size;

  @override
  ConsumerState<_SizeForm> createState() => _SizeFormState();
}

class _SizeFormState extends ConsumerState<_SizeForm> {
  final _formKey = GlobalKey<FormState>();
  late final _minBudget = TextEditingController(
    text: moneyInputText(widget.size.minBudget),
  );
  late final _maxBudget = TextEditingController(
    text: moneyInputText(widget.size.maxBudget),
  );
  late final _minPhotos = TextEditingController(
    text: '${widget.size.minPhotos ?? 0}',
  );
  late final _maxPhotos = TextEditingController(
    text: '${widget.size.maxPhotos ?? 0}',
  );
  late final _minVideos = TextEditingController(
    text: '${widget.size.minVideos ?? 0}',
  );
  late final _maxVideos = TextEditingController(
    text: '${widget.size.maxVideos ?? 0}',
  );
  late final _description = TextEditingController(
    text: widget.size.description,
  );
  late String _currency = widget.size.currency ?? 'EUR';
  late final List<_RoleRow> _roles = [
    for (final r in widget.size.roles ?? const <SizeRoleView>[])
      _RoleRow(role: r.role, quantity: r.quantity ?? 1),
  ];
  String? _rangeError;
  String? _rolesError;

  @override
  void dispose() {
    for (final c in [
      _minBudget,
      _maxBudget,
      _minPhotos,
      _maxPhotos,
      _minVideos,
      _maxVideos,
      _description,
    ]) {
      c.dispose();
    }
    for (final r in _roles) {
      r.quantity.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final valid = _formKey.currentState?.validate() ?? false;
    final minBudget = FormValidators.parseMoney(_minBudget.text);
    final maxBudget = FormValidators.parseMoney(_maxBudget.text);
    int n(TextEditingController c) => int.tryParse(c.text.trim()) ?? 0;
    final roles = [
      for (final r in _roles)
        if (r.role != null) r,
    ];
    final inverted =
        (minBudget != null && maxBudget != null && minBudget > maxBudget) ||
        n(_minPhotos) > n(_maxPhotos) ||
        n(_minVideos) > n(_maxVideos);
    setState(() {
      _rangeError = inverted ? l10n.adminSizeInvalid : null;
      _rolesError = roles.isEmpty ? l10n.adminTypeRolesNeeded : null;
    });
    if (!valid ||
        inverted ||
        roles.isEmpty ||
        minBudget == null ||
        maxBudget == null) {
      return;
    }
    final ok = await ref
        .read(adminActionsProvider.notifier)
        .saveCampaignSize(
          widget.size.id!,
          CampaignSizeRequest(
            minBudget: minBudget,
            maxBudget: maxBudget,
            minPhotos: n(_minPhotos),
            maxPhotos: n(_maxPhotos),
            minVideos: n(_minVideos),
            maxVideos: n(_maxVideos),
            description: _description.text.trim().isEmpty
                ? null
                : _description.text.trim(),
            currency: _currency,
            roles: [
              for (final r in roles)
                SizeRoleRequest(
                  role: r.role!,
                  quantity: int.tryParse(r.quantity.text.trim()) ?? 1,
                ),
            ],
          ),
        );
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adminSizeSaved)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminSizes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(adminActionsProvider);
    return Form(
      key: _formKey,
      child: FormLayout(
        header: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Text(
            l10n.adminSizeEdit(widget.size.size?.value ?? ''),
            style: context.text.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_rangeError != null)
              FailureBannerMessage(message: _rangeError!),
            FailureBanner(failure: state.failure),
            const SizedBox(height: AppSpacing.sm),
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
            title: l10n.adminSizeSectionBudget,
            icon: Icons.payments_outlined,
            children: [
              AppTextField(
                label: l10n.adminSizeMinBudget,
                controller: _minBudget,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredMoney),
              ),
              AppTextField(
                label: l10n.adminSizeMaxBudget,
                controller: _maxBudget,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredMoney),
              ),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final c in const ['TND', 'EUR'])
                    ChoiceChip(
                      label: Text(c),
                      selected: _currency == c,
                      onSelected: (_) => setState(() => _currency = c),
                    ),
                ],
              ),
            ],
          ),
          FormSection(
            title: l10n.adminSizeSectionVolumes,
            icon: Icons.photo_library_outlined,
            children: [
              for (final (label, controller) in [
                (l10n.adminSizeMinPhotos, _minPhotos),
                (l10n.adminSizeMaxPhotos, _maxPhotos),
                (l10n.adminSizeMinVideos, _minVideos),
                (l10n.adminSizeMaxVideos, _maxVideos),
              ])
                AppTextField(
                  label: label,
                  controller: controller,
                  keyboardType: TextInputType.number,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredInt(v, min: 0, max: 10000),
                  ),
                ),
              AppTextField(
                label: l10n.fieldOptional(l10n.adminTypeDescription),
                controller: _description,
                maxLines: 3,
                maxLength: 2000,
              ),
            ],
          ),
          FormSection(
            title: l10n.adminSizeSectionTeam,
            icon: Icons.groups_outlined,
            children: [
              _RolesEditor(
                rows: _roles,
                showRequired: false,
                onChanged: () => setState(() {}),
              ),
              if (_rolesError != null)
                FailureBannerMessage(message: _rolesError!),
            ],
          ),
        ],
      ),
    );
  }
}
