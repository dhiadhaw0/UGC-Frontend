import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/catalog/domain/catalog_labels.dart';
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Créer (`/creator/gigs/new`) ou modifier (`/creator/gigs/:id/edit`) un
/// service au forfait : une description et de une à trois formules (basique,
/// standard, premium). Un service est créé en brouillon : il se publie ensuite
/// depuis son détail.
class GigFormPage extends ConsumerWidget {
  const new({this.gigId, super.key});

  final String? gigId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = gigId;
    return Scaffold(
      appBar: AppBar(
        title: Text(id == null ? l10n.gigFormNewTitle : l10n.gigFormEditTitle),
      ),
      body: id == null
          ? const _GigForm()
          : AsyncValueView<GigView>(
              value: ref.watch(gigByIdProvider(id)),
              onRetry: () => ref.invalidate(gigByIdProvider(id)),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (gig) => _GigForm(gig: gig),
            ),
    );
  }
}

/// Saisie d'une formule : cases à cocher + champs, un jeu par palier.
class _PackageDraft {
  new(this.tier, {PackageView? from, bool enabled = false})
    : enabled = from != null || enabled,
      name = TextEditingController(text: from?.name),
      description = TextEditingController(text: from?.description),
      price = TextEditingController(text: moneyInputText(from?.price)),
      days = TextEditingController(text: from?.deliveryDays?.toString()),
      revisions = TextEditingController(
        text: (from?.revisions ?? 1).toString(),
      );

  final GigPackageTier tier;
  bool enabled;
  final TextEditingController name;
  final TextEditingController description;
  final TextEditingController price;
  final TextEditingController days;
  final TextEditingController revisions;

  void dispose() {
    for (final c in [name, description, price, days, revisions]) {
      c.dispose();
    }
  }

  PackageRequest? toRequest() {
    final amount = FormValidators.parseMoney(price.text);
    final delay = int.tryParse(days.text.trim());
    final rev = int.tryParse(revisions.text.trim());
    if (amount == null || delay == null || rev == null) return null;
    return PackageRequest(
      tier: tier,
      name: name.text.trim(),
      description: description.text.trim(),
      price: amount,
      deliveryDays: delay,
      revisions: rev,
    );
  }
}

class _GigForm extends ConsumerStatefulWidget {
  const new({this.gig});

  final GigView? gig;

  @override
  ConsumerState<_GigForm> createState() => _GigFormState();
}

class _GigFormState extends ConsumerState<_GigForm>
    with ResetMarketplaceActions {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.gig?.title);
  late final _description = TextEditingController(
    text: widget.gig?.description,
  );
  late CreativeRole? _role = widget.gig?.role;
  late ProductionCategory? _category = widget.gig?.category;
  late final List<_PackageDraft> _packages = [
    for (final tier in gigTiers)
      _PackageDraft(
        tier,
        from: widget.gig?.packages?.where((p) => p.tier == tier).firstOrNull,
        enabled: tier == GigPackageTier.BASIC,
      ),
  ];
  bool _noPackage = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    for (final p in _packages) {
      p.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final valid = _formKey.currentState?.validate() ?? false;
    final chosen = [
      for (final p in _packages)
        if (p.enabled) p,
    ];
    setState(() => _noPackage = chosen.isEmpty);
    if (!valid || chosen.isEmpty) return;
    final requests = [for (final p in chosen) ?p.toRequest()];
    final role = _role;
    if (role == null || requests.length != chosen.length) return;
    final request = GigRequest(
      title: _title.text.trim(),
      description: _description.text.trim(),
      role: role,
      category: _category,
      packages: requests,
    );
    final actions = ref.read(marketplaceActionsProvider.notifier);
    final id = widget.gig?.id;
    final saved = id == null
        ? await actions.createGig(request)
        : await actions.updateGig(id, request);
    if (saved == null || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).gigSaved)),
    );
    final savedId = saved.id;
    if (id == null && savedId != null) {
      context.go(AppRoutes.creatorGig(savedId));
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.contentMax,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: l10n.gigFieldTitle,
                  controller: _title,
                  maxLength: 160,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 160),
                  ),
                  errorText: server('title'),
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.gigFieldDescription,
                  helperText: l10n.gigFieldDescriptionHint,
                  controller: _description,
                  maxLines: 6,
                  maxLength: 4000,
                  keyboardType: TextInputType.multiline,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 4000),
                  ),
                  errorText: server('description'),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<CreativeRole>(
                  initialValue: _role,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.gigFieldRole,
                    errorText: server('role'),
                  ),
                  validator: (v) => v == null ? l10n.fieldRequired : null,
                  items: [
                    for (final role in selectableCreativeRoles)
                      DropdownMenuItem(
                        value: role,
                        child: Text(creativeRoleLabel(l10n, role)),
                      ),
                  ],
                  onChanged: (value) => setState(() => _role = value),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<ProductionCategory?>(
                  initialValue: _category,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.fieldOptional(l10n.gigFieldCategory),
                  ),
                  items: [
                    DropdownMenuItem<ProductionCategory?>(
                      child: Text(l10n.commonNone),
                    ),
                    for (final c in ProductionCategory.values)
                      if (c != ProductionCategory.unknownDefaultOpenApi)
                        DropdownMenuItem<ProductionCategory?>(
                          value: c,
                          child: Text(productionCategoryLabel(l10n, c)),
                        ),
                  ],
                  onChanged: (value) => setState(() => _category = value),
                ),
                MarketSectionTitle(l10n.gigPackagesTitle),
                Text(l10n.gigPackagesHint, style: context.text.bodyMedium),
                const SizedBox(height: AppSpacing.md),
                for (final p in _packages)
                  _PackageEditor(
                    draft: p,
                    onToggle: (v) => setState(() {
                      p.enabled = v;
                      _noPackage = false;
                    }),
                  ),
                if (_noPackage)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Text(
                      l10n.gigPackagesRequired,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.error,
                      ),
                    ),
                  ),
                FailureBanner(failure: failure),
                if (failure != null) const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: l10n.commonSave,
                  isLoading: state.isSubmitting,
                  expand: true,
                  onPressed: () => unawaited(_save()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PackageEditor extends StatelessWidget {
  const new({required this.draft, required this.onToggle});

  final _PackageDraft draft;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                gigTierLabel(l10n, draft.tier),
                style: context.text.titleMedium,
              ),
              value: draft.enabled,
              onChanged: onToggle,
            ),
            if (draft.enabled) ...[
              AppTextField(
                label: l10n.gigPackageName,
                controller: draft.name,
                maxLength: 80,
                textInputAction: TextInputAction.next,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 80),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.gigPackageDescription,
                controller: draft.description,
                maxLines: 3,
                maxLength: 1000,
                keyboardType: TextInputType.multiline,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 1000),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: AppTextField(
                      label: l10n.gigPackagePrice,
                      controller: draft.price,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: validatorFor(
                        l10n,
                        FormValidators.requiredMoney,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    flex: 2,
                    child: AppTextField(
                      label: l10n.gigPackageDays,
                      controller: draft.days,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: validatorFor(l10n, FormValidators.requiredInt),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    flex: 2,
                    child: AppTextField(
                      label: l10n.gigPackageRevisions,
                      controller: draft.revisions,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: validatorFor(
                        l10n,
                        (v) => FormValidators.requiredInt(v, min: 0, max: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
