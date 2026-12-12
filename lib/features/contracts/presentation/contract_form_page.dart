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
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/contracts/application/contracts_providers.dart';
import 'package:yougc/features/contracts/presentation/contract_labels.dart';
import 'package:yougc/features/project/presentation/project_board_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Brouillon de contrat : création (créateur + modèle + conditions) ou
/// modification des conditions ([contractId] renseigné).
class ContractFormPage extends ConsumerStatefulWidget {
  const new({required this.bookingId, this.contractId, super.key});

  final String bookingId;
  final String? contractId;

  @override
  ConsumerState<ContractFormPage> createState() => _ContractFormPageState();
}

class _ContractFormPageState extends ConsumerState<ContractFormPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(contractActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.contractId != null;
    ref.watch(contractActionsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          editing ? l10n.contractFormEditTitle : l10n.contractFormNewTitle,
        ),
      ),
      body: editing
          ? AsyncValueView<ContractView>(
              value: ref.watch(
                contractProvider((
                  bookingId: widget.bookingId,
                  contractId: widget.contractId!,
                )),
              ),
              onRetry: () => ref.invalidate(contractProvider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (c) => _Form(bookingId: widget.bookingId, existing: c),
            )
          : _Form(bookingId: widget.bookingId),
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const new({required this.bookingId, this.existing});

  final String bookingId;
  final ContractView? existing;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _formKey = GlobalKey<FormState>();
  late final Set<UsageScope> _scopes = {...?widget.existing?.usageScopes};
  late bool _worldwide = widget.existing?.worldwide ?? true;
  late bool _perpetual = widget.existing?.perpetual ?? false;
  late final _countries = TextEditingController(
    text: (widget.existing?.territoryCodes ?? const <String>[]).join(', '),
  );
  late final _months = TextEditingController(
    text: widget.existing?.usageMonths?.toString() ?? '12',
  );
  late final _exMonths = TextEditingController(
    text: (widget.existing?.exclusivityMonths ?? 0).toString(),
  );
  late final _exNote = TextEditingController(
    text: widget.existing?.exclusivityNote,
  );
  String? _creatorId;
  String? _templateId;
  bool _scopesMissing = false;

  @override
  void dispose() {
    _countries.dispose();
    _months.dispose();
    _exMonths.dispose();
    _exNote.dispose();
    super.dispose();
  }

  List<String> get _codes => [
    for (final c in _countries.text.split(RegExp(r'[,،;\s]+')))
      if (c.trim().isNotEmpty) c.trim().toUpperCase(),
  ];

  String? _countryIssue(AppLocalizations l10n) {
    if (_worldwide) return null;
    final codes = _codes;
    final ok = codes.isNotEmpty && codes.every(RegExp(r'^[A-Z]{2}$').hasMatch);
    return ok ? null : l10n.contractCountryInvalid;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _scopesMissing = _scopes.isEmpty);
    final valid =
        (_formKey.currentState?.validate() ?? false) && _scopes.isNotEmpty;
    if (!valid) return;
    final terms = ContractTerms(
      usageScopes: _scopes.toList(),
      territoryCodes: _worldwide ? const [] : _codes,
      perpetual: _perpetual,
      usageMonths: _perpetual ? null : int.tryParse(_months.text.trim()),
      exclusivityMonths: int.tryParse(_exMonths.text.trim()) ?? 0,
      exclusivityNote: _exNote.text.trim().isEmpty ? null : _exNote.text.trim(),
    );
    final actions = ref.read(contractActionsProvider.notifier);
    final bool ok;
    if (widget.existing == null) {
      final creator = _creatorId;
      final template = _templateId;
      if (creator == null || template == null) return;
      ok = await actions.create(
        widget.bookingId,
        ContractCreateRequest(
          creatorId: creator,
          templateId: template,
          terms: terms,
        ),
      );
    } else {
      ok = await actions.update(
        widget.bookingId,
        widget.existing!.id ?? '',
        terms,
      );
    }
    if (ok && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.commonSaved)));
      // Ouvert par un lien : rien à dépiler, on retourne à la liste des contrats.
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(AppRoutes.brandContracts(widget.bookingId));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(contractActionsProvider);
    final creating = widget.existing == null;
    final booking = ref.watch(bookingByIdProvider(widget.bookingId)).value;
    final team = acceptedAssignees(booking);
    final templates = ref.watch(contractTemplatesProvider).value ?? const [];
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);

    return Form(
      key: _formKey,
      child: FormLayout(
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FailureBanner(failure: failure),
            if (failure != null) const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: creating ? l10n.contractCreateDraft : l10n.commonSave,
              expand: true,
              isLoading: state.isSubmitting,
              onPressed: () => unawaited(_save()),
            ),
          ],
        ),
        children: [
          if (creating)
            FormSection(
              title: l10n.contractSectionParties,
              icon: Icons.people_outline,
              children: [
                if (team.isEmpty) Text(l10n.contractNoCreators),
                DropdownButtonFormField<String>(
                  initialValue: _creatorId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.contractFieldCreator,
                  ),
                  items: [
                    for (final m in team)
                      DropdownMenuItem(
                        value: m.id,
                        child: Text(m.name, overflow: TextOverflow.ellipsis),
                      ),
                  ],
                  validator: (v) => v == null ? l10n.fieldRequired : null,
                  onChanged: (v) => setState(() => _creatorId = v),
                ),
                if (templates.isEmpty) Text(l10n.contractNoTemplates),
                DropdownButtonFormField<String>(
                  initialValue: _templateId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.contractFieldTemplate,
                  ),
                  items: [
                    for (final t in templates)
                      DropdownMenuItem(
                        value: t.id,
                        child: Text(
                          '${t.title} (${(t.language ?? '').toUpperCase()})',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  validator: (v) => v == null ? l10n.fieldRequired : null,
                  onChanged: (v) => setState(() => _templateId = v),
                ),
              ],
            ),
          FormSection(
            title: l10n.contractSectionUsage,
            icon: Icons.public,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.contractFieldScopes,
                    style: context.text.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final scope in selectableUsageScopes)
                        FilterChip(
                          label: Text(usageScopeLabel(l10n, scope)),
                          selected: _scopes.contains(scope),
                          onSelected: (on) => setState(() {
                            on ? _scopes.add(scope) : _scopes.remove(scope);
                          }),
                        ),
                    ],
                  ),
                  if (_scopesMissing && _scopes.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: Text(
                        l10n.contractScopesRequired,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.error,
                        ),
                      ),
                    ),
                ],
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.contractWorldwideSwitch),
                value: _worldwide,
                onChanged: (v) => setState(() => _worldwide = v),
              ),
              if (!_worldwide)
                AppTextField(
                  label: l10n.contractFieldTerritory,
                  controller: _countries,
                  validator: (_) => _countryIssue(l10n),
                  errorText: server('territoryCodes'),
                ),
            ],
          ),
          FormSection(
            title: l10n.contractSectionDuration,
            icon: Icons.timelapse,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.contractPerpetualSwitch),
                value: _perpetual,
                onChanged: (v) => setState(() => _perpetual = v),
              ),
              if (!_perpetual)
                AppTextField(
                  label: l10n.contractFieldMonths,
                  controller: _months,
                  keyboardType: TextInputType.number,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredInt(v, max: 600),
                  ),
                  errorText: server('usageMonths'),
                ),
            ],
          ),
          FormSection(
            title: l10n.contractSectionExclusivity,
            icon: Icons.lock_outline,
            children: [
              AppTextField(
                label: l10n.contractFieldExclusivityMonths,
                controller: _exMonths,
                keyboardType: TextInputType.number,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalInt(v, min: 0, max: 120),
                ),
                errorText: server('exclusivityMonths'),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.contractFieldExclusivityNote),
                controller: _exNote,
                maxLines: 2,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 300),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
