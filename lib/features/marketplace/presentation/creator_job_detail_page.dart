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
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/job_summary_card.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Une mission vue par un créateur (`/creator/jobs/:id`) : postuler avec son
/// prix, son délai et un message ; suivre ou retirer sa candidature.
class CreatorJobDetailPage extends ConsumerWidget {
  const new({required this.jobId, super.key});

  final String jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.jobDetailTitle)),
      body: AsyncValueView<JobView>(
        value: ref.watch(jobByIdProvider(jobId)),
        onRetry: () => ref.invalidate(jobByIdProvider(jobId)),
        errorMessage: (e) =>
            isNotFoundFailure(e) ? l10n.jobNotFound : errorMessageOf(l10n, e),
        data: (job) => _Detail(job: job),
      ),
    );
  }
}

class _Detail extends ConsumerWidget {
  const new({required this.job});

  final JobView job;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final application = job.myApplication;
    final open = job.status == JobStatus.OPEN;
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(jobByIdProvider(job.id ?? ''));
        await ref.read(jobByIdProvider(job.id ?? '').future);
      },
      child: ListView(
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
                  JobSummaryCard(job: job),
                  if (job.brandId != null)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: AppButton(
                        label: AppLocalizations.of(context).brandPublicLink,
                        icon: Icons.storefront_outlined,
                        variant: AppButtonVariant.text,
                        onPressed: () => unawaited(
                          context.push(AppRoutes.brandPublic(job.brandId!)),
                        ),
                      ),
                    ),
                  if (application != null)
                    _MyApplication(job: job, application: application)
                  else if (open)
                    _ApplyForm(jobId: job.id ?? '')
                  else
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.lg),
                      child: Text(
                        AppLocalizations.of(context).jobNotOpen,
                        style: context.text.bodyMedium,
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

class _MyApplication extends ConsumerWidget {
  const new({required this.job, required this.application});

  final JobView job;
  final ApplicationView application;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final state = ref.watch(marketplaceActionsProvider);
    final status =
        application.status ?? ApplicationStatus.unknownDefaultOpenApi;
    final price = application.price;
    final days = application.deliveryDays;
    final bookingId = application.bookingId;
    final withdrawable =
        status == ApplicationStatus.SUBMITTED ||
        status == ApplicationStatus.SHORTLISTED;

    Future<void> withdraw() async {
      final ok = await showConfirmDialog(
        context,
        title: l10n.applicationWithdrawConfirmTitle,
        body: l10n.applicationWithdrawConfirmBody,
        confirmLabel: l10n.applicationWithdraw,
        destructive: true,
      );
      if (ok) {
        await ref
            .read(marketplaceActionsProvider.notifier)
            .withdrawApplication(application);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarketSectionTitle(l10n.applicationMine),
        MarketCard(
          title: price == null
              ? ''
              : formatMoney(
                  price,
                  currency: application.currency,
                  locale: locale,
                ),
          badge: StatusBadge(
            label: applicationStatusLabel(l10n, status),
            tone: applicationStatusTone(status),
          ),
          subtitle: application.message,
          subtitleMaxLines: null,
          details: [if (days != null) l10n.marketDeliveryDays(days)],
          actions: [
            if (withdrawable)
              AppButton(
                label: l10n.applicationWithdraw,
                variant: AppButtonVariant.secondary,
                isLoading: state.isSubmitting,
                onPressed: () => unawaited(withdraw()),
              ),
            if (status == ApplicationStatus.ACCEPTED && bookingId != null)
              AppButton(
                label: l10n.marketOpenBooking,
                onPressed: () => unawaited(
                  context.push(AppRoutes.creatorBooking(bookingId)),
                ),
              ),
          ],
        ),
        FailureBanner(failure: state.failure),
      ],
    );
  }
}

class _ApplyForm extends ConsumerStatefulWidget {
  const new({required this.jobId});

  final String jobId;

  @override
  ConsumerState<_ApplyForm> createState() => _ApplyFormState();
}

class _ApplyFormState extends ConsumerState<_ApplyForm>
    with ResetMarketplaceActions {
  final _formKey = GlobalKey<FormState>();
  final _price = TextEditingController();
  final _days = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _price.dispose();
    _days.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final price = FormValidators.parseMoney(_price.text);
    final days = int.tryParse(_days.text.trim());
    if (price == null || days == null) return;
    final result = await ref
        .read(marketplaceActionsProvider.notifier)
        .apply(
          widget.jobId,
          ApplyRequest(
            price: price,
            deliveryDays: days,
            message: _message.text.trim(),
          ),
        );
    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).applySent)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);
    // Candidature déjà envoyée (autre appareil) : le message du serveur suffit.
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MarketSectionTitle(l10n.applyTitle),
          Text(l10n.applyHint, style: context.text.bodyMedium),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppTextField(
                  label: l10n.applyFieldPrice,
                  controller: _price,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(l10n, FormValidators.requiredMoney),
                  errorText: server('price'),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppTextField(
                  label: l10n.applyFieldDays,
                  controller: _days,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: validatorFor(l10n, FormValidators.requiredInt),
                  errorText: server('deliveryDays'),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: l10n.applyFieldMessage,
            controller: _message,
            maxLines: 5,
            maxLength: 2000,
            keyboardType: TextInputType.multiline,
            validator: validatorFor(
              l10n,
              (v) => FormValidators.requiredText(v, maxLength: 2000),
            ),
            errorText: server('message'),
          ),
          const SizedBox(height: AppSpacing.md),
          FailureBanner(failure: failure),
          if (failure != null) const SizedBox(height: AppSpacing.md),
          AppButton(
            label: l10n.applySubmit,
            isLoading: state.isSubmitting,
            expand: true,
            onPressed: () => unawaited(_submit()),
          ),
        ],
      ),
    );
  }
}
