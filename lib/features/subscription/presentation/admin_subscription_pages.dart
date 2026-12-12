import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/format/percent.dart';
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
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/subscription/application/subscription_providers.dart';
import 'package:yougc/features/subscription/presentation/subscription_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Formules d'abonnement des marques (administration) : liste, création,
/// modification, désactivation. Une période déjà payée garde son prix et son
/// taux : modifier une formule ne change que les prochaines souscriptions.
class AdminPlansPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminPlansPage> createState() => _AdminPlansPageState();
}

class _AdminPlansPageState extends ConsumerState<AdminPlansPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(subscriptionActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminPlansTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.adminPlanNew)),
        icon: const Icon(Icons.add),
        label: Text(l10n.adminPlanNew),
      ),
      body: AsyncValueView<List<SubscriptionPlanView>>(
        value: ref.watch(adminPlansProvider),
        onRetry: () => ref.invalidate(adminPlansProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.adminPlansEmpty,
          icon: Icons.workspace_premium_outlined,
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
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: Text(
                        l10n.adminPlanFrozenHint,
                        style: context.text.bodySmall,
                      ),
                    ),
                    for (final plan in list)
                      AdminCard(
                        title: plan.name ?? '',
                        subtitle: plan.code,
                        badge: (plan.active ?? false)
                            ? null
                            : StatusBadge(
                                label: l10n.adminPlanInactive,
                                tone: StatusTone.neutral,
                              ),
                        details: [
                          l10n.subscriptionPlanPrice(
                            formatMoney(
                              plan.monthlyPrice ?? 0,
                              currency: plan.currency,
                              locale: locale,
                            ),
                          ),
                          l10n.subscriptionPlanRate(
                            formatPercent(
                              plan.commissionPercent ?? 0,
                              locale: locale,
                            ),
                          ),
                        ],
                        actions: [
                          AppButton(
                            label: l10n.commonEdit,
                            icon: Icons.edit_outlined,
                            variant: AppButtonVariant.secondary,
                            onPressed: plan.id == null
                                ? null
                                : () => unawaited(
                                    context.push(AppRoutes.adminPlan(plan.id!)),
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

/// Création ou modification d'une formule ([planId] renseigné). Le code et la
/// devise ne changent plus après la création.
class AdminPlanFormPage extends ConsumerStatefulWidget {
  const new({this.planId, super.key});

  final String? planId;

  @override
  ConsumerState<AdminPlanFormPage> createState() => _AdminPlanFormPageState();
}

class _AdminPlanFormPageState extends ConsumerState<AdminPlanFormPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(subscriptionActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.planId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l10n.adminPlanEdit : l10n.adminPlanNew),
      ),
      body: editing
          ? AsyncValueView<List<SubscriptionPlanView>>(
              value: ref.watch(adminPlansProvider),
              onRetry: () => ref.invalidate(adminPlansProvider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (list) {
                final plan = list
                    .where((x) => x.id == widget.planId)
                    .firstOrNull;
                if (plan == null) {
                  return EmptyView(
                    message: l10n.errorNotFound,
                    icon: Icons.search_off,
                  );
                }
                return _PlanForm(existing: plan);
              },
            )
          : const _PlanForm(),
    );
  }
}

class _PlanForm extends ConsumerStatefulWidget {
  const new({this.existing});

  final SubscriptionPlanView? existing;

  @override
  ConsumerState<_PlanForm> createState() => _PlanFormState();
}

class _PlanFormState extends ConsumerState<_PlanForm> {
  final _formKey = GlobalKey<FormState>();
  late final _code = TextEditingController(text: widget.existing?.code);
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _description = TextEditingController(
    text: widget.existing?.description,
  );
  late final _price = TextEditingController(
    text: moneyInputText(widget.existing?.monthlyPrice),
  );
  late final _commission = TextEditingController(
    text: widget.existing?.commissionPercent == null
        ? ''
        : formatPercent(widget.existing!.commissionPercent!, locale: 'en'),
  );
  late final _sort = TextEditingController(
    text: widget.existing == null ? '' : '${widget.existing!.sortOrder ?? 0}',
  );
  late bool _active = widget.existing?.active ?? true;

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    _description.dispose();
    _price.dispose();
    _commission.dispose();
    _sort.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final price = FormValidators.parseMoney(_price.text);
    final percent = FormValidators.parsePercent(_commission.text);
    if (price == null || percent == null) return;
    final description = _description.text.trim();
    final sort = int.tryParse(_sort.text.trim());
    final actions = ref.read(subscriptionActionsProvider.notifier);
    final id = widget.existing?.id;
    final ok = id == null
        ? await actions.create(
            SubscriptionPlanCreateRequest(
              code: _code.text.trim(),
              name: _name.text.trim(),
              description: description.isEmpty ? null : description,
              monthlyPrice: price,
              commissionPercent: percent,
              sortOrder: sort,
            ),
          )
        : await actions.update(
            id,
            SubscriptionPlanUpdateRequest(
              name: _name.text.trim(),
              description: description.isEmpty ? null : description,
              monthlyPrice: price,
              commissionPercent: percent,
              sortOrder: sort,
              active: _active,
            ),
          );
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adminPlanSaved)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminPlans);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(subscriptionActionsProvider);
    final editing = widget.existing != null;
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
            title: l10n.adminPlanSectionIdentity,
            icon: Icons.workspace_premium_outlined,
            children: [
              if (!editing)
                AppTextField(
                  label: l10n.adminPlanCode,
                  controller: _code,
                  maxLength: 40,
                  validator: (v) {
                    final text = v?.trim() ?? '';
                    if (text.isEmpty) return l10n.fieldRequired;
                    return RegExp(r'^[a-z0-9][a-z0-9_-]*$').hasMatch(text)
                        ? null
                        : l10n.adminPlanCodeRule;
                  },
                ),
              AppTextField(
                label: l10n.adminPlanName,
                controller: _name,
                maxLength: 80,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 80),
                ),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.adminPlanDescription),
                controller: _description,
                maxLines: 3,
                maxLength: 500,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 500),
                ),
              ),
            ],
          ),
          FormSection(
            title: l10n.adminPlanSectionPricing,
            icon: Icons.payments_outlined,
            children: [
              AppTextField(
                label: l10n.adminPlanPrice,
                helperText: widget.existing?.currency,
                controller: _price,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredMoney),
              ),
              AppTextField(
                label: l10n.adminPlanCommission,
                controller: _commission,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredPercent),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.adminPlanSort),
                controller: _sort,
                keyboardType: TextInputType.number,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalInt(v, min: 0, max: 1000),
                ),
              ),
              if (editing)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.adminPlanActive),
                  value: _active,
                  onChanged: (v) => setState(() => _active = v),
                ),
              Text(l10n.adminPlanFrozenHint, style: context.text.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}

/// Les abonnements des marques (administration), filtrés par statut.
class AdminSubscriptionsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminSubscriptionsPage> createState() =>
      _AdminSubscriptionsPageState();
}

class _AdminSubscriptionsPageState
    extends ConsumerState<AdminSubscriptionsPage> {
  SubscriptionStatus? _status = SubscriptionStatus.ACTIVE;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final provider = adminSubscriptionsProvider(_status);
    String date(DateTime? d) =>
        d == null ? '' : shortDate(context, d.toLocal());
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminSubscriptionsTitle)),
      body: Column(
        children: [
          AdminFilterChips<SubscriptionStatus?>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              (
                SubscriptionStatus.ACTIVE,
                subscriptionStatusLabel(l10n, SubscriptionStatus.ACTIVE),
              ),
              (
                SubscriptionStatus.PENDING,
                subscriptionStatusLabel(l10n, SubscriptionStatus.PENDING),
              ),
              (
                SubscriptionStatus.EXPIRED,
                subscriptionStatusLabel(l10n, SubscriptionStatus.EXPIRED),
              ),
              (
                SubscriptionStatus.FAILED,
                subscriptionStatusLabel(l10n, SubscriptionStatus.FAILED),
              ),
              (null, l10n.retainersFilterAll),
            ],
          ),
          Expanded(
            child: AdminPagedList<BrandSubscriptionRow>(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              onLoadMore: () =>
                  unawaited(ref.read(provider.notifier).fetchMore()),
              emptyMessage: l10n.adminSubscriptionsEmpty,
              emptyIcon: Icons.workspace_premium_outlined,
              itemBuilder: (context, row) => AdminCard(
                title: row.companyName ?? '',
                subtitle: row.planName,
                badge: StatusBadge(
                  label: subscriptionStatusLabel(l10n, row.status),
                  tone: subscriptionStatusTone(row.status),
                ),
                details: [
                  l10n.subscriptionPlanPrice(
                    formatMoney(
                      row.price ?? 0,
                      currency: row.currency,
                      locale: locale,
                    ),
                  ),
                  l10n.subscriptionPlanRate(
                    formatPercent(row.commissionPercent ?? 0, locale: locale),
                  ),
                  if (row.periodStart != null)
                    l10n.subscriptionPeriod(
                      date(row.periodStart),
                      date(row.periodEnd),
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
