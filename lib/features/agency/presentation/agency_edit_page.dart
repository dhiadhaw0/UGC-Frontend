import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/agency/application/agency_actions.dart';
import 'package:yougc/features/agency/application/agency_providers.dart';
import 'package:yougc/features/agency/presentation/agency_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil de l'agence (`/creator/agency/edit`) : nom, présentation et
/// responsable de compte (un membre actif). Réservé au propriétaire : le
/// serveur refuse les autres.
class AgencyEditPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.agencyEditTitle)),
      body: AsyncValueView<AgencyView?>(
        value: ref.watch(myAgencyProvider),
        onRetry: () => ref.invalidate(myAgencyProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (agency) => agency == null,
        data: (agency) => _EditForm(agency: agency!),
      ),
    );
  }
}

class _EditForm extends ConsumerStatefulWidget {
  const new({required this.agency});

  final AgencyView agency;

  @override
  ConsumerState<_EditForm> createState() => _EditFormState();
}

class _EditFormState extends ConsumerState<_EditForm> with ResetAgencyActions {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.agency.name);
  late final _description = TextEditingController(
    text: widget.agency.description,
  );
  late String? _manager = widget.agency.accountManagerCreatorId;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final text = _description.text.trim();
    final ok = await ref
        .read(agencyActionsProvider.notifier)
        .update(
          name: _name.text.trim(),
          description: text.isEmpty ? null : text,
          accountManagerCreatorId: _manager,
        );
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).agencySaved)));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(agencyActionsProvider);
    final failure = state.failure;
    final candidates = activeMembers(widget.agency);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppBreakpoints.contentMax),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: l10n.agencyFieldName,
                  controller: _name,
                  maxLength: 120,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 120),
                  ),
                  errorText: serverFieldError(l10n, failure, 'name'),
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.fieldOptional(l10n.agencyFieldDescription),
                  controller: _description,
                  maxLines: 5,
                  maxLength: 2000,
                  keyboardType: TextInputType.multiline,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.optionalText(v, maxLength: 2000),
                  ),
                  errorText: serverFieldError(l10n, failure, 'description'),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<String?>(
                  initialValue: _manager,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.agencyFieldManager,
                  ),
                  items: [
                    DropdownMenuItem<String?>(child: Text(l10n.agencyNoManager)),
                    for (final m in candidates)
                      if (m.creator?.id != null)
                        DropdownMenuItem<String?>(
                          value: m.creator!.id,
                          child: Text(memberName(m)),
                        ),
                  ],
                  onChanged: (value) => setState(() => _manager = value),
                ),
                const SizedBox(height: AppSpacing.lg),
                FailureBanner(failure: failure),
                if (failure != null) const SizedBox(height: AppSpacing.lg),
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
