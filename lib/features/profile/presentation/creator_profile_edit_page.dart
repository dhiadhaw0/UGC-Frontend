import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/profile/application/profile_actions.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Modification du profil créateur : métiers, tarifs, localisation, disponibilité.
class CreatorProfileEditPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(ownCreatorProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.creatorProfileEditTitle)),
      body: AsyncValueView<CreatorView>(
        value: profile,
        onRetry: () => ref.invalidate(ownCreatorProfileProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (creator) => _EditForm(creator: creator),
      ),
    );
  }
}

class _EditForm extends ConsumerStatefulWidget {
  const new({required this.creator});

  final CreatorView creator;

  @override
  ConsumerState<_EditForm> createState() => _EditFormState();
}

class _EditFormState extends ConsumerState<_EditForm> {
  final _formKey = GlobalKey<FormState>();
  late final _displayName = TextEditingController(
    text: widget.creator.displayName,
  );
  late final _username = TextEditingController(text: widget.creator.username);
  late final _bio = TextEditingController(text: widget.creator.bio);
  late final _location = TextEditingController(text: widget.creator.location);
  late final _country = TextEditingController(text: widget.creator.country);
  late final _rateMin = TextEditingController(
    text: moneyInputText(widget.creator.rateMin),
  );
  late final _rateMax = TextEditingController(
    text: moneyInputText(widget.creator.rateMax),
  );
  late final _portfolioUrl = TextEditingController(
    text: widget.creator.portfolioUrl,
  );
  late final _experience = TextEditingController(
    text: widget.creator.experienceYears?.toString() ?? '',
  );

  late CreativeRole _primaryRole =
      widget.creator.primaryRole ?? CreativeRole.PHOTOGRAPHER;
  late final Set<CreativeRole> _secondaryRoles = {
    ...?widget.creator.secondaryRoles,
  }..remove(CreativeRole.unknownDefaultOpenApi);
  late BudgetTier? _tier = widget.creator.budgetTier;
  late bool _available = widget.creator.available ?? true;

  @override
  void dispose() {
    for (final c in [
      _displayName,
      _username,
      _bio,
      _location,
      _country,
      _rateMin,
      _rateMax,
      _portfolioUrl,
      _experience,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _opt(TextEditingController c) {
    final text = c.text.trim();
    return text.isEmpty ? null : text;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final ok = await ref
        .read(creatorProfileControllerProvider.notifier)
        .save(
          CreatorUpdate(
            displayName: _displayName.text.trim(),
            username: _username.text.trim(),
            bio: _opt(_bio),
            primaryRole: _primaryRole,
            secondaryRoles: (_secondaryRoles..remove(_primaryRole)).toList(),
            location: _opt(_location),
            country: _opt(_country)?.toUpperCase(),
            budgetTier: _tier,
            rateMin: FormValidators.parseMoney(_rateMin.text),
            rateMax: FormValidators.parseMoney(_rateMax.text),
            // La devise n'est pas modifiable ici : on conserve celle du serveur.
            currency: widget.creator.currency,
            available: _available,
            portfolioUrl: _opt(_portfolioUrl),
            experienceYears: int.tryParse(_experience.text.trim()),
          ),
        );
    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).commonSaved)),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(creatorProfileControllerProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);
    // « Pseudo déjà pris » : erreur métier (409) rattachée au champ.
    final usernameTaken = failure?.code == 'USERNAME_TAKEN'
        ? l10n.profileUsernameTaken
        : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.contentMax,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: l10n.fieldDisplayName,
                  controller: _displayName,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 100),
                  ),
                  errorText: server('displayName'),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: l10n.fieldUsername,
                  helperText: l10n.fieldUsernameHelp,
                  controller: _username,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(l10n, FormValidators.username),
                  errorText: usernameTaken ?? server('username'),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<CreativeRole>(
                  initialValue: _primaryRole,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.fieldPrimaryRole,
                    errorText: server('primaryRole'),
                  ),
                  items: [
                    for (final role in selectableCreativeRoles)
                      DropdownMenuItem(
                        value: role,
                        child: Text(creativeRoleLabel(l10n, role)),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) setState(() => _primaryRole = value);
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(l10n.fieldSecondaryRoles, style: context.text.titleSmall),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final role in selectableCreativeRoles)
                      if (role != _primaryRole)
                        FilterChip(
                          label: Text(creativeRoleLabel(l10n, role)),
                          selected: _secondaryRoles.contains(role),
                          onSelected: (on) => setState(() {
                            on
                                ? _secondaryRoles.add(role)
                                : _secondaryRoles.remove(role);
                          }),
                        ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: l10n.fieldOptional(l10n.fieldBio),
                  controller: _bio,
                  maxLines: 5,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.optionalText(v, maxLength: 2000),
                  ),
                  errorText: server('bio'),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: l10n.fieldOptional(l10n.fieldLocation),
                  controller: _location,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.optionalText(v, maxLength: 200),
                  ),
                  errorText: server('location'),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: l10n.fieldOptional(l10n.fieldCountry),
                  controller: _country,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(l10n, FormValidators.optionalCountry),
                  errorText: server('country'),
                ),
                const SizedBox(height: AppSpacing.lg),
                DropdownButtonFormField<BudgetTier?>(
                  initialValue: _tier,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.fieldOptional(l10n.fieldBudgetTier),
                  ),
                  items: [
                    DropdownMenuItem<BudgetTier?>(child: Text(l10n.commonNone)),
                    for (final tier in BudgetTier.values)
                      if (tier != BudgetTier.unknownDefaultOpenApi)
                        DropdownMenuItem<BudgetTier?>(
                          value: tier,
                          child: Text(budgetTierLabel(l10n, tier)),
                        ),
                  ],
                  onChanged: (value) => setState(() => _tier = value),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: l10n.fieldOptional(l10n.fieldRateMin),
                        controller: _rateMin,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        validator: validatorFor(
                          l10n,
                          FormValidators.optionalMoney,
                        ),
                        errorText: server('rateMin'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: AppTextField(
                        label: l10n.fieldOptional(l10n.fieldRateMax),
                        controller: _rateMax,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        validator: validatorFor(
                          l10n,
                          (v) =>
                              FormValidators.optionalMoney(v) ??
                              FormValidators.rateOrder(_rateMin.text, v),
                        ),
                        errorText: server('rateMax'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: l10n.fieldOptional(l10n.fieldExperienceYears),
                  controller: _experience,
                  keyboardType: TextInputType.number,
                  validator: validatorFor(
                    l10n,
                    FormValidators.optionalExperience,
                  ),
                  errorText: server('experienceYears'),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: l10n.fieldOptional(l10n.fieldPortfolioUrl),
                  controller: _portfolioUrl,
                  keyboardType: TextInputType.url,
                  validator: validatorFor(l10n, FormValidators.optionalUrl),
                  errorText: server('portfolioUrl'),
                ),
                const SizedBox(height: AppSpacing.sm),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.fieldAvailable),
                  value: _available,
                  onChanged: (value) => setState(() => _available = value),
                ),
                const SizedBox(height: AppSpacing.sm),
                FailureBanner(
                  failure: failure?.code == 'USERNAME_TAKEN' ? null : failure,
                ),
                if (failure != null && failure.code != 'USERNAME_TAKEN')
                  const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: l10n.commonSave,
                  isLoading: state.isSubmitting,
                  expand: true,
                  onPressed: () => unawaited(_save()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
