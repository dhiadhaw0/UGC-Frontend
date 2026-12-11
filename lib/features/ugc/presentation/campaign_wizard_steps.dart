import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/ugc/application/campaign_wizard_controller.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/campaign_draft.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Étapes de l'assistant de campagne (une question par écran).

class _Header extends StatelessWidget {
  const new({required this.title, this.hint});

  final String title;
  final String? hint;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.text.headlineSmall),
        ),
        if (hint != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            hint!,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    ),
  );
}

/// Champ texte dont la valeur vit dans le brouillon : le contrôleur suit les
/// changements venus d'ailleurs (puces de suggestion) sans perdre le curseur.
class _Field extends StatefulWidget {
  const new({
    required this.label,
    required this.value,
    required this.onChanged,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.errorText,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final int maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final String? errorText;

  @override
  State<_Field> createState() => _FieldState();
}

class _FieldState extends State<_Field> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value,
  );

  @override
  void didUpdateWidget(_Field oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) _controller.text = widget.value;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppTextField(
    label: widget.label,
    controller: _controller,
    onChanged: widget.onChanged,
    maxLines: widget.maxLines,
    maxLength: widget.maxLength,
    keyboardType: widget.keyboardType,
    errorText: widget.errorText,
  );
}

/// Saisie de valeurs courtes (formats, pays) : puces supprimables et
/// suggestions.
class _TokenInput extends StatefulWidget {
  const new({
    required this.label,
    required this.values,
    required this.onChanged,
    required this.maxItems,
    this.suggestions = const [],
    this.normalize,
    this.validate,
  });

  final String label;
  final List<String> values;
  final ValueChanged<List<String>> onChanged;
  final int maxItems;
  final List<String> suggestions;
  final String Function(String)? normalize;

  /// Message d'erreur si la valeur est refusée, `null` si elle est valable.
  final String? Function(String)? validate;

  @override
  State<_TokenInput> createState() => _TokenInputState();
}

class _TokenInputState extends State<_TokenInput> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add(String raw) {
    final trimmed = raw.trim();
    final value = widget.normalize?.call(trimmed) ?? trimmed;
    if (value.isEmpty) return;
    final error = widget.validate?.call(value);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    if (!widget.values.contains(value) &&
        widget.values.length < widget.maxItems) {
      widget.onChanged([...widget.values, value]);
    }
    _controller.clear();
    setState(() => _error = null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final free = [
      for (final s in widget.suggestions)
        if (!widget.values.contains(s)) s,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                label: widget.label,
                controller: _controller,
                errorText: _error,
                onSubmitted: _add,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: AppButton(
                label: l10n.ugcAdd,
                variant: AppButtonVariant.secondary,
                onPressed: widget.values.length >= widget.maxItems
                    ? null
                    : () => _add(_controller.text),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final v in widget.values)
              InputChip(
                label: Text(v),
                onDeleted: () => widget.onChanged([
                  for (final x in widget.values)
                    if (x != v) x,
                ]),
              ),
            for (final s in free.take(8))
              ActionChip(label: Text(s), onPressed: () => _add(s)),
          ],
        ),
      ],
    );
  }
}

class _PlanLine extends StatelessWidget {
  const new(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(value, style: context.text.titleSmall),
      ],
    ),
  );
}

// ------------------------------------------------------------- 1. objectif

class ObjectiveStep extends StatelessWidget {
  const new({required this.state, required this.controller, super.key});

  final CampaignWizardState state;
  final CampaignWizardController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final draft = state.draft;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(
          title: l10n.ugcStepObjectiveTitle,
          hint: l10n.ugcStepObjectiveHint,
        ),
        _Field(
          label: l10n.ugcFieldName,
          value: draft.name,
          maxLength: 200,
          onChanged: (v) => controller.update((d) => d.copyWith(name: v)),
        ),
        const SizedBox(height: AppSpacing.md),
        for (final o in const [
          CampaignObjective.AWARENESS,
          CampaignObjective.UGC_CREATION,
          CampaignObjective.CONVERSIONS,
          CampaignObjective.EVENT,
          CampaignObjective.PRODUCT_SEEDING,
        ])
          Card(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            color: draft.objective == o
                ? context.colors.secondaryContainer
                : null,
            child: ListTile(
              minVerticalPadding: AppSpacing.md,
              selected: draft.objective == o,
              leading: Icon(
                draft.objective == o
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
              ),
              title: Text(campaignObjectiveLabel(l10n, o)),
              subtitle: Text(campaignObjectiveHint(l10n, o)),
              onTap: () => controller.update((d) => d.copyWith(objective: o)),
            ),
          ),
      ],
    );
  }
}

// -------------------------------------------------------------- 2. produit

class ProductStep extends StatelessWidget {
  const new({required this.state, required this.controller, super.key});

  final CampaignWizardState state;
  final CampaignWizardController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final draft = state.draft;
    // Sans réponse, le serveur envoie des produits pour une campagne de seeding.
    final ships =
        draft.shipsProduct ??
        draft.objective == CampaignObjective.PRODUCT_SEEDING;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(title: l10n.ugcStepProductTitle, hint: l10n.ugcStepProductHint),
        _Field(
          label: l10n.ugcFieldProductType,
          value: draft.productType,
          maxLength: 100,
          onChanged: (v) =>
              controller.update((d) => d.copyWith(productType: v)),
        ),
        const SizedBox(height: AppSpacing.md),
        _Field(
          label: l10n.ugcFieldProductDescription,
          value: draft.productDescription,
          maxLines: 4,
          maxLength: 4000,
          onChanged: (v) =>
              controller.update((d) => d.copyWith(productDescription: v)),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.ugcFieldShips),
          subtitle: Text(l10n.ugcFieldShipsHint),
          value: ships,
          onChanged: (v) =>
              controller.update((d) => d.copyWith(shipsProduct: v)),
        ),
      ],
    );
  }
}

// ------------------------------------------------------ 3. réseaux, formats

class PlatformsStep extends ConsumerWidget {
  const new({required this.state, required this.controller, super.key});

  final CampaignWizardState state;
  final CampaignWizardController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final draft = state.draft;
    final tags = ref.watch(taxonomyProvider).value?.tags ?? const <TagView>[];
    final suggestions = [
      for (final t in tags)
        if (t.type == TagType.FORMAT && t.value != null) t.value!,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(
          title: l10n.ugcStepPlatformsTitle,
          hint: l10n.ugcStepPlatformsHint,
        ),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final p in const [
              SocialPlatform.INSTAGRAM,
              SocialPlatform.TIKTOK,
              SocialPlatform.YOUTUBE,
            ])
              FilterChip(
                label: Text(socialPlatformLabel(p)),
                selected: draft.platforms.contains(p),
                onSelected: (on) => controller.update(
                  (d) => d.copyWith(
                    platforms: on
                        ? [...d.platforms, p]
                        : [
                            for (final x in d.platforms)
                              if (x != p) x,
                          ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(l10n.ugcFieldFormats, style: context.text.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        _TokenInput(
          label: l10n.ugcFormatAdd,
          values: draft.formats,
          maxItems: 10,
          suggestions: suggestions,
          onChanged: (v) => controller.update((d) => d.copyWith(formats: v)),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------ 4. ton, pays

class ToneStep extends ConsumerWidget {
  const new({required this.state, required this.controller, super.key});

  final CampaignWizardState state;
  final CampaignWizardController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final draft = state.draft;
    final tags = ref.watch(taxonomyProvider).value?.tags ?? const <TagView>[];
    final tones = [
      for (final t in tags)
        if (t.type == TagType.TONE && t.value != null) t.value!,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(title: l10n.ugcStepToneTitle, hint: l10n.ugcStepToneHint),
        _Field(
          label: l10n.ugcFieldTone,
          value: draft.tone,
          maxLength: 50,
          onChanged: (v) => controller.update((d) => d.copyWith(tone: v)),
        ),
        if (tones.isNotEmpty)
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final t in tones.take(8))
                ActionChip(
                  label: Text(t),
                  onPressed: () =>
                      controller.update((d) => d.copyWith(tone: t)),
                ),
            ],
          ),
        const SizedBox(height: AppSpacing.xl),
        Text(l10n.ugcFieldCountries, style: context.text.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        _TokenInput(
          label: l10n.fieldCountry,
          values: draft.countries,
          maxItems: 20,
          normalize: (s) => s.toUpperCase(),
          validate: (s) => FormValidators.optionalCountry(s) == null
              ? null
              : l10n.fieldCountryInvalid,
          onChanged: (v) => controller.update((d) => d.copyWith(countries: v)),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- 5. dates

class DatesStep extends StatelessWidget {
  const new({required this.state, required this.controller, super.key});

  final CampaignWizardState state;
  final CampaignWizardController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final draft = state.draft;
    final fmt = DateFormat.yMMMd(locale);
    final start = draft.startDate;
    final end = draft.endDate;

    Future<void> pick() async {
      final today = DateTime.now();
      final first = DateTime(today.year, today.month, today.day);
      final picked = await showDateRangePicker(
        context: context,
        firstDate: first,
        lastDate: first.add(const Duration(days: 365 * 3)),
        initialDateRange: start != null && end != null && !start.isBefore(first)
            ? DateTimeRange(start: start, end: end)
            : null,
      );
      if (picked == null) return;
      // Dates locales (jamais UTC) : le serveur attend un `LocalDate`.
      controller.update(
        (d) => d.copyWith(
          startDate: DateTime(
            picked.start.year,
            picked.start.month,
            picked.start.day,
          ),
          endDate: DateTime(picked.end.year, picked.end.month, picked.end.day),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(title: l10n.ugcStepDatesTitle, hint: l10n.ugcStepDatesHint),
        Card(
          child: ListTile(
            minVerticalPadding: AppSpacing.md,
            leading: const Icon(Icons.date_range_outlined),
            title: Text(
              start != null && end != null
                  ? l10n.ugcDatesRange(fmt.format(start), fmt.format(end))
                  : l10n.ugcDatesNone,
            ),
            subtitle: Text(l10n.ugcDatesPick),
            trailing: const Icon(Icons.edit_calendar_outlined),
            onTap: () => unawaited(pick()),
          ),
        ),
        if (start != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: l10n.ugcDatesClear,
              variant: AppButtonVariant.text,
              onPressed: () =>
                  controller.update((d) => d.copyWith(clearDates: true)),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------- 6. taille

class SizeStep extends StatelessWidget {
  const new({required this.state, required this.controller, super.key});

  final CampaignWizardState state;
  final CampaignWizardController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final draft = state.draft;
    final plan = draft.plan;
    final number = NumberFormat.decimalPattern(locale);

    String modeLabel(CampaignSizeMode m) => switch (m) {
      CampaignSizeMode.creators => l10n.ugcSizeCreators,
      CampaignSizeMode.budget => l10n.ugcSizeBudget,
      CampaignSizeMode.reach => l10n.ugcSizeReach,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(title: l10n.ugcStepSizeTitle, hint: l10n.ugcStepSizeHint),
        Wrap(
          spacing: AppSpacing.sm,
          children: [
            for (final m in CampaignSizeMode.values)
              ChoiceChip(
                label: Text(modeLabel(m)),
                selected: draft.sizeMode == m,
                onSelected: (_) => controller.update(
                  (d) => d.copyWith(sizeMode: m, sizeText: ''),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _Field(
          label: modeLabel(draft.sizeMode),
          value: draft.sizeText,
          keyboardType: TextInputType.number,
          errorText: draft.sizeText.isNotEmpty && draft.planRequest == null
              ? l10n.fieldInvalid
              : null,
          onChanged: (v) => controller.update((d) => d.copyWith(sizeText: v)),
        ),
        const SizedBox(height: AppSpacing.md),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppButton(
            label: l10n.ugcEstimate,
            icon: Icons.calculate_outlined,
            variant: AppButtonVariant.secondary,
            isLoading: state.estimating,
            onPressed: draft.planRequest == null
                ? null
                : () => unawaited(controller.estimate()),
          ),
        ),
        if (plan != null) ...[
          const SizedBox(height: AppSpacing.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.ugcPlanTitle, style: context.text.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  if (plan.expectedCreators != null)
                    _PlanLine(l10n.ugcPlanCreators, '${plan.expectedCreators}'),
                  if (plan.budgetTotal != null)
                    _PlanLine(
                      l10n.ugcPlanBudget,
                      formatMoney(plan.budgetTotal!, locale: locale),
                    ),
                  if (plan.estimatedReach != null)
                    _PlanLine(
                      l10n.ugcPlanReach,
                      number.format(plan.estimatedReach),
                    ),
                  if (plan.avgPricePerVideo != null)
                    _PlanLine(
                      l10n.ugcPlanAvgPrice,
                      formatMoney(plan.avgPricePerVideo!, locale: locale),
                    ),
                  if (plan.avgViewsPerVideo != null)
                    _PlanLine(
                      l10n.ugcPlanAvgViews,
                      number.format(plan.avgViewsPerVideo),
                    ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    (plan.basedOnCreatorPool ?? false)
                        ? l10n.ugcPlanPool
                        : l10n.ugcPlanDefault,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ----------------------------------------------------------- 7. récapitulatif

class RecapStep extends StatelessWidget {
  const new({required this.state, super.key});

  final CampaignWizardState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final d = state.draft;
    final plan = d.plan;
    final fmt = DateFormat.yMMMd(locale);
    final start = d.startDate;
    final end = d.endDate;
    final objective = d.objective;
    final rows = <(String, String)>[
      (l10n.ugcFieldName, d.name.trim()),
      if (objective != null)
        (l10n.ugcRecapObjective, campaignObjectiveLabel(l10n, objective)),
      (l10n.ugcFieldProductType, d.productType.trim()),
      (
        l10n.ugcStepPlatformsTitle,
        d.platforms.map(socialPlatformLabel).join(', '),
      ),
      if (d.formats.isNotEmpty) (l10n.ugcFieldFormats, d.formats.join(', ')),
      if (d.tone.trim().isNotEmpty) (l10n.ugcFieldTone, d.tone.trim()),
      if (d.countries.isNotEmpty)
        (l10n.ugcFieldCountries, d.countries.join(', ')),
      if (start != null && end != null)
        (
          l10n.ugcStepDatesTitle,
          l10n.ugcDatesRange(fmt.format(start), fmt.format(end)),
        ),
      if (plan?.expectedCreators != null)
        (l10n.ugcPlanCreators, '${plan!.expectedCreators}'),
      if (plan?.budgetTotal != null)
        (l10n.ugcPlanBudget, formatMoney(plan!.budgetTotal!, locale: locale)),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(title: l10n.ugcStepRecapTitle, hint: l10n.ugcStepRecapHint),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [for (final r in rows) _PlanLine(r.$1, r.$2)],
            ),
          ),
        ),
      ],
    );
  }
}
