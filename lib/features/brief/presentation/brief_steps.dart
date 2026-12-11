import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/brief/application/brief_wizard_controller.dart';
import 'package:yougc/features/brief/domain/brief_draft.dart';
import 'package:yougc/features/brief/presentation/brief_messages.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc/features/catalog/domain/catalog_labels.dart';
import 'package:yougc/features/catalog/presentation/category_icon.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Titre et aide d'un écran.
class _StepHeader extends StatelessWidget {
  const new({required this.title, this.hint});

  final String title;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.text.headlineSmall),
        ),
        if (hint != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            hint!,
            style: context.text.bodyLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

/// « Retour » et « Continuer » : le bouton principal est désactivé pendant
/// l'enregistrement (pas de double envoi).
class _StepFooter extends StatelessWidget {
  const new({
    required this.onContinue,
    required this.isLoading,
    this.onBack,
    this.continueLabel,
  });

  final VoidCallback? onBack;
  final VoidCallback? onContinue;
  final bool isLoading;
  final String? continueLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: Row(
        children: [
          if (onBack != null) ...[
            AppButton(
              label: l10n.commonBack,
              variant: AppButtonVariant.secondary,
              icon: Icons.arrow_back,
              onPressed: isLoading ? null : onBack,
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          Expanded(
            child: AppButton(
              label: continueLabel ?? l10n.commonContinue,
              isLoading: isLoading,
              expand: true,
              onPressed: onContinue,
            ),
          ),
        ],
      ),
    );
  }
}

/// Carte à choix unique (mode de réservation, taille de campagne).
class _ChoiceCard extends StatelessWidget {
  const new({
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      child: Card(
        color: selected ? context.colors.primaryContainer : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          side: BorderSide(
            color: selected
                ? context.colors.onSurface
                : context.colors.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: ListTile(
          minVerticalPadding: AppSpacing.md,
          leading: Icon(
            selected ? Icons.check_circle : Icons.radio_button_unchecked,
            color: selected ? context.colors.onPrimaryContainer : null,
          ),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle!),
          onTap: onTap,
        ),
      ),
    );
  }
}

/// Erreur serveur d'un écran, affichée sous les champs.
class _StepError extends StatelessWidget {
  const new({required this.state});

  final BriefWizardState state;

  @override
  Widget build(BuildContext context) {
    final violation = state.violationOn(state.step);
    if (violation == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: FailureBannerMessage(
        message: briefViolationMessage(l10n, violation),
      ),
    );
  }
}

// ---------------------------------------------------------------- type

/// Choix du type de production dans le catalogue (crée le brouillon).
class TypeStep extends ConsumerWidget {
  const new({required this.state, required this.controller, super.key});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final types = ref.watch(productionTypesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(title: l10n.briefTypeTitle, hint: l10n.briefTypeHint),
        SizedBox(
          height: types.hasValue && (types.value?.isNotEmpty ?? false)
              ? null
              : 180,
          child: AsyncValueView<List<ProductionTypeView>>(
            value: types,
            onRetry: () => ref.invalidate(productionTypesProvider),
            errorMessage: (e) => e is ApiFailure
                ? failureMessage(l10n, e)
                : l10n.errorUnexpected,
            isEmpty: (d) => d.where((t) => t.active ?? true).isEmpty,
            empty: EmptyView(title: l10n.briefTypeEmpty),
            data: (list) => Column(
              children: [
                for (final (index, type)
                    in list.where((t) => t.active ?? true).indexed)
                  Reveal(
                    index: index,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Card(
                        child: ListTile(
                          minVerticalPadding: AppSpacing.md,
                          leading: DecoratedBox(
                            decoration: BoxDecoration(
                              color: context.colors.primaryContainer,
                              borderRadius: BorderRadius.circular(AppRadii.md),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.md),
                              child: Icon(
                                productionCategoryIcon(
                                  type.category ??
                                      ProductionCategory.unknownDefaultOpenApi,
                                ),
                                color: context.colors.onPrimaryContainer,
                              ),
                            ),
                          ),
                          title: Text(type.name ?? ''),
                          subtitle: Text(
                            productionCategoryLabel(
                              l10n,
                              type.category ??
                                  ProductionCategory.unknownDefaultOpenApi,
                            ),
                          ),
                          trailing: state.isSaving
                              ? null
                              : const Icon(Icons.chevron_right),
                          enabled: !state.isSaving && type.id != null,
                          onTap: () =>
                              unawaited(controller.chooseType(type.id!)),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (state.isSaving)
          const Padding(
            padding: EdgeInsets.only(top: AppSpacing.lg),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
  }
}

// ---------------------------------------------------- réponses en texte

/// Question à réponse libre avec réponses suggérées (objectif, style, lieu).
///
/// La zone est préremplie : `defaultValue` (suggestion) quand rien n'a encore
/// été répondu. « Continuer » enregistre le brouillon côté serveur.
class _TextAnswerStep extends StatefulWidget {
  const new({
    required this.state,
    required this.title,
    required this.hint,
    required this.label,
    required this.initial,
    required this.defaultValue,
    required this.suggestions,
    required this.maxLength,
    required this.maxLines,
    required this.onSave,
    required this.onBack,
    required this.suggestionsLabel,
  });

  final BriefWizardState state;
  final String title;
  final String hint;
  final String label;
  final String initial;

  /// Réponse proposée tant que l'utilisateur n'a rien saisi (peut arriver plus
  /// tard, ex. le lieu du profil).
  final String? defaultValue;
  final List<String> suggestions;
  final String suggestionsLabel;
  final int maxLength;
  final int maxLines;
  final Future<void> Function(String value) onSave;
  final VoidCallback? onBack;

  @override
  State<_TextAnswerStep> createState() => _TextAnswerStepState();
}

class _TextAnswerStepState extends State<_TextAnswerStep> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );
  bool _touched = false;

  @override
  void initState() {
    super.initState();
    if (widget.initial.isEmpty && widget.defaultValue != null) {
      _controller.text = widget.defaultValue!;
    }
    _controller.addListener(() {
      if (_controller.text != widget.defaultValue) _touched = true;
    });
  }

  @override
  void didUpdateWidget(covariant _TextAnswerStep old) {
    super.didUpdateWidget(old);
    // Suggestion arrivée après coup (profil chargé) : appliquée si rien n'a
    // été saisi.
    if (widget.initial.isEmpty &&
        !_touched &&
        _controller.text.isEmpty &&
        widget.defaultValue != null) {
      _controller.text = widget.defaultValue!;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await widget.onSave(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(title: widget.title, hint: widget.hint),
        Form(
          key: _formKey,
          child: AppTextField(
            label: widget.label,
            controller: _controller,
            maxLines: widget.maxLines,
            maxLength: widget.maxLength,
            textInputAction: widget.maxLines == 1
                ? TextInputAction.done
                : TextInputAction.newline,
            validator: validatorFor(
              l10n,
              (v) =>
                  FormValidators.requiredText(v, maxLength: widget.maxLength),
            ),
            onSubmitted: widget.maxLines == 1
                ? (_) => unawaited(_continue())
                : null,
          ),
        ),
        if (widget.suggestions.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(widget.suggestionsLabel, style: context.text.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final s in widget.suggestions)
                ActionChip(
                  label: Text(s),
                  onPressed: () => setState(() {
                    _touched = true;
                    _controller.text = s;
                  }),
                ),
            ],
          ),
        ],
        _StepError(state: widget.state),
        _StepFooter(
          onBack: widget.onBack,
          isLoading: widget.state.isSaving,
          onContinue: () => unawaited(_continue()),
        ),
      ],
    );
  }
}

class ObjectiveStep extends StatelessWidget {
  const new({required this.state, required this.controller, super.key});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final suggestions = [
      l10n.briefObjective1,
      l10n.briefObjective2,
      l10n.briefObjective3,
      l10n.briefObjective4,
      l10n.briefObjective5,
    ];
    return _TextAnswerStep(
      state: state,
      title: l10n.briefObjectiveTitle,
      hint: l10n.briefObjectiveHint,
      label: l10n.fieldBriefObjective,
      suggestionsLabel: l10n.briefSuggestions,
      initial: state.draft.objective,
      defaultValue: suggestions.first,
      suggestions: suggestions,
      maxLength: 2000,
      maxLines: 4,
      onBack: null, // le type est figé : on quitte par la croix
      onSave: (v) async {
        await controller.saveStep(
          BriefRequest(objective: v),
          next: BriefStep.style,
        );
      },
    );
  }
}

class StyleStep extends StatelessWidget {
  const new({required this.state, required this.controller, super.key});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final suggestions = [
      l10n.briefStyle1,
      l10n.briefStyle2,
      l10n.briefStyle3,
      l10n.briefStyle4,
      l10n.briefStyle5,
    ];
    return _TextAnswerStep(
      state: state,
      title: l10n.briefStyleTitle,
      hint: l10n.briefStyleHint,
      label: l10n.fieldBriefStyle,
      suggestionsLabel: l10n.briefSuggestions,
      initial: state.draft.style,
      defaultValue: suggestions.first,
      suggestions: suggestions,
      maxLength: 2000,
      maxLines: 3,
      onBack: controller.back,
      onSave: (v) async {
        await controller.saveStep(
          BriefRequest(style: v),
          next: BriefStep.location,
        );
      },
    );
  }
}

class LocationStep extends ConsumerWidget {
  const new({required this.state, required this.controller, super.key});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    // Réponse suggérée : la localisation du profil de la marque.
    final profileLocation = ref.watch(brandProfileProvider).value?.location;
    return _TextAnswerStep(
      state: state,
      title: l10n.briefLocationTitle,
      hint: l10n.briefLocationHint,
      label: l10n.fieldBriefLocation,
      suggestionsLabel: l10n.briefSuggestions,
      initial: state.draft.location,
      defaultValue: (profileLocation == null || profileLocation.trim().isEmpty)
          ? null
          : profileLocation.trim(),
      suggestions: const [],
      maxLength: 200,
      maxLines: 1,
      onBack: controller.back,
      onSave: (v) async {
        await controller.saveStep(
          BriefRequest(location: v),
          next: BriefStep.dates,
        );
      },
    );
  }
}

// ---------------------------------------------------------------- dates

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

class DatesStep extends StatefulWidget {
  const new({required this.state, required this.controller, super.key});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  State<DatesStep> createState() => _DatesStepState();
}

class _DatesStepState extends State<DatesStep> {
  late DateTimeRange _range = _initialRange();

  /// Réponse donnée, sinon suggestion : dans deux semaines, pour une semaine.
  DateTimeRange _initialRange() {
    final draft = widget.state.draft;
    if (draft.timelineStart != null && draft.timelineEnd != null) {
      return DateTimeRange(
        start: _day(draft.timelineStart!),
        end: _day(draft.timelineEnd!),
      );
    }
    final start = _day(DateTime.now()).add(const Duration(days: 14));
    return DateTimeRange(start: start, end: start.add(const Duration(days: 6)));
  }

  Future<void> _pick() async {
    final today = _day(DateTime.now());
    final picked = await showDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365 * 3)),
      initialDateRange: _range.start.isBefore(today)
          ? DateTimeRange(start: today, end: today.add(const Duration(days: 6)))
          : _range,
    );
    if (picked != null && mounted) {
      setState(() {
        _range = DateTimeRange(
          start: _day(picked.start),
          end: _day(picked.end),
        );
      });
    }
  }

  Future<void> _continue() async {
    await widget.controller.saveStep(
      BriefRequest(timelineStart: _range.start, timelineEnd: _range.end),
      next: BriefStep.budget,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final fmt = DateFormat.yMMMd(locale);
    final inPast = _range.start.isBefore(_day(DateTime.now()));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(title: l10n.briefDatesTitle, hint: l10n.briefDatesHint),
        Card(
          child: ListTile(
            minVerticalPadding: AppSpacing.md,
            leading: const Icon(Icons.date_range_outlined),
            title: Text(
              l10n.briefDatesRange(
                fmt.format(_range.start),
                fmt.format(_range.end),
              ),
            ),
            subtitle: Text(l10n.briefDatesPick),
            trailing: const Icon(Icons.edit_calendar_outlined),
            onTap: () => unawaited(_pick()),
          ),
        ),
        if (inPast)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.md),
            child: FailureBannerMessage(message: l10n.briefViolationDateInPast),
          ),
        _StepError(state: widget.state),
        _StepFooter(
          onBack: widget.controller.back,
          isLoading: widget.state.isSaving,
          onContinue: inPast ? null : () => unawaited(_continue()),
        ),
      ],
    );
  }
}

// --------------------------------------------------------------- budget

class BudgetStep extends ConsumerStatefulWidget {
  const new({required this.state, required this.controller, super.key});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  ConsumerState<BudgetStep> createState() => _BudgetStepState();
}

class _BudgetStepState extends ConsumerState<BudgetStep> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amount = TextEditingController(
    text: widget.state.draft.budgetAmount == null
        ? ''
        : _plain(widget.state.draft.budgetAmount!),
  );
  late BudgetTier _tier = widget.state.draft.budgetTier ?? BudgetTier.STANDARD;
  late CampaignSize? _size = widget.state.draft.campaignSize;

  /// Dernier montant suggéré (jamais écrasé s'il a été modifié).
  String? _suggested;

  static String _plain(num v) =>
      v == v.roundToDouble() ? v.toInt().toString() : moneyInputText(v);

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  /// Propose un montant : appliqué après le rendu, seulement si la zone est
  /// vide (une saisie de l'utilisateur n'est jamais écrasée).
  void _suggest(String text) {
    if (_amount.text.isNotEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _amount.text.isNotEmpty) return;
      _suggested = text;
      _amount.text = text;
    });
  }

  Future<void> _continue(bool isCampaign) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await widget.controller.saveStep(
      BriefRequest(
        budgetTier: _tier,
        budgetAmount: FormValidators.parseMoney(_amount.text),
        campaignSize: isCampaign ? _size : null,
      ),
      next: BriefStep.recap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final types = ref.watch(productionTypesProvider).value ?? const [];
    final isCampaign = types.any(
      (t) =>
          t.id == widget.state.draft.productionTypeId && (t.campaign ?? false),
    );
    final sizes = isCampaign
        ? ref.watch(campaignSizesProvider).value ?? const <CampaignSizeView>[]
        : const <CampaignSizeView>[];

    // Suggestions : budget par défaut du profil, ou minimum de la taille.
    final profileBudget = ref.watch(brandProfileProvider).value?.defaultBudget;
    if (!isCampaign && profileBudget != null) _suggest(_plain(profileBudget));
    if (isCampaign && _size == null && sizes.isNotEmpty) {
      // Taille suggérée : la moyenne si elle existe.
      final medium = sizes.where((s) => s.size == CampaignSize.M);
      _size = (medium.isNotEmpty ? medium.first : sizes.first).size;
    }
    if (isCampaign && _size != null) {
      final spec = sizes.where((s) => s.size == _size);
      if (spec.isNotEmpty && spec.first.minBudget != null) {
        _suggest(_plain(spec.first.minBudget!));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(title: l10n.briefBudgetTitle, hint: l10n.briefBudgetHint),
        if (isCampaign) ...[
          Text(l10n.briefCampaignSize, style: context.text.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          for (final s in sizes)
            _ChoiceCard(
              title: campaignSizeLabel(
                l10n,
                s.size ?? CampaignSize.unknownDefaultOpenApi,
              ),
              subtitle: formatMoneyRange(
                s.minBudget,
                s.maxBudget,
                currency: s.currency,
                locale: locale,
              ),
              selected: _size == s.size,
              onTap: () => setState(() {
                _size = s.size;
                // Un montant simplement suggéré suit la taille ; une saisie
                // de l'utilisateur est conservée.
                if (_amount.text == _suggested) _amount.clear();
              }),
            ),
          const SizedBox(height: AppSpacing.lg),
        ],
        Text(l10n.briefBudgetTier, style: context.text.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<BudgetTier>(
          segments: [
            for (final t in BudgetTier.values)
              if (t != BudgetTier.unknownDefaultOpenApi)
                ButtonSegment(value: t, label: Text(budgetTierLabel(l10n, t))),
          ],
          selected: {_tier},
          onSelectionChanged: (s) => setState(() => _tier = s.first),
        ),
        const SizedBox(height: AppSpacing.lg),
        Form(
          key: _formKey,
          child: AppTextField(
            label: l10n.fieldBudgetAmount,
            controller: _amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.done,
            validator: validatorFor(l10n, (v) {
              final issue = FormValidators.optionalMoney(v);
              if (issue != null) return issue;
              final value = FormValidators.parseMoney(v);
              return value == null || value <= 0 ? FieldIssue.required : null;
            }),
            onSubmitted: (_) => unawaited(_continue(isCampaign)),
          ),
        ),
        _StepError(state: widget.state),
        _StepFooter(
          onBack: widget.controller.back,
          isLoading: widget.state.isSaving,
          onContinue: () => unawaited(_continue(isCampaign)),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------- récapitulatif

class RecapStep extends ConsumerStatefulWidget {
  const new({required this.state, required this.controller, super.key});

  final BriefWizardState state;
  final BriefWizardController controller;

  @override
  ConsumerState<RecapStep> createState() => _RecapStepState();
}

class _RecapStepState extends ConsumerState<RecapStep> {
  BookingMode? _mode;

  List<BookingMode> _allowedModes(ProductionTypeView? type) {
    final modes = (type?.bookingModes ?? const <BookingMode>[])
        .where((m) => m != BookingMode.unknownDefaultOpenApi)
        .toList();
    return modes.isNotEmpty
        ? modes
        : [BookingMode.SUGGEST, BookingMode.BUILD, BookingMode.CURATED];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final fmt = DateFormat.yMMMd(locale);
    final draft = widget.state.draft;
    final types = ref.watch(productionTypesProvider).value ?? const [];
    ProductionTypeView? type;
    for (final t in types) {
      if (t.id == draft.productionTypeId) type = t;
    }
    final modes = _allowedModes(type);
    final mode =
        _mode ??
        (draft.bookingMode != null && modes.contains(draft.bookingMode)
            ? draft.bookingMode!
            : (modes.contains(BookingMode.SUGGEST)
                  ? BookingMode.SUGGEST
                  : modes.first));
    final budget = draft.budgetAmount == null
        ? null
        : formatMoney(draft.budgetAmount!, locale: locale);

    Widget row(String label, String? value, BriefStep? edit) {
      if (value == null || value.isEmpty) return const SizedBox.shrink();
      return ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(label, style: context.text.labelLarge),
        subtitle: Text(value, style: context.text.bodyLarge),
        trailing: edit == null
            ? null
            : IconButton(
                tooltip: '${l10n.briefRecapEdit} : $label',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => widget.controller.goTo(edit),
              ),
      );
    }

    final submitLabel = switch (mode) {
      BookingMode.BUILD => l10n.briefSubmitBuild,
      BookingMode.CURATED => l10n.briefSubmitCurated,
      _ => l10n.briefSubmitSuggest,
    };
    String modeTitle(BookingMode m) => bookingModeLabel(l10n, m);
    String modeHint(BookingMode m) => switch (m) {
      BookingMode.BUILD => l10n.briefModeBuildHint,
      BookingMode.SUGGEST => l10n.briefModeSuggestHint,
      BookingMode.CURATED => l10n.briefModeCuratedHint,
      BookingMode.unknownDefaultOpenApi => '',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _StepHeader(title: l10n.briefRecapTitle),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              children: [
                row(l10n.briefRecapType, type?.name, null),
                row(
                  l10n.briefRecapObjective,
                  draft.objective,
                  BriefStep.objective,
                ),
                row(l10n.briefRecapStyle, draft.style, BriefStep.style),
                row(
                  l10n.briefRecapLocation,
                  draft.location,
                  BriefStep.location,
                ),
                row(
                  l10n.briefRecapDates,
                  draft.timelineStart == null || draft.timelineEnd == null
                      ? null
                      : l10n.briefDatesRange(
                          fmt.format(draft.timelineStart!),
                          fmt.format(draft.timelineEnd!),
                        ),
                  BriefStep.dates,
                ),
                row(
                  l10n.briefRecapTier,
                  draft.budgetTier == null
                      ? null
                      : budgetTierLabel(l10n, draft.budgetTier!),
                  BriefStep.budget,
                ),
                if (draft.campaignSize != null)
                  row(
                    l10n.briefRecapSize,
                    campaignSizeLabel(l10n, draft.campaignSize!),
                    BriefStep.budget,
                  ),
                row(l10n.briefRecapBudget, budget, BriefStep.budget),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(l10n.briefModeTitle, style: context.text.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        for (final m in modes)
          _ChoiceCard(
            title: modeTitle(m),
            subtitle: modeHint(m),
            selected: m == mode,
            onTap: widget.state.isSaving
                ? null
                : () => setState(() => _mode = m),
          ),
        _StepError(state: widget.state),
        _StepFooter(
          onBack: widget.controller.back,
          isLoading: widget.state.isSaving,
          continueLabel: submitLabel,
          onContinue: () => unawaited(widget.controller.submit(mode)),
        ),
      ],
    );
  }
}
