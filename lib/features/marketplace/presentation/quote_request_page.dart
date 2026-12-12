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
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Demander un devis à un créateur (`/brand/quotes/new?creator=<id>`) : décrire
/// le besoin, avec un budget indicatif facultatif. Le créateur répond par une
/// offre, et la discussion se poursuit dans le chat.
class QuoteRequestPage extends ConsumerWidget {
  const new({required this.creatorId, super.key});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.quoteRequestTitle)),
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

class _FormState extends ConsumerState<_Form> with ResetMarketplaceActions {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _budget = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _budget.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final quote = await ref
        .read(marketplaceActionsProvider.notifier)
        .requestQuote(
          QuoteRequest(
            creatorId: widget.creatorId,
            title: _title.text.trim(),
            description: _description.text.trim(),
            budgetHint: FormValidators.parseMoney(_budget.text),
          ),
        );
    final id = quote?.id;
    if (quote != null && id != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).quoteRequestSent)),
      );
      context.pushReplacement(AppRoutes.brandQuote(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);
    final name = widget.creator.displayName ?? '';

    return Form(
      key: _formKey,
      child: FormLayout(
        header: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.quoteRequestFor(name),
                style: context.text.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.quoteRequestHint, style: context.text.bodyMedium),
            ],
          ),
        ),
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FailureBanner(failure: failure),
            if (failure != null) const SizedBox(height: AppSpacing.md),
            AppButton(
              label: l10n.quoteRequestSend,
              isLoading: state.isSubmitting,
              expand: true,
              onPressed: () => unawaited(_send()),
            ),
          ],
        ),
        children: [
          FormSection(
            title: l10n.quoteSectionProject,
            icon: Icons.lightbulb_outline_rounded,
            children: [
              AppTextField(
                label: l10n.quoteFieldTitle,
                controller: _title,
                maxLength: 160,
                textInputAction: TextInputAction.next,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.requiredText(v, maxLength: 160),
                ),
                errorText: server('title'),
              ),
              AppTextField(
                label: l10n.quoteFieldDescription,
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
            ],
          ),
          FormSection(
            title: l10n.quoteSectionBudget,
            icon: Icons.payments_outlined,
            children: [
              AppTextField(
                label: l10n.fieldOptional(l10n.quoteFieldBudget),
                helperText: l10n.quoteFieldBudgetHint,
                controller: _budget,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(
                  l10n,
                  FormValidators.optionalPositiveMoney,
                ),
                errorText: server('budgetHint'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
