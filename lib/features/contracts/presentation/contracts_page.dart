import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/contracts/application/contracts_providers.dart';
import 'package:yougc/features/contracts/presentation/contract_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Contrats d'un projet : la marque les prépare, chaque créateur voit les siens.
class ContractsPage extends ConsumerStatefulWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  ConsumerState<ContractsPage> createState() => _ContractsPageState();
}

class _ContractsPageState extends ConsumerState<ContractsPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(contractActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isBrand = ref.watch(currentRoleProvider) == AppRole.brand;
    final provider = contractsProvider(widget.bookingId);
    ref.watch(contractActionsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.contractsTitle)),
      body: AsyncValueView<List<ContractSummaryView>>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (list) => list.isEmpty && !isBrand,
        empty: EmptyView(
          message: l10n.contractsEmptyCreator,
          icon: Icons.gavel_outlined,
        ),
        data: (list) => ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            if (list.isEmpty) Text(l10n.contractsEmptyBrand),
            for (final c in list)
              MarketCard(
                title: c.creatorName ?? '',
                subtitle: c.title,
                badge: StatusBadge(
                  label: contractStatusLabel(
                    l10n,
                    c.status ?? ContractStatus.unknownDefaultOpenApi,
                  ),
                  tone: contractStatusTone(
                    c.status ?? ContractStatus.unknownDefaultOpenApi,
                  ),
                ),
                details: [
                  l10n.contractVersion(c.version ?? 1),
                  if (c.signedByBrand ?? false) l10n.contractSignedByBrand,
                  if (c.signedByCreator ?? false) l10n.contractSignedByCreator,
                ],
                onTap: c.id == null
                    ? null
                    : () => unawaited(
                        context.push(
                          isBrand
                              ? AppRoutes.brandContract(widget.bookingId, c.id!)
                              : AppRoutes.creatorContract(
                                  widget.bookingId,
                                  c.id!,
                                ),
                        ),
                      ),
              ),
            if (isBrand)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppButton(
                  label: l10n.contractNew,
                  icon: Icons.add,
                  variant: AppButtonVariant.text,
                  onPressed: () => unawaited(
                    context.push(AppRoutes.brandContractNew(widget.bookingId)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
