import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/enrichment/domain/enrichment_labels.dart';
import 'package:yougc/features/matching/application/creator_search_controller.dart';
import 'package:yougc/features/matching/domain/creator_filters.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Feuille de filtres et de tri. « Appliquer » relance la recherche depuis la
/// première page.
Future<void> showCreatorFiltersSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) => const _FiltersSheet(),
  );
}

class _FiltersSheet extends ConsumerStatefulWidget {
  const new();

  @override
  ConsumerState<_FiltersSheet> createState() => _FiltersSheetState();
}

class _FiltersSheetState extends ConsumerState<_FiltersSheet> {
  final _formKey = GlobalKey<FormState>();
  late CreatorFilters _draft = ref.read(creatorFiltersProvider);
  late final _country = TextEditingController(text: _draft.country ?? '');
  late final _minRate = TextEditingController(
    text: _draft.minRate?.toString() ?? '',
  );
  late final _skill = TextEditingController(text: _draft.skill ?? '');
  late final _turnaround = TextEditingController(
    text: _draft.maxTurnaroundDays?.toString() ?? '',
  );
  late final _maxRate = TextEditingController(
    text: _draft.maxRate?.toString() ?? '',
  );

  @override
  void dispose() {
    _country.dispose();
    _skill.dispose();
    _turnaround.dispose();
    _minRate.dispose();
    _maxRate.dispose();
    super.dispose();
  }

  Future<void> _pickDates() async {
    final today = DateTime.now();
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(today.year, today.month, today.day),
      lastDate: DateTime(today.year + 3, today.month, today.day),
      initialDateRange:
          _draft.availableFrom != null && _draft.availableTo != null
          ? DateTimeRange(
              start: _draft.availableFrom!,
              end: _draft.availableTo!,
            )
          : null,
    );
    if (range == null) return;
    setState(() {
      _draft = _draft.copyWith(
        availableFrom: DateTime(
          range.start.year,
          range.start.month,
          range.start.day,
        ),
        availableTo: DateTime(range.end.year, range.end.month, range.end.day),
      );
    });
  }

  void _apply() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final country = _country.text.trim().toUpperCase();
    ref
        .read(creatorFiltersProvider.notifier)
        .set(
          _draft.copyWith(
            country: country.isEmpty ? null : country,
            skill: _skill.text.trim().isEmpty ? null : _skill.text.trim(),
            maxTurnaroundDays: int.tryParse(_turnaround.text.trim()),
            minRate: FormValidators.parseMoney(_minRate.text),
            maxRate: FormValidators.parseMoney(_maxRate.text),
          ),
        );
    Navigator.of(context).pop();
  }

  void _reset() {
    ref.read(creatorFiltersProvider.notifier).reset();
    Navigator.of(context).pop();
  }

  String _sortLabel(AppLocalizations l10n, CreatorSort sort) => switch (sort) {
    CreatorSort.bestRated => l10n.creatorsSortBestRated,
    CreatorSort.rateAscending => l10n.creatorsSortRateAscending,
    CreatorSort.rateDescending => l10n.creatorsSortRateDescending,
    CreatorSort.mostExperienced => l10n.creatorsSortExperience,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final fmt = DateFormat.yMMMd(locale);
    final hasDates = _draft.availableFrom != null && _draft.availableTo != null;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.creatorsFiltersTitle,
                  style: context.text.titleLarge,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              DropdownButtonFormField<CreativeRole?>(
                initialValue: _draft.role,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.creatorsFilterRole),
                items: [
                  DropdownMenuItem<CreativeRole?>(
                    child: Text(l10n.commonAnyOption),
                  ),
                  for (final role in selectableCreativeRoles)
                    DropdownMenuItem<CreativeRole?>(
                      value: role,
                      child: Text(creativeRoleLabel(l10n, role)),
                    ),
                ],
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(role: v)),
              ),
              const SizedBox(height: AppSpacing.lg),
              DropdownButtonFormField<BudgetTier?>(
                initialValue: _draft.budgetTier,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.creatorsFilterTier),
                items: [
                  DropdownMenuItem<BudgetTier?>(
                    child: Text(l10n.commonAnyOption),
                  ),
                  for (final tier in BudgetTier.values)
                    if (tier != BudgetTier.unknownDefaultOpenApi)
                      DropdownMenuItem<BudgetTier?>(
                        value: tier,
                        child: Text(budgetTierLabel(l10n, tier)),
                      ),
                ],
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(budgetTier: v)),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                label: l10n.creatorsFilterCountry,
                controller: _country,
                validator: validatorFor(l10n, FormValidators.optionalCountry),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AppTextField(
                      label: l10n.creatorsFilterRateMin,
                      controller: _minRate,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: validatorFor(
                        l10n,
                        FormValidators.optionalMoney,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppTextField(
                      label: l10n.creatorsFilterRateMax,
                      controller: _maxRate,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: validatorFor(
                        l10n,
                        (v) =>
                            FormValidators.optionalMoney(v) ??
                            FormValidators.rateOrder(_minRate.text, v),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                label: l10n.creatorsFilterSkill,
                controller: _skill,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 40),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              DropdownButtonFormField<String?>(
                initialValue: _draft.language,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.creatorsFilterLanguage,
                ),
                items: [
                  DropdownMenuItem<String?>(child: Text(l10n.commonAnyOption)),
                  for (final code in spokenLanguageCodes)
                    DropdownMenuItem<String?>(
                      value: code,
                      child: Text(spokenLanguageLabel(l10n, code)),
                    ),
                ],
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(language: v)),
              ),
              const SizedBox(height: AppSpacing.lg),
              DropdownButtonFormField<Sector?>(
                initialValue: _draft.sector,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.creatorsFilterSector,
                ),
                items: [
                  DropdownMenuItem<Sector?>(child: Text(l10n.commonAnyOption)),
                  for (final sector in selectableSectors)
                    DropdownMenuItem<Sector?>(
                      value: sector,
                      child: Text(sectorLabel(l10n, sector)),
                    ),
                ],
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(sector: v)),
              ),
              const SizedBox(height: AppSpacing.lg),
              DropdownButtonFormField<CreatorBadge?>(
                initialValue: _draft.badge,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.creatorsFilterBadge,
                ),
                items: [
                  DropdownMenuItem<CreatorBadge?>(
                    child: Text(l10n.commonAnyOption),
                  ),
                  for (final badge in CreatorBadge.values)
                    if (badgeLabel(l10n, badge) case final label?)
                      DropdownMenuItem<CreatorBadge?>(
                        value: badge,
                        child: Text(label),
                      ),
                ],
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(badge: v)),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                label: l10n.creatorsFilterTurnaround,
                controller: _turnaround,
                keyboardType: TextInputType.number,
                validator: validatorFor(l10n, FormValidators.optionalInt),
              ),
              const SizedBox(height: AppSpacing.lg),
              DropdownButtonFormField<num?>(
                initialValue: _draft.minRating,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.creatorsFilterMinRating,
                ),
                items: [
                  DropdownMenuItem<num?>(child: Text(l10n.commonAnyOption)),
                  for (final r in const [3, 4, 4.5])
                    DropdownMenuItem<num?>(
                      value: r,
                      child: Text(l10n.creatorsFilterRatingAtLeast('$r')),
                    ),
                ],
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(minRating: v)),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.creatorsFilterAvailableOnly),
                value: _draft.availableOnly,
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(availableOnly: v)),
              ),
              Text(l10n.creatorsFilterDates, style: context.text.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: hasDates
                          ? '${fmt.format(_draft.availableFrom!)} → ${fmt.format(_draft.availableTo!)}'
                          : l10n.creatorsFilterDatesPick,
                      icon: Icons.date_range_outlined,
                      variant: AppButtonVariant.secondary,
                      onPressed: _pickDates,
                    ),
                  ),
                  if (hasDates)
                    IconButton(
                      tooltip: l10n.creatorsFilterDatesClear,
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(
                        () => _draft = _draft.copyWith(
                          availableFrom: null,
                          availableTo: null,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              DropdownButtonFormField<CreatorSort>(
                initialValue: _draft.sort,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.creatorsSort),
                items: [
                  for (final s in CreatorSort.values)
                    DropdownMenuItem(
                      value: s,
                      child: Text(_sortLabel(l10n, s)),
                    ),
                ],
                onChanged: (v) {
                  if (v != null) {
                    setState(() => _draft = _draft.copyWith(sort: v));
                  }
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: l10n.creatorsFiltersApply,
                expand: true,
                onPressed: _apply,
              ),
              AppButton(
                label: l10n.creatorsFiltersReset,
                variant: AppButtonVariant.text,
                expand: true,
                onPressed: _reset,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
