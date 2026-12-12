import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/enrichment/application/enrichment_providers.dart';
import 'package:yougc/features/enrichment/domain/enrichment_labels.dart';
import 'package:yougc/features/enrichment/presentation/creator_enrichment_section.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Le créateur décrit son expérience : compétences, langues, secteurs, vidéo,
/// certifications et études de cas. Les chiffres et badges ne s'éditent pas :
/// le serveur les calcule.
class EnrichmentEditPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<EnrichmentEditPage> createState() => _EnrichmentEditPageState();
}

class _EnrichmentEditPageState extends ConsumerState<EnrichmentEditPage> {
  @override
  void initState() {
    super.initState();
    // L'état des actions est partagé : on repart d'un écran propre.
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(enrichmentActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final own = ref.watch(ownCreatorProfileProvider);
    // Garde le contrôleur d'actions en vie pendant que l'écran est ouvert.
    ref.watch(enrichmentActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.enrichEditTitle)),
      body: AsyncValueView<CreatorView>(
        value: own,
        onRetry: () => ref.invalidate(ownCreatorProfileProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (creator) => _Loaded(creatorId: creator.id ?? ''),
      ),
    );
  }
}

class _Loaded extends ConsumerWidget {
  const new({required this.creatorId});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = creatorEnrichmentProvider(creatorId);
    return AsyncValueView<CreatorEnrichmentView>(
      value: ref.watch(provider),
      onRetry: () => ref.invalidate(provider),
      errorMessage: (e) => errorMessageOf(l10n, e),
      data: (view) => FormLayout(
        header: Consumer(
          builder: (context, ref, _) {
            final failure = ref.watch(enrichmentActionsProvider).failure;
            if (failure == null) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: FailureBanner(failure: failure),
            );
          },
        ),
        children: [
          FormSection(
            title: l10n.enrichBasicsTitle,
            icon: Icons.auto_awesome_outlined,
            children: [_BasicsForm(view: view)],
          ),
          FormSection(
            title: l10n.enrichCertifications,
            icon: Icons.workspace_premium_outlined,
            children: [
              _CertificationsEditor(items: view.certifications ?? const []),
            ],
          ),
          FormSection(
            title: l10n.enrichCaseStudies,
            icon: Icons.work_outline,
            children: [_CaseStudiesEditor(items: view.caseStudies ?? const [])],
          ),
        ],
      ),
    );
  }
}

class _BasicsForm extends ConsumerStatefulWidget {
  const new({required this.view});

  final CreatorEnrichmentView view;

  @override
  ConsumerState<_BasicsForm> createState() => _BasicsFormState();
}

class _BasicsFormState extends ConsumerState<_BasicsForm> {
  final _formKey = GlobalKey<FormState>();
  late final _skills = TextEditingController(
    text: (widget.view.skills ?? const <String>[]).join(', '),
  );
  late final _video = TextEditingController(text: widget.view.introVideoUrl);
  late final _turnaround = TextEditingController(
    text: widget.view.turnaroundDays?.toString() ?? '',
  );
  late final Set<String> _languages = {...?widget.view.languages};
  late final Set<Sector> _sectors = {...?widget.view.sectors}
    ..remove(Sector.unknownDefaultOpenApi);

  @override
  void dispose() {
    _skills.dispose();
    _video.dispose();
    _turnaround.dispose();
    super.dispose();
  }

  List<String> get _skillList => [
    for (final s in _skills.text.split(RegExp('[,،;\n]')))
      if (s.trim().isNotEmpty) s.trim(),
  ];

  String? _skillsIssue(AppLocalizations l10n) {
    final skills = _skillList;
    if (skills.length > 20 || skills.any((s) => s.length > 40)) {
      return l10n.fieldTooLong;
    }
    return null;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final ok = await ref
        .read(enrichmentActionsProvider.notifier)
        .saveBasics(
          EnrichmentUpdate(
            skills: _skillList,
            languages: _languages.toList()..sort(),
            sectors: _sectors.toList(),
            introVideoUrl: _video.text.trim().isEmpty
                ? null
                : _video.text.trim(),
            turnaroundDays: int.tryParse(_turnaround.text.trim()),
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
    final state = ref.watch(enrichmentActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            label: l10n.enrichSkillsField,
            helperText: l10n.enrichSkillsHelp,
            controller: _skills,
            maxLines: 2,
            validator: (_) => _skillsIssue(l10n),
            errorText: server('skills'),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.enrichLanguagesField, style: context.text.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final code in spokenLanguageCodes)
                FilterChip(
                  label: Text(spokenLanguageLabel(l10n, code)),
                  selected: _languages.contains(code),
                  onSelected: (on) => setState(() {
                    on ? _languages.add(code) : _languages.remove(code);
                  }),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.enrichSectorsField, style: context.text.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final sector in selectableSectors)
                FilterChip(
                  label: Text(sectorLabel(l10n, sector)),
                  selected: _sectors.contains(sector),
                  onSelected: (on) => setState(() {
                    if (on && _sectors.length >= 8) return;
                    on ? _sectors.add(sector) : _sectors.remove(sector);
                  }),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            label: l10n.fieldOptional(l10n.enrichVideoField),
            controller: _video,
            keyboardType: TextInputType.url,
            validator: validatorFor(l10n, FormValidators.optionalUrl),
            errorText: server('introVideoUrl'),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppTextField(
            label: l10n.fieldOptional(l10n.enrichTurnaroundField),
            controller: _turnaround,
            keyboardType: TextInputType.number,
            validator: validatorFor(l10n, FormValidators.optionalInt),
            errorText: server('turnaroundDays'),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton(
            label: l10n.commonSave,
            isLoading: state.isSubmitting,
            expand: true,
            onPressed: () => unawaited(_save()),
          ),
        ],
      ),
    );
  }
}

class _CertificationsEditor extends ConsumerWidget {
  const new({required this.items});

  final List<CertificationView> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final actions = ref.read(enrichmentActionsProvider.notifier);

    Future<void> add() async {
      final request = await showDialog<CertificationRequest>(
        context: context,
        builder: (_) => const _CertificationDialog(),
      );
      if (request != null) await actions.addCertification(request);
    }

    Future<void> remove(CertificationView item) async {
      final id = item.id;
      if (id == null) return;
      final ok = await showConfirmDialog(
        context,
        title: l10n.enrichDeleteTitle,
        body: l10n.enrichDeleteBody,
        confirmLabel: l10n.commonDelete,
        destructive: true,
      );
      if (ok) await actions.deleteCertification(id);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (items.isEmpty) Text(l10n.enrichCertsEmpty),
        for (final item in items)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.workspace_premium_outlined),
            title: Text(item.name ?? ''),
            subtitle: Text(
              [
                if (item.issuer != null && item.issuer!.isNotEmpty)
                  item.issuer!,
                if (item.year != null) '${item.year}',
              ].join(' · '),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.commonDelete,
              onPressed: () => unawaited(remove(item)),
            ),
          ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppButton(
            label: l10n.enrichCertAdd,
            icon: Icons.add,
            variant: AppButtonVariant.text,
            onPressed: () => unawaited(add()),
          ),
        ),
      ],
    );
  }
}

class _CertificationDialog extends StatefulWidget {
  const new();

  @override
  State<_CertificationDialog> createState() => _CertificationDialogState();
}

class _CertificationDialogState extends State<_CertificationDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _issuer = TextEditingController();
  final _year = TextEditingController();
  final _url = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _issuer.dispose();
    _year.dispose();
    _url.dispose();
    super.dispose();
  }

  String? _opt(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      CertificationRequest(
        name: _name.text.trim(),
        issuer: _opt(_issuer),
        year: int.tryParse(_year.text.trim()),
        credentialUrl: _opt(_url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.enrichCertAdd),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.enrichCertName,
                controller: _name,
                autofocus: true,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCertIssuer),
                controller: _issuer,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCertYear),
                controller: _year,
                keyboardType: TextInputType.number,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalInt(v, min: 1970, max: 2100),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCertUrl),
                controller: _url,
                keyboardType: TextInputType.url,
                validator: validatorFor(l10n, FormValidators.optionalUrl),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.commonAdd)),
      ],
    );
  }
}

class _CaseStudiesEditor extends ConsumerWidget {
  const new({required this.items});

  final List<CaseStudyView> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final actions = ref.read(enrichmentActionsProvider.notifier);

    Future<void> edit([CaseStudyView? existing]) async {
      final request = await showDialog<CaseStudyRequest>(
        context: context,
        builder: (_) => _CaseStudyDialog(existing: existing),
      );
      if (request == null) return;
      final id = existing?.id;
      if (id == null) {
        await actions.addCaseStudy(request);
      } else {
        await actions.updateCaseStudy(id, request);
      }
    }

    Future<void> remove(CaseStudyView item) async {
      final id = item.id;
      if (id == null) return;
      final ok = await showConfirmDialog(
        context,
        title: l10n.enrichDeleteTitle,
        body: l10n.enrichDeleteBody,
        confirmLabel: l10n.commonDelete,
        destructive: true,
      );
      if (ok) await actions.deleteCaseStudy(id);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (items.isEmpty) Text(l10n.enrichCasesEmpty),
        for (final item in items)
          CaseStudyCard(
            item: item,
            actions: Wrap(
              spacing: AppSpacing.sm,
              children: [
                AppButton(
                  label: l10n.commonEdit,
                  icon: Icons.edit_outlined,
                  variant: AppButtonVariant.text,
                  onPressed: () => unawaited(edit(item)),
                ),
                AppButton(
                  label: l10n.commonDelete,
                  icon: Icons.delete_outline,
                  variant: AppButtonVariant.text,
                  onPressed: () => unawaited(remove(item)),
                ),
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppButton(
            label: l10n.enrichCaseAdd,
            icon: Icons.add,
            variant: AppButtonVariant.text,
            onPressed: () => unawaited(edit()),
          ),
        ),
      ],
    );
  }
}

class _CaseStudyDialog extends StatefulWidget {
  const new({this.existing});

  final CaseStudyView? existing;

  @override
  State<_CaseStudyDialog> createState() => _CaseStudyDialogState();
}

class _CaseStudyDialogState extends State<_CaseStudyDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _client = TextEditingController(text: widget.existing?.clientName);
  late final _challenge = TextEditingController(
    text: widget.existing?.challenge,
  );
  late final _solution = TextEditingController(text: widget.existing?.solution);
  late final _result = TextEditingController(text: widget.existing?.result);
  late final _link = TextEditingController(text: widget.existing?.linkUrl);

  @override
  void dispose() {
    for (final c in [_title, _client, _challenge, _solution, _result, _link]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      CaseStudyRequest(
        title: _title.text.trim(),
        clientName: _opt(_client),
        challenge: _opt(_challenge),
        solution: _opt(_solution),
        result: _opt(_result),
        linkUrl: _opt(_link),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    FormFieldValidator<String> longText() => validatorFor(
      l10n,
      (v) => FormValidators.optionalText(v, maxLength: 1000),
    );
    return AlertDialog(
      title: Text(
        widget.existing == null ? l10n.enrichCaseAdd : l10n.enrichCaseEdit,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.enrichCaseTitleField,
                controller: _title,
                autofocus: true,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCaseClientField),
                controller: _client,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 120),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCaseChallengeField),
                controller: _challenge,
                maxLines: 3,
                validator: longText(),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCaseSolutionField),
                controller: _solution,
                maxLines: 3,
                validator: longText(),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCaseResultField),
                controller: _result,
                maxLines: 3,
                validator: longText(),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: l10n.fieldOptional(l10n.enrichCaseLinkField),
                controller: _link,
                keyboardType: TextInputType.url,
                validator: validatorFor(l10n, FormValidators.optionalUrl),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(
            widget.existing == null ? l10n.commonAdd : l10n.commonSave,
          ),
        ),
      ],
    );
  }
}
