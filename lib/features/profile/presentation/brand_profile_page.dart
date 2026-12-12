import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/profile/application/profile_actions.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil de la marque connectée : entreprise, secteur, logo, budget par défaut.
///
/// La cible d'audience (pays, âge, genre) existe côté backend sous forme de
/// tableaux libres dont la structure n'est pas définie : elle est conservée
/// telle quelle à l'enregistrement, sans édition (question ouverte).
class BrandProfilePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(brandProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.brandProfileTitle)),
      body: AsyncValueView<BrandView>(
        value: profile,
        onRetry: () => ref.invalidate(brandProfileProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (brand) => _BrandProfileForm(brand: brand),
      ),
    );
  }
}

class _BrandProfileForm extends ConsumerStatefulWidget {
  const new({required this.brand});

  final BrandView brand;

  @override
  ConsumerState<_BrandProfileForm> createState() => _BrandProfileFormState();
}

class _BrandProfileFormState extends ConsumerState<_BrandProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _company = TextEditingController(text: widget.brand.companyName);
  late final _industry = TextEditingController(text: widget.brand.industry);
  late final _website = TextEditingController(text: widget.brand.website);
  late final _description = TextEditingController(
    text: widget.brand.description,
  );
  late final _logoUrl = TextEditingController(text: widget.brand.logoUrl);
  late final _location = TextEditingController(text: widget.brand.location);
  late final _budget = TextEditingController(
    text: widget.brand.defaultBudget == null
        ? ''
        : moneyInputText(widget.brand.defaultBudget),
  );
  late final _currency = TextEditingController(
    text: widget.brand.currency ?? 'EUR',
  );

  @override
  void dispose() {
    for (final c in [
      _company,
      _industry,
      _website,
      _description,
      _logoUrl,
      _location,
      _budget,
      _currency,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(TextEditingController c) {
    final text = c.text.trim();
    return text.isEmpty ? null : text;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final brand = widget.brand;
    final ok = await ref
        .read(brandProfileControllerProvider.notifier)
        .save(
          BrandUpdate(
            companyName: _company.text.trim(),
            industry: _opt(_industry),
            website: _opt(_website),
            description: _opt(_description),
            logoUrl: _opt(_logoUrl),
            location: _opt(_location),
            defaultBudget: FormValidators.parseMoney(_budget.text),
            currency: _opt(_currency)?.toUpperCase(),
            // Audience : conservée telle quelle (structure non définie).
            targetGeo: brand.targetGeo,
            targetAge: brand.targetAge,
            targetGender: brand.targetGender,
          ),
        );
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).commonSaved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(brandProfileControllerProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);

    return Form(
      key: _formKey,
      child: FormLayout(
        header: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppPalette.ink,
              borderRadius: BorderRadius.circular(AppRadii.lg),
              boxShadow: AppShadows.soft(context.theme.brightness),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  InitialsAvatar(name: widget.brand.companyName ?? ''),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.brandProfileCompanyHint,
                          style: context.text.bodySmall?.copyWith(
                            color: AppPalette.parchmentDim,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
        children: [
          FormSection(
            title: l10n.brandSectionCompany,
            icon: Icons.apartment_rounded,
            children: [
              AppTextField(
                label: l10n.fieldCompanyName,
                controller: _company,
                textInputAction: TextInputAction.next,
                validator: validatorFor(l10n, FormValidators.requiredText),
                errorText: server('companyName'),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.fieldIndustry),
                controller: _industry,
                textInputAction: TextInputAction.next,
                validator: validatorFor(l10n, FormValidators.optionalText),
                errorText: server('industry'),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.fieldWebsite),
                controller: _website,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalUrl(v, maxLength: 300),
                ),
                errorText: server('website'),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.fieldLogoUrl),
                controller: _logoUrl,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.next,
                validator: validatorFor(l10n, FormValidators.optionalUrl),
                errorText: server('logoUrl'),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.fieldLocation),
                controller: _location,
                textInputAction: TextInputAction.next,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 200),
                ),
                errorText: server('location'),
              ),
            ],
          ),
          FormSection(
            title: l10n.brandSectionPresentation,
            icon: Icons.chat_bubble_outline_rounded,
            children: [
              AppTextField(
                label: l10n.fieldOptional(l10n.fieldDescription),
                controller: _description,
                maxLines: 4,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 5000),
                ),
                errorText: server('description'),
              ),
            ],
          ),
          FormSection(
            title: l10n.brandSectionBudget,
            icon: Icons.payments_outlined,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: AppTextField(
                      label: l10n.fieldOptional(l10n.fieldDefaultBudget),
                      controller: _budget,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: validatorFor(
                        l10n,
                        FormValidators.optionalMoney,
                      ),
                      errorText: server('defaultBudget'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppTextField(
                      label: l10n.fieldCurrency,
                      controller: _currency,
                      validator: validatorFor(
                        l10n,
                        FormValidators.optionalCurrency,
                      ),
                      errorText: server('currency'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
