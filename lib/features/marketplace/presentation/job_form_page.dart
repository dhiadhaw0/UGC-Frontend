import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/catalog/domain/catalog_labels.dart';
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Publier une mission (`/brand/jobs/new`) ou la modifier
/// (`/brand/jobs/:id/edit`). Une mission déjà pourvue ou annulée n'est plus
/// modifiable : le serveur refuse (`JOB_NOT_EDITABLE`).
class JobFormPage extends ConsumerWidget {
  const new({this.jobId, super.key});

  final String? jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = jobId;
    return Scaffold(
      appBar: AppBar(
        title: Text(id == null ? l10n.jobFormNewTitle : l10n.jobFormEditTitle),
      ),
      body: id == null
          ? const _JobForm()
          : AsyncValueView<JobView>(
              value: ref.watch(jobByIdProvider(id)),
              onRetry: () => ref.invalidate(jobByIdProvider(id)),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (job) => _JobForm(job: job),
            ),
    );
  }
}

class _JobForm extends ConsumerStatefulWidget {
  const new({this.job});

  final JobView? job;

  @override
  ConsumerState<_JobForm> createState() => _JobFormState();
}

class _JobFormState extends ConsumerState<_JobForm>
    with ResetMarketplaceActions {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.job?.title);
  late final _description = TextEditingController(
    text: widget.job?.description,
  );
  late final _budgetMin = TextEditingController(
    text: moneyInputText(widget.job?.budgetMin),
  );
  late final _budgetMax = TextEditingController(
    text: moneyInputText(widget.job?.budgetMax),
  );
  late final _location = TextEditingController(text: widget.job?.location);
  late CreativeRole? _role = widget.job?.requiredRole;
  late ProductionCategory? _category = widget.job?.category;
  late bool _remote = widget.job?.remote ?? false;
  late DateTime? _applyUntil = widget.job?.applyUntil;
  late DateTime? _dueDate = widget.job?.dueDate;

  @override
  void dispose() {
    for (final c in [_title, _description, _budgetMin, _budgetMax, _location]) {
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
    final request = JobRequest(
      title: _title.text.trim(),
      description: _description.text.trim(),
      requiredRole: _role,
      category: _category,
      budgetMin: FormValidators.parseMoney(_budgetMin.text),
      budgetMax: FormValidators.parseMoney(_budgetMax.text),
      location: _opt(_location),
      remote: _remote,
      applyUntil: _applyUntil,
      dueDate: _dueDate,
    );
    final actions = ref.read(marketplaceActionsProvider.notifier);
    final id = widget.job?.id;
    final saved = id == null
        ? await actions.createJob(request)
        : await actions.updateJob(id, request);
    if (saved == null || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).jobSaved)),
    );
    final savedId = saved.id;
    if (id == null && savedId != null) {
      context.go(AppRoutes.brandJob(savedId));
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);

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
                  label: l10n.jobFieldTitle,
                  controller: _title,
                  maxLength: 160,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 160),
                  ),
                  errorText: server('title'),
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.jobFieldDescription,
                  helperText: l10n.jobFieldDescriptionHint,
                  controller: _description,
                  maxLines: 6,
                  maxLength: 4000,
                  keyboardType: TextInputType.multiline,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 4000),
                  ),
                  errorText: server('description'),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<CreativeRole?>(
                  initialValue: _role,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.fieldOptional(l10n.jobFieldRole),
                  ),
                  items: [
                    DropdownMenuItem<CreativeRole?>(
                      child: Text(l10n.marketAnyRole),
                    ),
                    for (final role in selectableCreativeRoles)
                      DropdownMenuItem<CreativeRole?>(
                        value: role,
                        child: Text(creativeRoleLabel(l10n, role)),
                      ),
                  ],
                  onChanged: (value) => setState(() => _role = value),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<ProductionCategory?>(
                  initialValue: _category,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.fieldOptional(l10n.jobFieldCategory),
                  ),
                  items: [
                    DropdownMenuItem<ProductionCategory?>(
                      child: Text(l10n.commonNone),
                    ),
                    for (final c in ProductionCategory.values)
                      if (c != ProductionCategory.unknownDefaultOpenApi)
                        DropdownMenuItem<ProductionCategory?>(
                          value: c,
                          child: Text(productionCategoryLabel(l10n, c)),
                        ),
                  ],
                  onChanged: (value) => setState(() => _category = value),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: l10n.fieldOptional(l10n.jobFieldBudgetMin),
                        controller: _budgetMin,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        validator: validatorFor(
                          l10n,
                          FormValidators.optionalPositiveMoney,
                        ),
                        errorText: server('budgetMin'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: AppTextField(
                        label: l10n.fieldOptional(l10n.jobFieldBudgetMax),
                        controller: _budgetMax,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        validator: validatorFor(l10n, (v) {
                          final issue = FormValidators.optionalPositiveMoney(v);
                          if (issue != null) return issue;
                          return FormValidators.rateOrder(_budgetMin.text, v);
                        }),
                        errorText: server('budgetMax'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.fieldOptional(l10n.jobFieldLocation),
                  controller: _location,
                  maxLength: 120,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.optionalText(v, maxLength: 120),
                  ),
                  errorText: server('location'),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.jobFieldRemote),
                  value: _remote,
                  onChanged: (value) => setState(() => _remote = value),
                ),
                OptionalDateField(
                  label: l10n.jobFieldApplyUntil,
                  value: _applyUntil,
                  onChanged: (d) => setState(() => _applyUntil = d),
                ),
                const SizedBox(height: AppSpacing.sm),
                OptionalDateField(
                  label: l10n.jobFieldDueDate,
                  value: _dueDate,
                  onChanged: (d) => setState(() => _dueDate = d),
                ),
                const SizedBox(height: AppSpacing.lg),
                FailureBanner(failure: failure),
                if (failure != null) const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: widget.job == null ? l10n.jobPublish : l10n.commonSave,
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
