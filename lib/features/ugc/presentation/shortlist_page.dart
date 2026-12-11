import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Présélection Brand Fit : les créateurs vérifiés, disponibles et payables,
/// classés par le serveur (jamais recalculés ici). La marque choisit ses
/// créateurs ou laisse le serveur prendre les meilleurs ; la campagne passe
/// alors en `MATCHING`.
class ShortlistPage extends ConsumerStatefulWidget {
  const new({required this.campaignId, super.key});

  final String campaignId;

  @override
  ConsumerState<ShortlistPage> createState() => _ShortlistPageState();
}

class _ShortlistPageState extends ConsumerState<ShortlistPage> {
  final Set<String> _selected = {};

  Future<void> _confirm(List<String>? ids) async {
    final ok = await ref
        .read(campaignActionsProvider(widget.campaignId).notifier)
        .confirmShortlist(ids);
    if (ok && mounted) {
      context.go(AppRoutes.brandUgcCampaign(widget.campaignId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = widget.campaignId;
    final shortlist = ref.watch(shortlistProvider(id));
    final campaign = ref.watch(campaignProvider(id));
    final action = ref.watch(campaignActionsProvider(id));
    final inSetup = campaign.value?.status == CampaignStatus.SETUP;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ugcShortlistTitle)),
      body: AsyncValueView<ShortlistView>(
        value: shortlist,
        onRetry: () => ref.invalidate(shortlistProvider(id)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (view) => (view.entries ?? const []).isEmpty,
        empty: EmptyView(
          icon: Icons.groups_outlined,
          title: l10n.ugcShortlistEmpty,
          message: l10n.ugcShortlistEmptyHint,
        ),
        data: (view) {
          final entries = view.entries ?? const <ShortlistEntry>[];
          return Column(
            children: [
              Expanded(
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
                            if (view.expectedCreators != null)
                              Text(
                                l10n.ugcShortlistTarget(view.expectedCreators!),
                                style: context.text.titleMedium,
                              ),
                            Text(
                              view.scoredBy == 'ai'
                                  ? l10n.ugcShortlistByAi
                                  : l10n.ugcShortlistByRules,
                              style: context.text.bodyMedium?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            if (!inSetup && campaign.hasValue)
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.md,
                                ),
                                child: SuccessBanner(
                                  message: l10n.ugcShortlistDone,
                                ),
                              ),
                            for (final e in entries)
                              _EntryTile(
                                entry: e,
                                selected: _selected.contains(e.creatorId),
                                enabled: inSetup && !action.isSubmitting,
                                onChanged: (on) => setState(() {
                                  final cid = e.creatorId;
                                  if (cid == null) return;
                                  on
                                      ? _selected.add(cid)
                                      : _selected.remove(cid);
                                }),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppBreakpoints.contentMax,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FailureBanner(failure: action.failure),
                        if (inSetup) ...[
                          AppButton(
                            label: l10n.ugcShortlistConfirm(_selected.length),
                            isLoading: action.isSubmitting,
                            onPressed: _selected.isEmpty
                                ? null
                                : () => unawaited(_confirm(_selected.toList())),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          AppButton(
                            label: l10n.ugcShortlistAuto,
                            variant: AppButtonVariant.secondary,
                            onPressed: action.isSubmitting
                                ? null
                                : () => unawaited(_confirm(null)),
                          ),
                        ] else
                          AppButton(
                            label: l10n.ugcCampaignOpen,
                            onPressed: () =>
                                context.go(AppRoutes.brandUgcCampaign(id)),
                          ),
                      ],
                    ),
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

class _EntryTile extends StatelessWidget {
  const new({
    required this.entry,
    required this.selected,
    required this.enabled,
    required this.onChanged,
  });

  final ShortlistEntry entry;
  final bool selected;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final number = NumberFormat.compact(locale: locale);
    final percent = NumberFormat.percentPattern(locale);
    final rate = NumberFormat.decimalPercentPattern(
      locale: locale,
      decimalDigits: 1,
    );
    final lines = <String>[
      if (entry.platform != null) socialPlatformLabel(entry.platform!),
      if (entry.handle != null) '@${entry.handle}',
      if (entry.avgViews != null)
        l10n.ugcAvgViews(number.format(entry.avgViews)),
      if (entry.engagementRate != null)
        l10n.ugcEngagement(rate.format(entry.engagementRate)),
      if (entry.pricePerVideo != null)
        l10n.ugcPricePerVideo(
          formatMoney(entry.pricePerVideo!, locale: locale),
        ),
    ];
    final fit = entry.brandFitScore;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: CheckboxListTile(
        value: selected,
        onChanged: enabled ? (v) => onChanged(v ?? false) : null,
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        title: Text(entry.displayName ?? '—', style: context.text.titleSmall),
        subtitle: Text(lines.join(' · ')),
        secondary: fit == null
            ? null
            : Semantics(
                label: l10n.ugcBrandFit(percent.format(fit)),
                child: ExcludeSemantics(
                  child: Chip(label: Text(percent.format(fit))),
                ),
              ),
      ),
    );
  }
}
