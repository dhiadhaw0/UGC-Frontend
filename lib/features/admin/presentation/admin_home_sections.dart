import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/presentation/admin_stat_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

// Blocs de l'accueil de l'administrateur. Chaque bloc ne s'affiche que si le
// serveur l'a renseigné pour le rôle de l'administrateur ; chiffres et
// montants sont ceux du serveur (jamais de somme entre devises).

/// Titre d'un bloc.
class AdminHomeTitle extends StatelessWidget {
  const new(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xl, bottom: AppSpacing.sm),
    child: Semantics(
      header: true,
      child: Text(
        text,
        style: context.text.titleMedium?.copyWith(fontWeight: FontWeight.w800),
      ),
    ),
  );
}

/// Tuiles sur deux colonnes.
class _TileGrid extends StatelessWidget {
  const new(this.tiles);

  final List<AdminTileData> tiles;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final width = (box.maxWidth - AppSpacing.md) / 2;
        return Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            for (final t in tiles) AdminStatTile(data: t, width: width),
          ],
        );
      },
    );
  }
}

/// Un montant par devise, une ligne chacun.
class _MoneyLines extends StatelessWidget {
  const new(this.amounts);

  final List<PerformanceMoney> amounts;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final m in amounts)
          Text(
            formatMoney(m.amount ?? 0, currency: m.currency, locale: locale),
            style: context.text.titleMedium,
          ),
      ],
    );
  }
}

void _open(BuildContext context, String route) =>
    unawaited(context.push(route));

// ------------------------------------------------------------------- SUPER

/// Alertes du super-administrateur : tout ce qui demande une action.
class AdminAlertsSection extends StatelessWidget {
  const new({required this.alerts, super.key});

  final AdminHomeAlerts alerts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tiles = [
      AdminTileData(
        label: l10n.ahAlertWithdrawals,
        value: '${alerts.withdrawalsPending ?? 0}',
        icon: Icons.account_balance_rounded,
        count: alerts.withdrawalsPending ?? 0,
        onTap: () => _open(context, AppRoutes.adminWithdrawals),
      ),
      AdminTileData(
        label: l10n.ahAlertDisputes,
        value: '${alerts.disputesOver48h ?? 0}',
        icon: Icons.gavel_rounded,
        count: alerts.disputesOver48h ?? 0,
        onTap: () => context.go(AppRoutes.adminDisputes),
      ),
      AdminTileData(
        label: l10n.ahAlertScanStuck,
        value: '${alerts.filesScanStuck ?? 0}',
        icon: Icons.bug_report_rounded,
        count: alerts.filesScanStuck ?? 0,
        onTap: () => _open(context, AppRoutes.adminFiles),
      ),
      AdminTileData(
        label: l10n.ahAlertScanError,
        value: '${alerts.filesScanError ?? 0}',
        icon: Icons.report_problem_rounded,
        count: alerts.filesScanError ?? 0,
        onTap: () => _open(context, AppRoutes.adminFiles),
      ),
      AdminTileData(
        label: l10n.ahAlertLedger,
        value: '${alerts.ledgerUnbalanced ?? 0}',
        icon: Icons.balance_rounded,
        count: alerts.ledgerUnbalanced ?? 0,
        onTap: () => context.go(AppRoutes.adminPayments),
      ),
    ];
    final clear = tiles.every((t) => (t.count ?? 0) == 0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminHomeTitle(l10n.ahAlertsTitle),
        if (clear)
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.check_circle_rounded,
                  color: context.semantic.accent,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  l10n.ahAlertsAllClear,
                  style: context.text.bodyMedium,
                ),
              ),
            ],
          )
        else
          _TileGrid(tiles),
      ],
    );
  }
}

// ----------------------------------------------------------------- FINANCE

/// Bloc finance : séquestre, retraits à virer, documents du mois,
/// remboursements récents et rapprochement.
class AdminFinanceSection extends StatelessWidget {
  const new({required this.finance, super.key});

  final AdminHomeFinance finance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final docs = finance.documentsThisMonth;
    final refunds = finance.refundsLast30Days ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminHomeTitle(l10n.ahFinanceTitle),
        for (final m in finance.escrow ?? const <PerformanceMoney>[]) ...[
          AdminEscrowCard(
            label: l10n.ahFinanceEscrow,
            value: formatMoney(
              m.amount ?? 0,
              currency: m.currency,
              locale: locale,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        _TileGrid([
          AdminTileData(
            label: l10n.ahFinanceWithdrawals,
            value: '${finance.withdrawalsToPay ?? 0}',
            icon: Icons.account_balance_rounded,
            count: finance.withdrawalsToPay ?? 0,
            onTap: () => _open(context, AppRoutes.adminWithdrawals),
          ),
        ]),
        if ((finance.withdrawalsToPayTotals ?? const []).isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.ahFinanceWithdrawalsTotal,
                    style: context.text.labelLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  _MoneyLines(finance.withdrawalsToPayTotals!),
                ],
              ),
            ),
          ),
        ],
        if (docs != null) ...[
          AdminHomeTitle(l10n.ahFinanceDocuments),
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _open(context, AppRoutes.adminInvoices),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    _CountRow(l10n.ahDocInvoices, docs.commissionInvoices ?? 0),
                    _CountRow(l10n.ahDocStatements, docs.payoutStatements ?? 0),
                    _CountRow(
                      l10n.ahDocCertificates,
                      docs.withholdingCertificates ?? 0,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        AdminHomeTitle(l10n.ahFinanceRefunds),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.ahFinanceRefundsCount(refunds),
                  style: context.text.bodyLarge,
                ),
                if ((finance.refundsLast30DaysTotals ?? const [])
                    .isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  _MoneyLines(finance.refundsLast30DaysTotals!),
                ],
              ],
            ),
          ),
        ),
        if (finance.reconciliation != null)
          _ReconciliationCard(reconciliation: finance.reconciliation!),
      ],
    );
  }
}

class _CountRow extends StatelessWidget {
  const new(this.label, this.count);

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: context.text.bodyMedium)),
          const SizedBox(width: AppSpacing.md),
          Text(
            '$count',
            style: context.text.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

/// Rapprochement interne : un contrôle par ligne, « Tout concorde » ou
/// « À vérifier ». Le serveur dit s'il y a un écart ; l'écran ne le recalcule pas.
class _ReconciliationCard extends StatelessWidget {
  const new({required this.reconciliation});

  final AdminHomeReconciliation reconciliation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final ok = reconciliation.consistent ?? false;
    String label(String? code) => switch (code) {
      'LEDGER_BALANCED' => l10n.ahCheckLedger,
      'ESCROW_MATCHES_SPLITS' => l10n.ahCheckEscrow,
      'WITHDRAWALS_HELD' => l10n.ahCheckWithdrawals,
      _ => code ?? '',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminHomeTitle(l10n.ahReconTitle),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    ExcludeSemantics(
                      child: Icon(
                        ok
                            ? Icons.check_circle_rounded
                            : Icons.warning_amber_rounded,
                        color: ok
                            ? context.semantic.accent
                            : context.colors.error,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        ok ? l10n.ahReconOk : l10n.ahReconIssue,
                        style: context.text.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.ahReconIntro,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                for (final c
                    in reconciliation.checks ?? const <AdminHomeCheck>[])
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xs,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExcludeSemantics(
                          child: Icon(
                            (c.ok ?? false)
                                ? Icons.check_rounded
                                : Icons.close_rounded,
                            size: AppSpacing.lg,
                            color: (c.ok ?? false)
                                ? context.semantic.accent
                                : context.colors.error,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                label(c.code),
                                style: context.text.bodyMedium,
                              ),
                              if (!(c.ok ?? false)) ...[
                                Text(
                                  l10n.ahCheckCount(c.count ?? 0),
                                  style: context.text.bodySmall?.copyWith(
                                    color: context.colors.error,
                                  ),
                                ),
                                for (final d
                                    in c.differences ??
                                        const <PerformanceMoney>[])
                                  Text(
                                    l10n.ahCheckGap(
                                      formatMoney(
                                        d.amount ?? 0,
                                        currency: d.currency,
                                        locale: locale,
                                      ),
                                    ),
                                    style: context.text.bodySmall?.copyWith(
                                      color: context.colors.error,
                                    ),
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------- MODÉRATION

/// Bloc modération : créateurs à valider (avec accès à la vérification par
/// lot), signalements, suspensions récentes et litiges.
class AdminModerationSection extends StatelessWidget {
  const new({required this.moderation, super.key});

  final AdminHomeModeration moderation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminHomeTitle(l10n.ahModerationTitle),
        _TileGrid([
          AdminTileData(
            label: l10n.ahModPending,
            value: '${moderation.creatorsPending ?? 0}',
            icon: Icons.how_to_reg_rounded,
            count: moderation.creatorsPending ?? 0,
            onTap: () => context.go(AppRoutes.adminCreators),
          ),
          AdminTileData(
            label: l10n.ahModReports,
            value: '${moderation.reportsOpen ?? 0}',
            icon: Icons.flag_rounded,
            count: moderation.reportsOpen ?? 0,
            onTap: () => _open(context, AppRoutes.adminReports),
          ),
          AdminTileData(
            label: l10n.ahModSuspended,
            value: '${moderation.usersSuspendedLast7Days ?? 0}',
            icon: Icons.person_off_rounded,
            onTap: () => _open(context, AppRoutes.adminUsers),
          ),
          AdminTileData(
            label: l10n.ahModDisputes,
            value: '${moderation.disputesOpen ?? 0}',
            icon: Icons.gavel_rounded,
            count: moderation.disputesOpen ?? 0,
            onTap: () => context.go(AppRoutes.adminDisputes),
          ),
        ]),
        if ((moderation.creatorsPending ?? 0) > 0) ...[
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: l10n.ahModBatch,
              icon: Icons.checklist_rounded,
              onPressed: () => context.go(AppRoutes.adminCreators),
            ),
          ),
        ],
      ],
    );
  }
}

// ----------------------------------------------------------------- SUPPORT

/// Bloc support : tickets en attente, médiations et délai moyen de première
/// réponse (calculé par le serveur sur les 30 derniers jours).
class AdminSupportSection extends StatelessWidget {
  const new({required this.support, super.key});

  final AdminHomeSupport support;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final hours = support.averageFirstResponseHours;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminHomeTitle(l10n.ahSupportTitle),
        _TileGrid([
          AdminTileData(
            label: l10n.ahSupWaiting,
            value: '${support.ticketsAwaitingReply ?? 0}',
            icon: Icons.support_agent_rounded,
            count: support.ticketsAwaitingReply ?? 0,
            onTap: () => _open(context, AppRoutes.adminSupport),
          ),
          AdminTileData(
            label: l10n.ahSupMediations,
            value: '${support.mediationsOpen ?? 0}',
            icon: Icons.handshake_rounded,
            count: support.mediationsOpen ?? 0,
            onTap: () => _open(context, AppRoutes.adminSupport),
          ),
        ]),
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.ahSupAverage, style: context.text.labelLarge),
                const SizedBox(height: AppSpacing.xs),
                if (hours == null)
                  Text(l10n.ahSupNone, style: context.text.bodyMedium)
                else ...[
                  Text(
                    l10n.ahSupAverageValue(
                      NumberFormat.decimalPatternDigits(
                        locale: locale,
                        decimalDigits: 1,
                      ).format(hours),
                    ),
                    style: context.text.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    l10n.ahSupSamples(support.firstResponseSamples ?? 0),
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
