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

const List<ContentKind> _kinds = [
  ContentKind.LEGAL,
  ContentKind.FAQ,
  ContentKind.ARTICLE,
  ContentKind.ROLE_PAGE,
];

const List<String> _languages = ['fr', 'en', 'ar'];

String _kindLabel(AppLocalizations l10n, ContentKind? kind) => switch (kind) {
  ContentKind.LEGAL => l10n.adminContentKindLegal,
  ContentKind.FAQ => l10n.adminContentKindFaq,
  ContentKind.ARTICLE => l10n.adminContentKindArticle,
  ContentKind.ROLE_PAGE => l10n.adminContentKindRole,
  _ => l10n.contentCategoryAll,
};

/// Contenu public (administration) : liste par famille, création,
/// modification, suppression. Une page non publiée n'est visible que d'ici.
class AdminContentPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminContentPage> createState() => _AdminContentPageState();
}

class _AdminContentPageState extends ConsumerState<AdminContentPage> {
  ContentKind? _kind;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(contentActionsProvider.notifier).reset();
      }),
    );
  }

  Future<void> _delete(ContentPageView p) async {
    final l10n = AppLocalizations.of(context);
    final id = p.id;
    if (id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: l10n.adminContentDeleteTitle,
      body: l10n.adminContentDeleteBody,
      confirmLabel: l10n.commonDelete,
      destructive: true,
    );
    if (ok) await ref.read(contentActionsProvider.notifier).delete(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = adminContentProvider(_kind);
    final state = ref.watch(contentActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminContentTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(context.push(AppRoutes.adminContentNew)),
        icon: const Icon(Icons.add),
        label: Text(l10n.adminContentNew),
      ),
      body: Column(
        children: [
          AdminFilterChips<ContentKind?>(
            options: [
              (null, l10n.contentCategoryAll),
              for (final k in _kinds) (k, _kindLabel(l10n, k)),
            ],
            selected: _kind,
            onSelected: (k) => setState(() => _kind = k),
          ),
          Expanded(
            child: AsyncValueView<List<ContentPageView>>(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              isEmpty: (list) => list.isEmpty,
              empty: EmptyView(
                message: l10n.adminContentEmpty,
                icon: Icons.article_outlined,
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
                          for (final p in list)
                            AdminCard(
                              title: p.title ?? '',
                              subtitle:
                                  '${_kindLabel(l10n, p.kind)} · '
                                  '${p.slug ?? ''} · '
                                  '${(p.language ?? '').toUpperCase()}',
                              badge: (p.published ?? false)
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
                                  onPressed: p.id == null
                                      ? null
                                      : () => unawaited(
                                          context.push(
                                            AppRoutes.adminContentPage(p.id!),
                                          ),
                                        ),
                                ),
                                AppButton(
                                  label: l10n.commonDelete,
                                  icon: Icons.delete_outline,
                                  variant: AppButtonVariant.text,
                                  onPressed: state.isSubmitting
                                      ? null
                                      : () => unawaited(_delete(p)),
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
          ),
        ],
      ),
    );
  }
}

/// Création ou modification d'une page ([pageId] renseigné).
class AdminContentFormPage extends ConsumerStatefulWidget {
  const new({this.pageId, super.key});

  final String? pageId;

  @override
  ConsumerState<AdminContentFormPage> createState() =>
      _AdminContentFormPageState();
}

class _AdminContentFormPageState extends ConsumerState<AdminContentFormPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(contentActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.pageId != null;
    final provider = adminContentProvider(null);
    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l10n.adminContentEdit : l10n.adminContentNew),
      ),
      body: editing
          ? AsyncValueView<List<ContentPageView>>(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (list) {
                final p = list.where((x) => x.id == widget.pageId).firstOrNull;
                if (p == null) {
                  return EmptyView(
                    message: l10n.errorNotFound,
                    icon: Icons.article_outlined,
                  );
                }
                return _ContentForm(existing: p);
              },
            )
          : const _ContentForm(),
    );
  }
}

class _ContentForm extends ConsumerStatefulWidget {
  const new({this.existing});

  final ContentPageView? existing;

  @override
  ConsumerState<_ContentForm> createState() => _ContentFormState();
}

class _ContentFormState extends ConsumerState<_ContentForm> {
  final _formKey = GlobalKey<FormState>();
  late final _slug = TextEditingController(text: widget.existing?.slug);
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _summary = TextEditingController(text: widget.existing?.summary);
  late final _body = TextEditingController(text: widget.existing?.body);
  late final _category = TextEditingController(text: widget.existing?.category);
  late final _order = TextEditingController(
    text: '${widget.existing?.sortOrder ?? 100}',
  );
  late ContentKind _kind = widget.existing?.kind ?? ContentKind.FAQ;
  late String _language = widget.existing?.language ?? 'fr';
  late bool _published = widget.existing?.published ?? true;

  bool get _editing => widget.existing != null;

  @override
  void dispose() {
    _slug.dispose();
    _title.dispose();
    _summary.dispose();
    _body.dispose();
    _category.dispose();
    _order.dispose();
    super.dispose();
  }

  String? _optional(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final request = ContentPageRequest(
      kind: _kind,
      slug: _slug.text.trim(),
      language: _language,
      title: _title.text.trim(),
      summary: _optional(_summary),
      body: _body.text.trim(),
      category: _optional(_category),
      sortOrder: int.tryParse(_order.text.trim()) ?? 100,
      published: _published,
    );
    final actions = ref.read(contentActionsProvider.notifier);
    final id = widget.existing?.id;
    final ok = id == null
        ? await actions.create(request)
        : await actions.update(id, request);
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adminContentSaved)),
    );
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.adminContent);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(contentActionsProvider);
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
            title: l10n.adminContentSectionIdentity,
            icon: Icons.article_outlined,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.adminContentKind, style: context.text.labelLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final k in _kinds)
                        ChoiceChip(
                          label: Text(_kindLabel(l10n, k)),
                          selected: _kind == k,
                          // Famille, identifiant et langue ne changent plus.
                          // La puce choisie reste active : désactivée, elle
                          // s'afficherait en grisé.
                          onSelected: _editing && _kind != k
                              ? null
                              : (_) {
                                  if (!_editing) setState(() => _kind = k);
                                },
                        ),
                    ],
                  ),
                ],
              ),
              AppTextField(
                label: l10n.adminContentSlug,
                controller: _slug,
                helperText: l10n.adminContentSlugHelp,
                maxLength: 80,
                enabled: !_editing,
                validator: (v) {
                  final text = v?.trim() ?? '';
                  if (text.isEmpty) return l10n.fieldRequired;
                  return RegExp(r'^[A-Za-z0-9][A-Za-z0-9_-]*$').hasMatch(text)
                      ? null
                      : l10n.adminContentSlug;
                },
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
                          enabled: !_editing,
                        ),
                    ],
                    selected: {_language},
                    onSelectionChanged: (s) =>
                        setState(() => _language = s.first),
                  ),
                ],
              ),
            ],
          ),
          FormSection(
            title: l10n.adminContentSectionText,
            icon: Icons.description_outlined,
            children: [
              AppTextField(
                label: l10n.adminContentTitleField,
                controller: _title,
                maxLength: 200,
                validator: validatorFor(l10n, FormValidators.requiredText),
              ),
              AppTextField(
                label: l10n.adminContentSummary,
                controller: _summary,
                maxLength: 400,
                maxLines: 2,
              ),
              AppTextField(
                label: l10n.adminContentBody,
                controller: _body,
                helperText: l10n.adminContentBodyHelp,
                maxLines: 14,
                maxLength: 40000,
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
                label: l10n.adminContentCategory,
                controller: _category,
                maxLength: 30,
              ),
              AppTextField(
                label: l10n.adminContentOrder,
                controller: _order,
                keyboardType: TextInputType.number,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredInt(v, min: 0, max: 100000),
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.adminContentPublished),
                value: _published,
                onChanged: (v) => setState(() => _published = v),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
