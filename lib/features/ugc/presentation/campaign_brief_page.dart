import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Brief de la campagne : généré par l'IA à partir des réponses de
/// l'assistant (ou d'un modèle de repli), puis **entièrement modifiable**.
/// Le serveur le verrouille à l'envoi des premières offres (`BRIEF_LOCKED`).
class CampaignBriefPage extends ConsumerStatefulWidget {
  const new({required this.campaignId, super.key});

  final String campaignId;

  @override
  ConsumerState<CampaignBriefPage> createState() => _CampaignBriefPageState();
}

class _CampaignBriefPageState extends ConsumerState<CampaignBriefPage> {
  /// La marque veut écrire son brief : formulaire vide, rien d'enregistré
  /// avant « Enregistrer ».
  bool _manual = false;

  /// Change quand le brief est remplacé (régénération) : les champs repartent
  /// du nouveau texte. Un simple enregistrement ne change rien (le saisi reste).
  int _version = 0;

  @override
  Widget build(BuildContext context) {
    final campaignId = widget.campaignId;
    final l10n = AppLocalizations.of(context);
    final brief = ref.watch(campaignBriefProvider(campaignId));
    final campaign = ref.watch(campaignProvider(campaignId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ugcBriefTitle)),
      body: AsyncValueView<UgcBriefView?>(
        value: brief,
        onRetry: () => ref.invalidate(campaignBriefProvider(campaignId)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (view) => view == null && !_manual
            ? SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppBreakpoints.contentMax,
                    ),
                    child: _NoBrief(
                      campaignId: campaignId,
                      onWrite: () => setState(() => _manual = true),
                    ),
                  ),
                ),
              )
            : _BriefForm(
                key: ValueKey(_version),
                campaignId: campaignId,
                onReplaced: () => setState(() => _version++),
                brief: view ?? UgcBriefView(),
                locked: campaign.value?.status != CampaignStatus.SETUP,
              ),
      ),
    );
  }
}

class _NoBrief extends ConsumerWidget {
  const new({required this.campaignId, required this.onWrite});

  final String campaignId;
  final VoidCallback onWrite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(campaignActionsProvider(campaignId));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.ugcBriefTitle, style: context.text.headlineSmall),
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.ugcBriefIntro),
        const SizedBox(height: AppSpacing.xl),
        FailureBanner(failure: action.failure),
        AppButton(
          label: l10n.ugcBriefGenerate,
          icon: Icons.auto_awesome_outlined,
          isLoading: action.isSubmitting,
          expand: true,
          onPressed: () => unawaited(
            ref
                .read(campaignActionsProvider(campaignId).notifier)
                .generateBrief(),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.ugcBriefWrite,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: action.isSubmitting ? null : onWrite,
        ),
      ],
    );
  }
}

/// Une ligne de livrable du brief, modifiable.
class _DeliverableDraft {
  new({
    required this.format,
    required this.count,
    required this.duration,
    this.platform,
  });

  factory from(Map<String, Object> json) {
    final raw = json['platform'];
    return _DeliverableDraft(
      format: TextEditingController(text: '${json['format'] ?? ''}'),
      count: TextEditingController(text: '${json['count'] ?? ''}'),
      duration: TextEditingController(text: '${json['durationSeconds'] ?? ''}'),
      platform: raw is String
          ? SocialPlatform.values
                .where((p) => p.name == raw)
                .cast<SocialPlatform?>()
                .firstOrNull
          : null,
    );
  }

  final TextEditingController format;
  final TextEditingController count;
  final TextEditingController duration;
  SocialPlatform? platform;

  void dispose() {
    format.dispose();
    count.dispose();
    duration.dispose();
  }

  BriefDeliverable? toApi() {
    final name = format.text.trim();
    if (name.isEmpty) return null;
    return BriefDeliverable(
      format: name,
      count: int.tryParse(count.text.trim()),
      durationSeconds: int.tryParse(duration.text.trim()),
      platform: platform,
    );
  }
}

class _BriefForm extends ConsumerStatefulWidget {
  const new({
    required this.campaignId,
    required this.brief,
    required this.locked,
    required this.onReplaced,
    super.key,
  });

  final String campaignId;
  final UgcBriefView brief;
  final bool locked;

  /// Le serveur a remplacé le brief : l'écran reprend ses champs.
  final VoidCallback onReplaced;

  @override
  ConsumerState<_BriefForm> createState() => _BriefFormState();
}

class _BriefFormState extends ConsumerState<_BriefForm> {
  late final TextEditingController _text = TextEditingController(
    text: widget.brief.text ?? '',
  );
  late final TextEditingController _tone = TextEditingController(
    text: widget.brief.tone ?? '',
  );
  late final TextEditingController _guidelines = TextEditingController(
    text: widget.brief.guidelines ?? '',
  );
  late final List<_DeliverableDraft> _deliverables = [
    for (final d in widget.brief.deliverables ?? const <Map<String, Object>>[])
      _DeliverableDraft.from(d),
  ];
  bool _textMissing = false;
  bool _saved = false;

  @override
  void dispose() {
    _text.dispose();
    _tone.dispose();
    _guidelines.dispose();
    for (final d in _deliverables) {
      d.dispose();
    }
    super.dispose();
  }

  BriefUpdate? _build() {
    final text = _text.text.trim();
    if (text.isEmpty) {
      setState(() => _textMissing = true);
      return null;
    }
    String? clean(String s) => s.trim().isEmpty ? null : s.trim();
    return BriefUpdate(
      text: text,
      tone: clean(_tone.text),
      guidelines: clean(_guidelines.text),
      deliverables: [for (final d in _deliverables) ?d.toApi()],
    );
  }

  Future<bool> _save() async {
    final update = _build();
    if (update == null) return false;
    final ok = await ref
        .read(campaignActionsProvider(widget.campaignId).notifier)
        .saveBrief(update);
    if (mounted) setState(() => _saved = ok);
    return ok;
  }

  Future<void> _regenerate() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.ugcBriefRegenerateTitle),
        content: Text(l10n.ugcBriefRegenerateBody),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.ugcBriefGenerate,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final replaced = await ref
        .read(campaignActionsProvider(widget.campaignId).notifier)
        .generateBrief();
    if (replaced) widget.onReplaced();
  }

  Future<void> _continue() async {
    if (!widget.locked && !await _save()) return;
    if (mounted) context.go(AppRoutes.brandUgcShortlist(widget.campaignId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(campaignActionsProvider(widget.campaignId));
    final busy = action.isSubmitting;
    final generatedBy = widget.brief.generatedBy;
    final editable = !widget.locked;

    return FormLayout(
      header: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.ugcBriefTitle,
                style: context.text.headlineSmall,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              generatedBy == UgcBriefSource.AI
                  ? l10n.ugcBriefByAi
                  : l10n.ugcBriefManual,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
            if (!editable) ...[
              const SizedBox(height: AppSpacing.md),
              SuccessBanner(message: l10n.ugcBriefLocked),
            ],
          ],
        ),
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FailureBanner(failure: action.failure),
          if (_saved && action.failure == null)
            SuccessBanner(message: l10n.ugcBriefSaved),
          const SizedBox(height: AppSpacing.sm),
          if (editable) ...[
            AppButton(
              label: l10n.ugcSave,
              variant: AppButtonVariant.secondary,
              expand: true,
              isLoading: busy,
              onPressed: () => unawaited(_save()),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          AppButton(
            label: l10n.ugcBriefContinue,
            expand: true,
            onPressed: busy ? null : () => unawaited(_continue()),
          ),
        ],
      ),
      children: [
        FormSection(
          title: l10n.ugcBriefSectionContent,
          icon: Icons.edit_note_outlined,
          children: [
            AppTextField(
              label: l10n.ugcBriefText,
              controller: _text,
              maxLines: 8,
              maxLength: 8000,
              enabled: editable,
              errorText: _textMissing ? l10n.fieldRequired : null,
              onChanged: (_) => setState(() {
                _textMissing = false;
                _saved = false;
              }),
            ),
            AppTextField(
              label: l10n.ugcFieldTone,
              controller: _tone,
              maxLength: 50,
              enabled: editable,
              onChanged: (_) => setState(() => _saved = false),
            ),
            AppTextField(
              label: l10n.ugcBriefGuidelines,
              controller: _guidelines,
              maxLines: 5,
              maxLength: 4000,
              enabled: editable,
              onChanged: (_) => setState(() => _saved = false),
            ),
            if (editable)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppButton(
                  label: l10n.ugcBriefRegenerate,
                  icon: Icons.auto_awesome_outlined,
                  variant: AppButtonVariant.text,
                  onPressed: busy ? null : () => unawaited(_regenerate()),
                ),
              ),
          ],
        ),
        FormSection(
          title: l10n.ugcBriefDeliverables,
          icon: Icons.video_library_outlined,
          children: [
            for (var i = 0; i < _deliverables.length; i++)
              _DeliverableRow(
                draft: _deliverables[i],
                enabled: editable,
                onChanged: () => setState(() => _saved = false),
                onRemove: () => setState(() {
                  _deliverables.removeAt(i).dispose();
                  _saved = false;
                }),
              ),
            if (editable && _deliverables.length < 20)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppButton(
                  label: l10n.ugcBriefAddDeliverable,
                  icon: Icons.add,
                  variant: AppButtonVariant.text,
                  onPressed: () => setState(
                    () => _deliverables.add(
                      _DeliverableDraft(
                        format: TextEditingController(),
                        count: TextEditingController(text: '1'),
                        duration: TextEditingController(),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _DeliverableRow extends StatelessWidget {
  const new({
    required this.draft,
    required this.enabled,
    required this.onChanged,
    required this.onRemove,
  });

  final _DeliverableDraft draft;
  final bool enabled;
  final VoidCallback onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              label: l10n.ugcBriefFormat,
              controller: draft.format,
              maxLength: 100,
              enabled: enabled,
              onChanged: (_) => onChanged(),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppTextField(
                    label: l10n.ugcBriefCount,
                    controller: draft.count,
                    keyboardType: TextInputType.number,
                    enabled: enabled,
                    onChanged: (_) => onChanged(),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AppTextField(
                    label: l10n.ugcBriefDuration,
                    controller: draft.duration,
                    keyboardType: TextInputType.number,
                    enabled: enabled,
                    onChanged: (_) => onChanged(),
                  ),
                ),
              ],
            ),
            if (enabled)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: IconButton(
                  tooltip: l10n.ugcBriefRemoveDeliverable,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: onRemove,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
