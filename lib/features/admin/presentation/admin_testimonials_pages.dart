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
import 'package:yougc/features/content/application/content_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

const List<String> _languages = ['fr', 'en', 'ar'];

String _kindLabel(AppLocalizations l10n, TestimonialKind? kind) =>
    switch (kind) {
      TestimonialKind.BRAND => l10n.ldKindBrand,
      TestimonialKind.CREATOR => l10n.ldKindCreator,
      _ => '',
    };

/// Témoignages de l'accueil public (administration) : liste, création,
/// modification, suppression. Un témoignage n'est publiable qu'avec l'accord
/// confirmé de la personne : l'écran le rappelle, le serveur le vérifie.
class AdminTestimonialsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminTestimonialsPage> createState() =>
      _AdminTestimonialsPageState();
}

class _AdminTestimonialsPageState extends ConsumerState<AdminTestimonialsPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(testimonialActionsProvider.notifier).reset();
      }),
    );
  }

  Future<void> _delete(TestimonialAdminView t) async {
    final l10n = AppLocalizations.of(context);
    final id = t.id;
    if (id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: l10n.ldAdminDeleteTitle,
      body: l10n.ldAdminDeleteBody,
      confirmLabel: l10n.commonDelete,
      destructive: true,
    );
    if (ok) await ref.read(testimonialActionsProvider.notifier).delete(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(testimonialActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.ldAdminTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.adminTestimonialNew)),
        icon: const Icon(Icons.add),
        label: Text(l10n.ldAdminNew),
      ),
      body: AsyncValueView<List<TestimonialAdminView>>(
        value: ref.watch(adminTestimonialsProvider),
        onRetry: () => ref.invalidate(adminTestimonialsProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          message: l10n.ldAdminEmpty,
          icon: Icons.format_quote_rounded,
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
                        title: t.authorName ?? '',
                        subtitle:
                            '${_kindLabel(l10n, t.kind)} · '
                            '${(t.language ?? '').toUpperCase()}\n'
                            '${t.quote ?? ''}',
                        badge: (t.published ?? false)
                            ? null
                            : StatusBadge(
                                label: l10n.adminContentDraft,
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
                                      AppRoutes.adminTestimonial(t.id!),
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

/// Création ou modification d'un témoignage ([testimonialId] renseigné).
class AdminTestimonialFormPage extends ConsumerStatefulWidget {
  const new({this.testimonialId, super.key});

  final String? testimonialId;

  @override
  ConsumerState<AdminTestimonialFormPage> createState() =>
      _AdminTestimonialFormPageState();
}

class _AdminTestimonialFormPageState
    extends ConsumerState<AdminTestimonialFormPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(testimonialActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.testimonialId != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? l10n.ldAdminEdit : l10n.ldAdminNew)),
      body: editing
          ? AsyncValueView<List<TestimonialAdminView>>(
              value: ref.watch(adminTestimonialsProvider),
              onRetry: () => ref.invalidate(adminTestimonialsProvider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (list) {
                final t = list
                    .where((x) => x.id == widget.testimonialId)
                    .firstOrNull;
                if (t == null) {
                  return EmptyView(
                    message: l10n.errorNotFound,
                    icon: Icons.format_quote_rounded,
                  );
                }
                return _TestimonialForm(existing: t);
              },
            )
          : const _TestimonialForm(),
    );
  }
}

class _TestimonialForm extends ConsumerStatefulWidget {
  const new({this.existing});

  final TestimonialAdminView? existing;

  @override
  ConsumerState<_TestimonialForm> createState() => _TestimonialFormState();
}

class _TestimonialFormState extends ConsumerState<_TestimonialForm> {
  final _formKey = GlobalKey<FormState>();
  late final _author = TextEditingController(text: widget.existing?.authorName);
  late final _label = TextEditingController(text: widget.existing?.authorLabel);
  late final _quote = TextEditingController(text: widget.existing?.quote);
  late final _photo = TextEditingController(text: widget.existing?.photoUrl);
  late final _order = TextEditingController(
    text: '${widget.existing?.sortOrder ?? 100}',
  );
  late TestimonialKind _kind = widget.existing?.kind ?? TestimonialKind.BRAND;
  late String _language = widget.existing?.language ?? 'fr';
  late bool _consent = widget.existing?.consentConfirmed ?? false;
  late bool _published = widget.existing?.published ?? false;

  bool get _editing => widget.existing != null;

  @override
  void dispose() {
    for (final c in [_author, _label, _quote, _photo, _order]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _optional(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final request = TestimonialRequest(
      language: _language,
      kind: _kind,
      authorName: _author.text.trim(),
      authorLabel: _optional(_label),
      quote: _quote.text.trim(),
      photoUrl: _optional(_photo),
      consentConfirmed: _consent,
      published: _published,
      sortOrder: int.tryParse(_order.text.trim()) ?? 100,
    );
    final actions = ref.read(testimonialActionsProvider.notifier);
    final id = widget.existing?.id;
    final ok = id == null
        ? await actions.create(request)
        : await actions.update(id, request);
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).ldAdminSaved)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminTestimonials);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(testimonialActionsProvider);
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
            title: l10n.ldAdminSectionPerson,
            icon: Icons.person_outline_rounded,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.ldAdminKind, style: context.text.labelLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final k in const [
                        TestimonialKind.BRAND,
                        TestimonialKind.CREATOR,
                      ])
                        ChoiceChip(
                          label: Text(_kindLabel(l10n, k)),
                          selected: _kind == k,
                          onSelected: (_) => setState(() => _kind = k),
                        ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.adminContentLanguage,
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
                          // La langue ne change plus après création.
                          enabled: !_editing,
                        ),
                    ],
                    selected: {_language},
                    onSelectionChanged: (s) =>
                        setState(() => _language = s.first),
                  ),
                ],
              ),
              AppTextField(
                label: l10n.ldAdminAuthor,
                controller: _author,
                maxLength: 120,
                validator: validatorFor(l10n, FormValidators.requiredText),
              ),
              AppTextField(
                label: l10n.ldAdminLabel,
                controller: _label,
                maxLength: 160,
              ),
              AppTextField(
                label: l10n.ldAdminPhoto,
                controller: _photo,
                helperText: l10n.ldAdminPhotoHelp,
                keyboardType: TextInputType.url,
                maxLength: 500,
                // Aide à la saisie : le serveur revérifie le lien.
                validator: (v) {
                  final t = v?.trim() ?? '';
                  return t.isEmpty || t.startsWith('https://')
                      ? null
                      : l10n.ldAdminPhotoInvalid;
                },
              ),
            ],
          ),
          FormSection(
            title: l10n.ldAdminSectionQuote,
            icon: Icons.format_quote_rounded,
            children: [
              AppTextField(
                label: l10n.ldAdminQuote,
                controller: _quote,
                maxLines: 5,
                maxLength: 500,
                validator: (v) =>
                    (v?.trim() ?? '').isEmpty ? l10n.fieldRequired : null,
              ),
            ],
          ),
          FormSection(
            title: l10n.adminContentSectionDisplay,
            icon: Icons.tune,
            children: [
              AppTextField(
                label: l10n.adminContentOrder,
                controller: _order,
                keyboardType: TextInputType.number,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredInt(v, min: 0, max: 100000),
                ),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(l10n.ldAdminConsent),
                subtitle: Text(l10n.ldAdminConsentHelp),
                value: _consent,
                onChanged: (v) => setState(() {
                  _consent = v ?? false;
                  // Aide : sans accord on ne propose pas de publier.
                  if (!_consent) _published = false;
                }),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.ldAdminPublished),
                value: _published,
                onChanged: _consent
                    ? (v) => setState(() => _published = v)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
