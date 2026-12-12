import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/contracts/application/contracts_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Variables que le serveur remplace dans le texte d'un contrat (toute autre
/// variable est refusée : 422 `TEMPLATE_UNKNOWN_VARIABLE`).
const List<String> contractTemplateVariables = [
  'BRAND_NAME',
  'CREATOR_NAME',
  'BOOKING_TITLE',
  'USAGE_SCOPES',
  'TERRITORY',
  'USAGE_DURATION',
  'EXCLUSIVITY',
  'FEE',
  'DATE',
];

const List<String> _languages = ['fr', 'en'];

/// Modèles de contrat de cession (administration) : liste, activation,
/// modification, suppression. Les contrats déjà proposés gardent leur texte.
class AdminContractTemplatesPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminContractTemplatesPage> createState() =>
      _AdminContractTemplatesPageState();
}

class _AdminContractTemplatesPageState
    extends ConsumerState<AdminContractTemplatesPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(contractTemplateActionsProvider.notifier).reset();
      }),
    );
  }

  Future<void> _delete(ContractTemplateView t) async {
    final l10n = AppLocalizations.of(context);
    final id = t.id;
    if (id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: l10n.adminTemplateDeleteTitle,
      body: l10n.adminTemplateDeleteBody,
      confirmLabel: l10n.commonDelete,
      destructive: true,
    );
    if (ok) {
      await ref.read(contractTemplateActionsProvider.notifier).delete(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = adminContractTemplatesProvider;
    final state = ref.watch(contractTemplateActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminTemplatesTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            unawaited(context.push(AppRoutes.adminContractTemplateNew)),
        icon: const Icon(Icons.add),
        label: Text(l10n.adminTemplateNew),
      ),
      body: AsyncValueView<List<ContractTemplateView>>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.adminTemplatesEmpty,
          icon: Icons.gavel_outlined,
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
                    FailureBanner(failure: state.failure),
                    for (final t in list)
                      AdminCard(
                        title: t.title ?? '',
                        subtitle:
                            '${t.code ?? ''} · '
                            '${(t.language ?? '').toUpperCase()}',
                        badge: (t.active ?? false)
                            ? null
                            : StatusBadge(
                                label: l10n.adminTemplateInactive,
                                tone: StatusTone.neutral,
                              ),
                        actions: [
                          AppButton(
                            label: l10n.commonEdit,
                            icon: Icons.edit_outlined,
                            variant: AppButtonVariant.secondary,
                            onPressed: t.id == null
                                ? null
                                : () => unawaited(
                                    context.push(
                                      AppRoutes.adminContractTemplate(t.id!),
                                    ),
                                  ),
                          ),
                          AppButton(
                            label: l10n.commonDelete,
                            icon: Icons.delete_outline,
                            variant: AppButtonVariant.text,
                            onPressed: state.isSubmitting
                                ? null
                                : () => unawaited(_delete(t)),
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

/// Création ou modification d'un modèle ([templateId] renseigné).
class AdminContractTemplateFormPage extends ConsumerStatefulWidget {
  const new({this.templateId, super.key});

  final String? templateId;

  @override
  ConsumerState<AdminContractTemplateFormPage> createState() =>
      _AdminContractTemplateFormPageState();
}

class _AdminContractTemplateFormPageState
    extends ConsumerState<AdminContractTemplateFormPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(contractTemplateActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.templateId != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l10n.adminTemplateEdit : l10n.adminTemplateNew),
      ),
      body: editing
          ? AsyncValueView<List<ContractTemplateView>>(
              value: ref.watch(adminContractTemplatesProvider),
              onRetry: () => ref.invalidate(adminContractTemplatesProvider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (list) {
                final t = list
                    .where((x) => x.id == widget.templateId)
                    .firstOrNull;
                if (t == null) {
                  return EmptyView(
                    message: l10n.errorNotFound,
                    icon: Icons.gavel_outlined,
                  );
                }
                return _TemplateForm(existing: t);
              },
            )
          : const _TemplateForm(),
    );
  }
}

class _TemplateForm extends ConsumerStatefulWidget {
  const new({this.existing});

  final ContractTemplateView? existing;

  @override
  ConsumerState<_TemplateForm> createState() => _TemplateFormState();
}

class _TemplateFormState extends ConsumerState<_TemplateForm> {
  final _formKey = GlobalKey<FormState>();
  late final _code = TextEditingController(text: widget.existing?.code);
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _body = TextEditingController(text: widget.existing?.body);
  late String _language = widget.existing?.language ?? 'fr';
  late bool _active = widget.existing?.active ?? true;

  @override
  void dispose() {
    _code.dispose();
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final request = ContractTemplateRequest(
      code: _code.text.trim(),
      language: _language,
      title: _title.text.trim(),
      body: _body.text.trim(),
      active: _active,
    );
    final actions = ref.read(contractTemplateActionsProvider.notifier);
    final id = widget.existing?.id;
    final ok = id == null
        ? await actions.create(request)
        : await actions.update(id, request);
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).commonSaved)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminContractTemplates);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(contractTemplateActionsProvider);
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
            title: l10n.adminTemplateSectionIdentity,
            icon: Icons.gavel_outlined,
            children: [
              AppTextField(
                label: l10n.adminTemplateCode,
                controller: _code,
                maxLength: 40,
                validator: (v) {
                  final text = v?.trim() ?? '';
                  if (text.isEmpty) return l10n.fieldRequired;
                  return RegExp(r'^[A-Z_]+$').hasMatch(text)
                      ? null
                      : l10n.adminTemplateCode;
                },
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.adminTemplateLanguage,
                    style: context.text.labelLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  SegmentedButton<String>(
                    showSelectedIcon: false,
                    segments: [
                      for (final code in _languages)
                        ButtonSegment(
                          value: code,
                          label: Text(code.toUpperCase()),
                        ),
                    ],
                    selected: {_language},
                    onSelectionChanged: (s) =>
                        setState(() => _language = s.first),
                  ),
                ],
              ),
              AppTextField(
                label: l10n.adminTemplateTitleField,
                controller: _title,
                maxLength: 160,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 160),
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.adminTemplateActive),
                value: _active,
                onChanged: (v) => setState(() => _active = v),
              ),
            ],
          ),
          FormSection(
            title: l10n.adminTemplateSectionText,
            icon: Icons.description_outlined,
            children: [
              AppTextField(
                label: l10n.adminTemplateBody,
                controller: _body,
                maxLines: 14,
                maxLength: 20000,
                validator: (v) {
                  final text = v?.trim() ?? '';
                  if (text.isEmpty) return l10n.fieldRequired;
                  return text.length < 20 ? l10n.fieldTooShort : null;
                },
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.adminTemplateVariables,
                    style: context.text.labelLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final v in contractTemplateVariables)
                        SelectableText(
                          '{{$v}}',
                          style: context.text.bodySmall,
                        ),
                    ],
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
