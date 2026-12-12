import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/retainer/application/retainer_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Proposer un engagement mensuel à un créateur (`/brand/retainers/new?creator=`) :
/// un forfait par mois, une date de début, une date de fin facultative.
class RetainerFormPage extends ConsumerWidget {
  const new({required this.creatorId, super.key});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.retainerFormTitle)),
      body: AsyncValueView<CreatorView>(
        value: ref.watch(creatorByIdProvider(creatorId)),
        onRetry: () => ref.invalidate(creatorByIdProvider(creatorId)),
        errorMessage: (e) => isNotFoundFailure(e)
            ? l10n.creatorPublicNotFound
            : errorMessageOf(l10n, e),
        data: (creator) => _Form(creatorId: creatorId, creator: creator),
      ),
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const new({required this.creatorId, required this.creator});

  final String creatorId;
  final CreatorView creator;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _amount = TextEditingController();
  final _days = TextEditingController();
  DateTime? _start;
  DateTime? _end;
  bool _missingStart = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _start = DateTime(now.year, now.month, now.day);
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(retainerActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _amount.dispose();
    _days.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final start = _start;
    setState(() => _missingStart = start == null);
    if (!(_formKey.currentState?.validate() ?? false) || start == null) return;
    final days = int.tryParse(_days.text.trim());
    final retainer = await ref
        .read(retainerActionsProvider.notifier)
        .propose(
          RetainerProposeRequest(
            creatorId: widget.creatorId,
            title: _title.text.trim(),
            description: _description.text.trim().isEmpty
                ? null
                : _description.text.trim(),
            monthlyAmount: FormValidators.parseMoney(_amount.text) ?? 0,
            deliveryDays: days,
            startDate: start,
            endDate: _end,
          ),
        );
    final id = retainer?.id;
    if (id != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).retainerProposed)),
      );
      context.pushReplacement(AppRoutes.brandRetainer(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(retainerActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);
    return Form(
      key: _formKey,
      child: FormLayout(
        header: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.retainerFormFor(widget.creator.displayName ?? ''),
                style: context.text.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.retainerFormHint, style: context.text.bodyMedium),
            ],
          ),
        ),
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FailureBanner(failure: failure),
            if (failure != null) const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: l10n.retainerPropose,
              isLoading: state.isSubmitting,
              expand: true,
              onPressed: () => unawaited(_send()),
            ),
          ],
        ),
        children: [
          FormSection(
            title: l10n.retainerSectionOffer,
            icon: Icons.handshake_outlined,
            children: [
              AppTextField(
                label: l10n.retainerFieldTitle,
                controller: _title,
                maxLength: 140,
                textInputAction: TextInputAction.next,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 140),
                ),
                errorText: server('title'),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.retainerFieldDescription),
                controller: _description,
                maxLines: 4,
                maxLength: 2000,
                keyboardType: TextInputType.multiline,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 2000),
                ),
                errorText: server('description'),
              ),
            ],
          ),
          FormSection(
            title: l10n.retainerSectionTerms,
            icon: Icons.payments_outlined,
            children: [
              AppTextField(
                label: l10n.retainerFieldAmount,
                controller: _amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredMoney),
                errorText: server('monthlyAmount'),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.retainerFieldDelivery),
                controller: _days,
                keyboardType: TextInputType.number,
                validator: validatorFor(l10n, FormValidators.optionalInt),
                errorText: server('deliveryDays'),
              ),
            ],
          ),
          FormSection(
            title: l10n.retainerSectionSchedule,
            icon: Icons.event_outlined,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  OptionalDateField(
                    label: l10n.retainerFieldStart,
                    value: _start,
                    onChanged: (date) => setState(() {
                      _start = date;
                      _missingStart = false;
                    }),
                  ),
                  if (_missingStart)
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: Text(
                        l10n.retainerStartRequired,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.error,
                        ),
                      ),
                    ),
                ],
              ),
              OptionalDateField(
                label: l10n.retainerFieldEnd,
                value: _end,
                onChanged: (date) => setState(() => _end = date),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
