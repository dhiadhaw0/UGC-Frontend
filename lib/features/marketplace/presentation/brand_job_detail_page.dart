import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/job_summary_card.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ordre d'affichage des candidatures (comparaison côté marque).
enum ApplicationSort { received, price, delay }

/// Une mission de la marque et ses candidatures (`/brand/jobs/:id`) : comparer,
/// présélectionner, refuser, ou retenir un créateur (le serveur crée alors la
/// réservation à payer en séquestre et refuse les autres candidats).
class BrandJobDetailPage extends ConsumerStatefulWidget {
  const new({required this.jobId, super.key});

  final String jobId;

  @override
  ConsumerState<BrandJobDetailPage> createState() => _BrandJobDetailPageState();
}

class _BrandJobDetailPageState extends ConsumerState<BrandJobDetailPage>
    with ResetMarketplaceActions {
  ApplicationSort _sort = ApplicationSort.received;

  MarketplaceActions get _actions =>
      ref.read(marketplaceActionsProvider.notifier);

  Future<void> _confirmAndRun({
    required String title,
    required String body,
    required String confirmLabel,
    required Future<bool> Function() action,
    bool destructive = false,
  }) async {
    final ok = await showConfirmDialog(
      context,
      title: title,
      body: body,
      confirmLabel: confirmLabel,
      destructive: destructive,
    );
    if (ok && mounted) await action();
  }

  Future<void> _hire(ApplicationView application) async {
    final l10n = AppLocalizations.of(context);
    final id = application.id;
    if (id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: l10n.applicationHireConfirmTitle,
      body: l10n.applicationHireConfirmBody,
      confirmLabel: l10n.applicationHire,
    );
    if (!ok || !mounted) return;
    final hired = await _actions.hire(widget.jobId, id);
    final bookingId = hired?.bookingId;
    if (hired != null && bookingId != null && mounted) {
      unawaited(context.push(AppRoutes.brandBooking(bookingId)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final job = ref.watch(jobByIdProvider(widget.jobId));
    final state = ref.watch(marketplaceActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.jobDetailTitle)),
      body: AsyncValueView<JobView>(
        value: job,
        onRetry: () => ref.invalidate(jobByIdProvider(widget.jobId)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (view) => RefreshIndicator(
          onRefresh: () async {
            ref
              ..invalidate(jobByIdProvider(widget.jobId))
              ..invalidate(jobApplicationsProvider(widget.jobId));
            await ref.read(jobByIdProvider(widget.jobId).future);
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
                      JobSummaryCard(job: view),
                      const SizedBox(height: AppSpacing.md),
                      _JobActions(
                        job: view,
                        busy: state.isSubmitting,
                        onEdit: () => unawaited(
                          context.push(AppRoutes.brandJobEdit(widget.jobId)),
                        ),
                        onClose: () => unawaited(
                          _confirmAndRun(
                            title: l10n.jobCloseConfirmTitle,
                            body: l10n.jobCloseConfirmBody,
                            confirmLabel: l10n.jobClose,
                            action: () => _actions.closeJob(widget.jobId),
                          ),
                        ),
                        onReopen: () =>
                            unawaited(_actions.reopenJob(widget.jobId)),
                        onCancel: () => unawaited(
                          _confirmAndRun(
                            title: l10n.jobCancelConfirmTitle,
                            body: l10n.jobCancelConfirmBody,
                            confirmLabel: l10n.jobCancel,
                            destructive: true,
                            action: () => _actions.cancelJob(widget.jobId),
                          ),
                        ),
                      ),
                      if (state.failure != null) ...[
                        const SizedBox(height: AppSpacing.md),
                        FailureBanner(failure: state.failure),
                      ],
                      MarketSectionTitle(
                        l10n.jobApplicationsTitle(view.applicationCount ?? 0),
                      ),
                      _Applications(
                        job: view,
                        sort: _sort,
                        onSort: (s) => setState(() => _sort = s),
                        busy: state.isSubmitting,
                        onShortlist: (a) => unawaited(
                          _actions.shortlistApplication(
                            widget.jobId,
                            a.id ?? '',
                          ),
                        ),
                        onReject: (a) => unawaited(
                          _confirmAndRun(
                            title: l10n.applicationRejectConfirmTitle,
                            body: l10n.applicationRejectConfirmBody,
                            confirmLabel: l10n.applicationReject,
                            destructive: true,
                            action: () => _actions.rejectApplication(
                              widget.jobId,
                              a.id ?? '',
                            ),
                          ),
                        ),
                        onHire: (a) => unawaited(_hire(a)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _JobActions extends StatelessWidget {
  const new({
    required this.job,
    required this.busy,
    required this.onEdit,
    required this.onClose,
    required this.onReopen,
    required this.onCancel,
  });

  final JobView job;
  final bool busy;
  final VoidCallback onEdit;
  final VoidCallback onClose;
  final VoidCallback onReopen;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = job.status;
    final editable = status == JobStatus.OPEN || status == JobStatus.CLOSED;
    if (!editable) return const SizedBox.shrink();
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        AppButton(
          label: l10n.jobEdit,
          icon: Icons.edit_outlined,
          variant: AppButtonVariant.secondary,
          onPressed: busy ? null : onEdit,
        ),
        if (status == JobStatus.OPEN)
          AppButton(
            label: l10n.jobClose,
            icon: Icons.lock_outline_rounded,
            variant: AppButtonVariant.secondary,
            onPressed: busy ? null : onClose,
          )
        else
          AppButton(
            label: l10n.jobReopen,
            icon: Icons.lock_open_rounded,
            variant: AppButtonVariant.secondary,
            onPressed: busy ? null : onReopen,
          ),
        AppButton(
          label: l10n.jobCancel,
          icon: Icons.cancel_outlined,
          variant: AppButtonVariant.text,
          onPressed: busy ? null : onCancel,
        ),
      ],
    );
  }
}

class _Applications extends ConsumerWidget {
  const new({
    required this.job,
    required this.sort,
    required this.onSort,
    required this.busy,
    required this.onShortlist,
    required this.onReject,
    required this.onHire,
  });

  final JobView job;
  final ApplicationSort sort;
  final ValueChanged<ApplicationSort> onSort;
  final bool busy;
  final ValueChanged<ApplicationView> onShortlist;
  final ValueChanged<ApplicationView> onReject;
  final ValueChanged<ApplicationView> onHire;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final jobId = job.id ?? '';
    final applications = ref.watch(jobApplicationsProvider(jobId));
    return InlineAsyncView<List<ApplicationView>>(
      value: applications,
      onRetry: () => ref.invalidate(jobApplicationsProvider(jobId)),
      errorMessage: (e) => errorMessageOf(l10n, e),
      isEmpty: (list) => list.isEmpty,
      emptyMessage: l10n.jobApplicationsEmpty,
      data: (list) {
        final sorted = [...list];
        switch (sort) {
          case ApplicationSort.received:
            break;
          case ApplicationSort.price:
            sorted.sort((a, b) => (a.price ?? 0).compareTo(b.price ?? 0));
          case ApplicationSort.delay:
            sorted.sort(
              (a, b) => (a.deliveryDays ?? 0).compareTo(b.deliveryDays ?? 0),
            );
        }
        final hiring =
            job.status == JobStatus.OPEN || job.status == JobStatus.CLOSED;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilterChipBar<ApplicationSort>(
                selected: sort,
                onSelected: onSort,
                options: [
                  (ApplicationSort.received, l10n.applicationSortReceived),
                  (ApplicationSort.price, l10n.applicationSortPrice),
                  (ApplicationSort.delay, l10n.applicationSortDelay),
                ],
              ),
            ),
            for (final (index, a) in sorted.indexed)
              _ApplicationCard(
                application: a,
                index: index,
                hiring: hiring,
                busy: busy,
                onShortlist: () => onShortlist(a),
                onReject: () => onReject(a),
                onHire: () => onHire(a),
              ),
          ],
        );
      },
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  const new({
    required this.application,
    required this.index,
    required this.hiring,
    required this.busy,
    required this.onShortlist,
    required this.onReject,
    required this.onHire,
  });

  final ApplicationView application;
  final int index;
  final bool hiring;
  final bool busy;
  final VoidCallback onShortlist;
  final VoidCallback onReject;
  final VoidCallback onHire;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final status =
        application.status ?? ApplicationStatus.unknownDefaultOpenApi;
    final price = application.price;
    final days = application.deliveryDays;
    final bookingId = application.bookingId;
    final open =
        hiring &&
        (status == ApplicationStatus.SUBMITTED ||
            status == ApplicationStatus.SHORTLISTED);
    return MarketCard(
      index: index,
      title: price == null
          ? ''
          : formatMoney(price, currency: application.currency, locale: locale),
      badge: StatusBadge(
        label: applicationStatusLabel(l10n, status),
        tone: applicationStatusTone(status),
      ),
      creator: application.creator,
      subtitle: application.message,
      subtitleMaxLines: null,
      details: [if (days != null) l10n.marketDeliveryDays(days)],
      actions: [
        if (open && status == ApplicationStatus.SUBMITTED)
          AppButton(
            label: l10n.applicationShortlist,
            variant: AppButtonVariant.secondary,
            onPressed: busy ? null : onShortlist,
          ),
        if (open)
          AppButton(
            label: l10n.applicationHire,
            onPressed: busy ? null : onHire,
          ),
        if (open)
          AppButton(
            label: l10n.applicationReject,
            variant: AppButtonVariant.text,
            onPressed: busy ? null : onReject,
          ),
        if (status == ApplicationStatus.ACCEPTED && bookingId != null)
          AppButton(
            label: l10n.marketOpenBooking,
            variant: AppButtonVariant.secondary,
            onPressed: () =>
                unawaited(context.push(AppRoutes.brandBooking(bookingId))),
          ),
      ],
    );
  }
}
