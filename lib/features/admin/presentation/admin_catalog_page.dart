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
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

const List<BudgetTier> _tiers = [
  BudgetTier.BUDGET_FRIENDLY,
  BudgetTier.STANDARD,
  BudgetTier.PREMIUM,
];

/// Fourchettes de tarifs par rôle et par palier de budget : lues sur
/// `GET /rate-ranges`, écrites sur `PUT /admin/rate-ranges`.
///
/// Le contrat n'a pas d'autre écriture de catalogue (types de production,
/// rôles) : voir `docs/ECARTS_SPEC_CONTRAT.md`.
class AdminCatalogPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminCatalogPage> createState() => _AdminCatalogPageState();
}

class _AdminCatalogPageState extends ConsumerState<AdminCatalogPage> {
  CreativeRole _role = selectableCreativeRoles.first;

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
    final ranges = ref.watch(rateRangesProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminCatalogTitle)),
      body: AsyncValueView<List<RateRangeView>>(
        value: ranges,
        onRetry: () => ref.invalidate(rateRangesProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (all) => _RoleEditor(
          key: ValueKey(_role),
          role: _role,
          current: [
            for (final r in all)
              if (r.role == _role) r,
          ],
          header: Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionTile(
                  icon: Icons.category_outlined,
                  label: l10n.adminCatalogTypesTitle,
                  subtitle: l10n.adminCatalogTypesHint,
                  onTap: () => unawaited(context.push(AppRoutes.adminTypes)),
                ),
                const SizedBox(height: AppSpacing.sm),
                ActionTile(
                  icon: Icons.straighten_outlined,
                  label: l10n.adminCatalogSizesTitle,
                  subtitle: l10n.adminCatalogSizesHint,
                  onTap: () => unawaited(context.push(AppRoutes.adminSizes)),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(l10n.adminCatalogCodeNote),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.adminCatalogRatesSection,
                  style: context.text.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(l10n.adminCatalogHint),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final r in selectableCreativeRoles)
                      ChoiceChip(
                        label: Text(creativeRoleLabel(l10n, r)),
                        selected: _role == r,
                        onSelected: (_) => setState(() => _role = r),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleEditor extends ConsumerStatefulWidget {
  const new({
    required this.role,
    required this.current,
    required this.header,
    super.key,
  });

  final CreativeRole role;
  final Widget header;
  final List<RateRangeView> current;

  @override
  ConsumerState<_RoleEditor> createState() => _RoleEditorState();
}

class _RoleEditorState extends ConsumerState<_RoleEditor> {
  late final Map<BudgetTier, TextEditingController> _min = {
    for (final t in _tiers) t: TextEditingController(text: _text(t, true)),
  };
  late final Map<BudgetTier, TextEditingController> _max = {
    for (final t in _tiers) t: TextEditingController(text: _text(t, false)),
  };
  bool _invalid = false;
  bool _saved = false;

  String _text(BudgetTier tier, bool min) {
    final range = widget.current.where((r) => r.budgetTier == tier).firstOrNull;
    final value = min ? range?.minRate : range?.maxRate;
    return value == null ? '' : '$value';
  }

  @override
  void dispose() {
    for (final c in [..._min.values, ..._max.values]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final updates = <RateRangeUpdate>[];
    var invalid = false;
    for (final tier in _tiers) {
      final minText = _min[tier]!.text.trim();
      final maxText = _max[tier]!.text.trim();
      if (minText.isEmpty && maxText.isEmpty) continue;
      final min = FormValidators.parseMoney(minText);
      final max = FormValidators.parseMoney(maxText);
      if (min == null || max == null || min > max) {
        invalid = true;
        continue;
      }
      updates.add(
        RateRangeUpdate(
          role: widget.role,
          budgetTier: tier,
          minRate: min,
          maxRate: max,
        ),
      );
    }
    setState(() {
      _invalid = invalid;
      _saved = false;
    });
    if (invalid || updates.isEmpty) return;
    final ok = await ref
        .read(adminActionsProvider.notifier)
        .saveRateRanges(updates);
    if (mounted) setState(() => _saved = ok);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(adminActionsProvider);
    return FormLayout(
      header: widget.header,
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_invalid) FailureBannerMessage(message: l10n.adminCatalogInvalid),
          FailureBanner(failure: action.failure),
          if (_saved && action.failure == null)
            SuccessBanner(message: l10n.adminCatalogSaved),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.adminCatalogSave,
            expand: true,
            isLoading: action.isSubmitting,
            onPressed: () => unawaited(_save()),
          ),
        ],
      ),
      children: [
        for (final tier in _tiers)
          FormSection(
            title: budgetTierLabel(l10n, tier),
            icon: Icons.price_change_outlined,
            children: [
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      label: l10n.adminCatalogMin,
                      controller: _min[tier],
                      enabled: !action.isSubmitting,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppTextField(
                      label: l10n.adminCatalogMax,
                      controller: _max[tier],
                      enabled: !action.isSubmitting,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}
