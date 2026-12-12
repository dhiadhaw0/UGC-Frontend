import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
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
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/rewards/application/rewards_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Codes promo (administration) : liste, création, modification, désactivation.
/// Une remise déjà accordée garde son taux et sa période : modifier un code ne
/// change que les prochaines activations.
class AdminPromosPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminPromosPage> createState() => _AdminPromosPageState();
}

class _AdminPromosPageState extends ConsumerState<AdminPromosPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(rewardsActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminPromoTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.adminPromoNew)),
        icon: const Icon(Icons.add),
        label: Text(l10n.adminPromoNew),
      ),
      body: AsyncValueView<List<PromoCodeView>>(
        value: ref.watch(adminPromoCodesProvider),
        onRetry: () => ref.invalidate(adminPromoCodesProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.adminPromoEmpty,
          icon: Icons.local_offer_outlined,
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
                        l10n.adminPromoFrozenHint,
                        style: context.text.bodySmall,
                      ),
                    ),
                    for (final promo in list)
                      AdminCard(
                        title: promo.code ?? '',
                        subtitle: promo.name,
                        badge: (promo.active ?? false)
                            ? null
                            : StatusBadge(
                                label: l10n.adminPromoInactive,
                                tone: StatusTone.neutral,
                              ),
                        details: [
                          l10n.rewardsGrantRate(
                            formatPercent(
                              promo.commissionPercent ?? 0,
                              locale: locale,
                            ),
                          ),
                          l10n.adminPromoDuration(promo.durationDays ?? 0),
                          if (promo.maxRedemptions != null)
                            l10n.adminPromoUsedMax(
                              promo.redemptions ?? 0,
                              promo.maxRedemptions!,
                            )
                          else
                            l10n.adminPromoUsed(promo.redemptions ?? 0),
                        ],
                        actions: [
                          AppButton(
                            label: l10n.commonEdit,
                            icon: Icons.edit_outlined,
                            variant: AppButtonVariant.secondary,
                            onPressed: promo.id == null
                                ? null
                                : () => unawaited(
                                    context.push(
                                      AppRoutes.adminPromo(promo.id!),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    AppButton(
                      label: l10n.adminPromoReferrals,
                      icon: Icons.group_add_outlined,
                      variant: AppButtonVariant.secondary,
                      onPressed: () =>
                          unawaited(context.push(AppRoutes.adminReferrals)),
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

/// Création ou modification d'un code ([promoId] renseigné). Le code ne change
/// plus après la création.
class AdminPromoFormPage extends ConsumerStatefulWidget {
  const new({this.promoId, super.key});

  final String? promoId;

  @override
  ConsumerState<AdminPromoFormPage> createState() => _AdminPromoFormPageState();
}

class _AdminPromoFormPageState extends ConsumerState<AdminPromoFormPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(rewardsActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.promoId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l10n.adminPromoEdit : l10n.adminPromoNew),
      ),
      body: editing
          ? AsyncValueView<List<PromoCodeView>>(
              value: ref.watch(adminPromoCodesProvider),
              onRetry: () => ref.invalidate(adminPromoCodesProvider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (list) {
                final promo = list
                    .where((x) => x.id == widget.promoId)
                    .firstOrNull;
                if (promo == null) {
                  return EmptyView(
                    message: l10n.errorNotFound,
                    icon: Icons.search_off,
                  );
                }
                return _PromoForm(existing: promo);
              },
            )
          : const _PromoForm(),
    );
  }
}

class _PromoForm extends ConsumerStatefulWidget {
  const new({this.existing});

  final PromoCodeView? existing;

  @override
  ConsumerState<_PromoForm> createState() => _PromoFormState();
}

class _PromoFormState extends ConsumerState<_PromoForm> {
  final _formKey = GlobalKey<FormState>();
  late final _code = TextEditingController(text: widget.existing?.code);
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _percent = TextEditingController(
    text: widget.existing?.commissionPercent == null
        ? ''
        : formatPercent(widget.existing!.commissionPercent!, locale: 'en'),
  );
  late final _days = TextEditingController(
    text: widget.existing?.durationDays == null
        ? ''
        : '${widget.existing!.durationDays}',
  );
  late final _max = TextEditingController(
    text: widget.existing?.maxRedemptions == null
        ? ''
        : '${widget.existing!.maxRedemptions}',
  );
  late DateTime? _from = widget.existing?.validFrom?.toLocal();
  late DateTime? _until = widget.existing?.validUntil?.toLocal();
  late bool _active = widget.existing?.active ?? true;

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
    _percent.dispose();
    _days.dispose();
    _max.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final percent = FormValidators.parsePercent(_percent.text);
    final days = int.tryParse(_days.text.trim());
    if (percent == null || days == null) return;
    final body = PromoCodeRequest(
      code: _code.text.trim(),
      name: _name.text.trim(),
      commissionPercent: percent,
      durationDays: days,
      validFrom: _from?.toUtc(),
      validUntil: _until?.toUtc(),
      maxRedemptions: int.tryParse(_max.text.trim()),
      active: _active,
    );
    final actions = ref.read(rewardsActionsProvider.notifier);
    final id = widget.existing?.id;
    final ok = id == null
        ? await actions.createPromo(body)
        : await actions.updatePromo(id, body);
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adminPromoSaved)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminPromos);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(rewardsActionsProvider);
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
            title: l10n.adminPromoSectionIdentity,
            icon: Icons.local_offer_outlined,
            children: [
              AppTextField(
                label: l10n.adminPromoCode,
                controller: _code,
                maxLength: 40,
                enabled: !editing,
                validator: (v) {
                  final text = v?.trim() ?? '';
                  if (text.isEmpty) return l10n.fieldRequired;
                  return RegExp(r'^[A-Za-z0-9_-]{3,40}$').hasMatch(text)
                      ? null
                      : l10n.adminPromoCodeRule;
                },
              ),
              AppTextField(
                label: l10n.adminPromoName,
                controller: _name,
                maxLength: 120,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 120),
                ),
              ),
            ],
          ),
          FormSection(
            title: l10n.adminPromoSectionOffer,
            icon: Icons.percent_rounded,
            children: [
              AppTextField(
                label: l10n.adminPromoPercent,
                controller: _percent,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredPercent),
              ),
              AppTextField(
                label: l10n.adminPromoDays,
                controller: _days,
                keyboardType: TextInputType.number,
                validator: validatorFor(l10n, FormValidators.requiredInt),
              ),
              Text(l10n.adminPromoFrozenHint, style: context.text.bodySmall),
            ],
          ),
          FormSection(
            title: l10n.adminPromoSectionLimits,
            icon: Icons.event_available_outlined,
            children: [
              OptionalDateField(
                label: l10n.adminPromoFrom,
                value: _from,
                onChanged: (d) => setState(() => _from = d),
              ),
              OptionalDateField(
                label: l10n.adminPromoUntil,
                value: _until,
                onChanged: (d) => setState(() => _until = d),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.adminPromoMax),
                controller: _max,
                keyboardType: TextInputType.number,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalInt(v, max: 1000000),
                ),
              ),
              if (editing)
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.adminPromoActive),
                  value: _active,
                  onChanged: (v) => setState(() => _active = v),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Les derniers parrainages (parrain, filleul, récompensé ou non).
class AdminReferralsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    String date(DateTime? d) =>
        d == null ? '' : shortDate(context, d.toLocal());
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminReferralsTitle)),
      body: AsyncValueView<List<ReferralRow>>(
        value: ref.watch(adminReferralsProvider),
        onRetry: () => ref.invalidate(adminReferralsProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.adminReferralsEmpty,
          icon: Icons.group_add_outlined,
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
                    for (final row in list)
                      AdminCard(
                        title: l10n.adminReferralLine(
                          row.referrerCompany ?? '',
                          row.referredCompany ?? '',
                        ),
                        subtitle: date(row.createdAt),
                        badge: StatusBadge(
                          label: row.status == ReferralStatus.REWARDED
                              ? l10n.adminReferralRewarded
                              : l10n.adminReferralPending,
                          tone: row.status == ReferralStatus.REWARDED
                              ? StatusTone.positive
                              : StatusTone.neutral,
                        ),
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
