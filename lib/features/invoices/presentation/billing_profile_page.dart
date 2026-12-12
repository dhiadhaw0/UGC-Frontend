import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/invoices/application/invoices_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Identité de facturation du créateur : nom légal, matricule fiscal, adresse
/// et pays. Elle est copiée sur chaque document **au moment de son émission** ;
/// un document déjà émis ne change jamais.
class BillingProfilePage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<BillingProfilePage> createState() => _BillingProfilePageState();
}

class _BillingProfilePageState extends ConsumerState<BillingProfilePage> {
  @override
  void initState() {
    super.initState();
    // L'état des actions est partagé : on repart d'un écran propre.
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(invoiceActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(billingProfileProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.billingTitle)),
      body: AsyncValueView<BillingProfileView?>(
        value: profile,
        onRetry: () => ref.invalidate(billingProfileProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (view) => _BillingForm(view: view),
      ),
    );
  }
}

class _BillingForm extends ConsumerStatefulWidget {
  const new({required this.view});

  final BillingProfileView? view;

  @override
  ConsumerState<_BillingForm> createState() => _BillingFormState();
}

class _BillingFormState extends ConsumerState<_BillingForm> {
  final _formKey = GlobalKey<FormState>();
  late final _legalName = TextEditingController(text: widget.view?.legalName);
  late final _taxId = TextEditingController(text: widget.view?.taxId);
  late final _address = TextEditingController(text: widget.view?.address);
  late final _country = TextEditingController(
    text: widget.view?.country ?? 'TN',
  );

  @override
  void dispose() {
    _legalName.dispose();
    _taxId.dispose();
    _address.dispose();
    _country.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context);
    final taxId = _taxId.text.trim();
    final ok = await ref
        .read(invoiceActionsProvider.notifier)
        .saveProfile(
          BillingProfileRequest(
            legalName: _legalName.text.trim(),
            taxId: taxId.isEmpty ? null : taxId,
            address: _address.text.trim(),
            country: _country.text.trim().toUpperCase(),
          ),
        );
    if (ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.commonSaved)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(invoiceActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);
    return Form(
      key: _formKey,
      child: FormLayout(
        header: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Text(
            widget.view == null ? l10n.billingMissing : l10n.billingIntro,
            style: context.text.bodyMedium,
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
            title: l10n.billingSectionIdentity,
            icon: Icons.badge_outlined,
            children: [
              AppTextField(
                label: l10n.billingLegalName,
                controller: _legalName,
                maxLength: 200,
                validator: validatorFor(l10n, FormValidators.requiredText),
                errorText: server('legalName'),
              ),
              AppTextField(
                label: l10n.billingTaxId,
                controller: _taxId,
                maxLength: 40,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 40),
                ),
                errorText: server('taxId'),
              ),
            ],
          ),
          FormSection(
            title: l10n.billingSectionAddress,
            icon: Icons.location_on_outlined,
            children: [
              AppTextField(
                label: l10n.billingAddress,
                controller: _address,
                maxLines: 3,
                maxLength: 400,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 400),
                ),
                errorText: server('address'),
              ),
              AppTextField(
                label: l10n.billingCountry,
                controller: _country,
                maxLength: 2,
                validator: validatorFor(
                  l10n,
                  (v) =>
                      FormValidators.requiredText(v, maxLength: 2) ??
                      FormValidators.optionalCountry(v),
                ),
                errorText: server('country'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
