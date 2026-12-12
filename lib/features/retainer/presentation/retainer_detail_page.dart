import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/retainer/application/retainer_providers.dart';
import 'package:yougc/features/retainer/presentation/retainer_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un engagement mensuel : conditions, mensualités (une réservation chacune) et
/// actions. Le créateur accepte ou refuse une proposition ; l'un ou l'autre peut
/// y mettre fin (les réservations déjà créées restent). **Aucun prélèvement
/// automatique** : la marque paie chaque mensualité depuis sa réservation.
class RetainerDetailPage extends ConsumerStatefulWidget {
  const new({required this.retainerId, required this.role, super.key});

  final String retainerId;
  final AppRole role;

  @override
  ConsumerState<RetainerDetailPage> createState() => _RetainerDetailPageState();
}

class _RetainerDetailPageState extends ConsumerState<RetainerDetailPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(retainerActionsProvider.notifier).reset();
      }),
    );
  }

  Future<void> _end(RetainerView retainer) async {
    final l10n = AppLocalizations.of(context);
    final reason = await showReasonDialog(
      context,
      title: l10n.retainerEndTitle,
      body: l10n.retainerEndBody,
      label: l10n.retainerEndReason,
      confirmLabel: l10n.retainerEndAction,
      destructive: true,
    );
    if (reason == null || !mounted) return;
    await ref
        .read(retainerActionsProvider.notifier)
        .end(widget.retainerId, reason: reason.isEmpty ? null : reason);
  }

  Future<void> _decline() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l10n.retainerDeclineTitle,
      body: l10n.retainerDeclineBody,
      confirmLabel: l10n.retainerDecline,
      destructive: true,
    );
    if (ok && mounted) {
      await ref
          .read(retainerActionsProvider.notifier)
          .decline(widget.retainerId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final brand = widget.role == AppRole.brand;
    final actions = ref.watch(retainerActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.retainerTitle)),
      body: AsyncValueView<RetainerView>(
        value: ref.watch(retainerByIdProvider(widget.retainerId)),
        onRetry: () => ref.invalidate(retainerByIdProvider(widget.retainerId)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (retainer) {
          final status = retainer.status;
          final money = formatMoney(
            retainer.monthlyAmount ?? 0,
            currency: retainer.currency,
            locale: locale,
          );
          final cycles = retainer.cycles ?? const <RetainerCycleView>[];
          final next = retainer.nextCycleOn;
          final busy = actions.isSubmitting;
          return ListView(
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
                      FailureBanner(failure: actions.failure),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              retainer.title ?? '',
                              style: context.text.titleLarge,
                            ),
                          ),
                          StatusBadge(
                            label: retainerStatusLabel(l10n, status),
                            tone: retainerStatusTone(status),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        brand
                            ? l10n.retainerWithCreator(
                                retainer.creatorName ?? '',
                              )
                            : l10n.retainerWithBrand(retainer.brandName ?? ''),
                        style: context.text.bodyMedium,
                      ),
                      if ((retainer.description ?? '').isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.md),
                        Text(retainer.description!),
                      ],
                      const SizedBox(height: AppSpacing.md),
                      MarketFact(
                        icon: Icons.payments_outlined,
                        text: l10n.retainerMonthly(money),
                      ),
                      if (retainer.deliveryDays != null)
                        MarketFact(
                          icon: Icons.schedule_outlined,
                          text: l10n.retainerDelivery(retainer.deliveryDays!),
                        ),
                      if (retainer.startDate != null)
                        MarketFact(
                          icon: Icons.event_outlined,
                          text: l10n.retainerFrom(
                            shortDate(context, retainer.startDate!),
                          ),
                        ),
                      if (retainer.endDate != null)
                        MarketFact(
                          icon: Icons.event_busy_outlined,
                          text: l10n.retainerUntil(
                            shortDate(context, retainer.endDate!),
                          ),
                        ),
                      if (status == RetainerStatus.ACTIVE && next != null)
                        MarketFact(
                          icon: Icons.autorenew_rounded,
                          text: l10n.retainerNext(shortDate(context, next)),
                        ),
                      if ((retainer.endedReason ?? '').isNotEmpty &&
                          retainer.endedReason != 'END_DATE_REACHED')
                        MarketFact(
                          icon: Icons.info_outline,
                          text: l10n.retainerEndedReason(retainer.endedReason!),
                        ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        brand
                            ? l10n.retainerManualPayBrand
                            : l10n.retainerManualPayCreator,
                        style: context.text.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (!brand && status == RetainerStatus.PROPOSED) ...[
                        AppButton(
                          label: l10n.retainerAccept,
                          icon: Icons.check_rounded,
                          expand: true,
                          isLoading: busy,
                          onPressed: busy
                              ? null
                              : () => unawaited(
                                  ref
                                      .read(retainerActionsProvider.notifier)
                                      .accept(widget.retainerId),
                                ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        AppButton(
                          label: l10n.retainerDecline,
                          variant: AppButtonVariant.destructive,
                          expand: true,
                          onPressed: busy ? null : () => unawaited(_decline()),
                        ),
                      ],
                      if (status == RetainerStatus.ACTIVE ||
                          (brand && status == RetainerStatus.PROPOSED))
                        AppButton(
                          label: status == RetainerStatus.PROPOSED
                              ? l10n.retainerWithdraw
                              : l10n.retainerEndAction,
                          variant: AppButtonVariant.destructive,
                          expand: true,
                          onPressed: busy
                              ? null
                              : () => unawaited(_end(retainer)),
                        ),
                      const SizedBox(height: AppSpacing.xl),
                      MarketSectionTitle(l10n.retainerCycles),
                      if (cycles.isEmpty)
                        Text(l10n.retainerNoCycle)
                      else
                        for (final cycle in cycles)
                          Card(
                            child: ListTile(
                              leading: const Icon(Icons.receipt_long_outlined),
                              title: Text(
                                cycle.dueOn == null
                                    ? ''
                                    : shortDate(context, cycle.dueOn!),
                              ),
                              subtitle: Text(
                                brand
                                    ? l10n.retainerCycleBrand
                                    : l10n.retainerCycleCreator,
                              ),
                              trailing: const Icon(Icons.chevron_right_rounded),
                              onTap: cycle.bookingId == null
                                  ? null
                                  : () => unawaited(
                                      context.push(
                                        brand
                                            ? AppRoutes.brandBooking(
                                                cycle.bookingId!,
                                              )
                                            : AppRoutes.creatorBooking(
                                                cycle.bookingId!,
                                              ),
                                      ),
                                    ),
                            ),
                          ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
