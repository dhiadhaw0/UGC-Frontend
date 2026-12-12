import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/components/photo_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/catalog/application/catalog_providers.dart';
import 'package:yougc/features/catalog/domain/catalog_labels.dart';
import 'package:yougc/features/catalog/presentation/category_icon.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

String _errorText(AppLocalizations l10n, Object e) =>
    e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected;

/// Catalogue de production (lecture seule) : types, tailles de campagne et
/// fourchettes de tarifs. Le choix d'un type démarre le Smart Brief (F3).
class CatalogPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.catalogTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.catalogTabProductions),
              Tab(text: l10n.catalogTabRates),
            ],
          ),
        ),
        body: const TabBarView(children: [_ProductionsTab(), _RatesTab()]),
      ),
    );
  }
}

class _ProductionsTab extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final types = ref.watch(productionTypesProvider);

    return AsyncValueView<List<ProductionTypeView>>(
      value: types,
      onRetry: () => ref.invalidate(productionTypesProvider),
      errorMessage: (e) => _errorText(l10n, e),
      isEmpty: (d) => d.isEmpty,
      empty: EmptyView(title: l10n.catalogEmpty),
      data: (list) {
        // Regroupe par catégorie en gardant l'ordre du serveur.
        final byCategory = <ProductionCategory, List<ProductionTypeView>>{};
        for (final t in list) {
          byCategory
              .putIfAbsent(
                t.category ?? ProductionCategory.unknownDefaultOpenApi,
                () => [],
              )
              .add(t);
        }
        return ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            for (final entry in byCategory.entries) ...[
              Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.md,
                  bottom: AppSpacing.md,
                ),
                child: Semantics(
                  header: true,
                  child: PhotoCard(
                    image: productionCategoryImage(entry.key),
                    title: productionCategoryLabel(l10n, entry.key),
                    aspectRatio: 21 / 9,
                  ),
                ),
              ),
              for (final (index, type) in entry.value.indexed)
                Reveal(
                  index: index,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _ProductionTypeCard(type: type),
                  ),
                ),
            ],
          ],
        );
      },
    );
  }
}

class _ProductionTypeCard extends StatelessWidget {
  const new({required this.type});

  final ProductionTypeView type;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final complexity =
        type.complexity ?? ProductionComplexity.unknownDefaultOpenApi;
    return PressScale(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            showDragHandle: true,
            builder: (_) => _ProductionTypeSheet(type: type),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: context.colors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Icon(
                      productionCategoryIcon(
                        type.category ??
                            ProductionCategory.unknownDefaultOpenApi,
                      ),
                      color: context.colors.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(type.name ?? '', style: context.text.titleSmall),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${l10n.catalogComplexity} : ${complexityLabel(l10n, complexity)}',
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (type.campaign == true)
                  StatusBadge(
                    label: l10n.catalogCampaignBadge,
                    tone: StatusTone.info,
                  ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductionTypeSheet extends StatelessWidget {
  const new({required this.type});

  final ProductionTypeView type;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final modes = type.bookingModes ?? const <BookingMode>[];
    final roles = type.defaultRoles ?? const <DefaultRoleView>[];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(type.name ?? '', style: context.text.titleLarge),
            if (type.description != null && type.description!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(type.description!, style: context.text.bodyMedium),
            ],
            if (modes.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              Text(l10n.catalogModes, style: context.text.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final m in modes)
                    Chip(label: Text(bookingModeLabel(l10n, m))),
                ],
              ),
            ],
            if (roles.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              Text(l10n.catalogTeam, style: context.text.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              for (final r in roles)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Text(
                    (r.required_ ?? false)
                        ? l10n.catalogRoleRequired(
                            creativeRoleLabel(
                              l10n,
                              r.role ?? CreativeRole.unknownDefaultOpenApi,
                            ),
                            r.quantity ?? 1,
                          )
                        : l10n.catalogRoleOptional(
                            creativeRoleLabel(
                              l10n,
                              r.role ?? CreativeRole.unknownDefaultOpenApi,
                            ),
                            r.quantity ?? 1,
                          ),
                  ),
                ),
            ],
            if (type.id != null && (type.active ?? true)) ...[
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: l10n.catalogStartBrief,
                icon: Icons.edit_note,
                expand: true,
                onPressed: () {
                  Navigator.of(context).pop();
                  unawaited(
                    context.push(AppRoutes.brandBriefNewWithType(type.id!)),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RatesTab extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final sizes = ref.watch(campaignSizesProvider);
    final rates = ref.watch(rateRangesProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.catalogCampaignSizes,
            style: context.text.titleMedium,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          // Hauteur donnée à la zone chargeable : elle vit dans une ListView.
          height: sizes.hasValue && (sizes.value?.isNotEmpty ?? false)
              ? null
              : 160,
          child: AsyncValueView<List<CampaignSizeView>>(
            value: sizes,
            onRetry: () => ref.invalidate(campaignSizesProvider),
            errorMessage: (e) => _errorText(l10n, e),
            isEmpty: (d) => d.isEmpty,
            empty: EmptyView(title: l10n.catalogEmpty),
            data: (list) => Column(
              children: [
                for (final size in list)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _CampaignSizeCard(size: size, locale: locale),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Semantics(
          header: true,
          child: Text(l10n.catalogRateRanges, style: context.text.titleMedium),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.catalogRateHint,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: rates.hasValue && (rates.value?.isNotEmpty ?? false)
              ? null
              : 160,
          child: AsyncValueView<List<RateRangeView>>(
            value: rates,
            onRetry: () => ref.invalidate(rateRangesProvider),
            errorMessage: (e) => _errorText(l10n, e),
            isEmpty: (d) => d.isEmpty,
            empty: EmptyView(title: l10n.catalogEmpty),
            data: (list) {
              final byRole = <CreativeRole, List<RateRangeView>>{};
              for (final r in list) {
                byRole
                    .putIfAbsent(
                      r.role ?? CreativeRole.unknownDefaultOpenApi,
                      () => [],
                    )
                    .add(r);
              }
              return Column(
                children: [
                  for (final entry in byRole.entries)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _RoleRatesCard(
                        role: entry.key,
                        ranges: entry.value,
                        locale: locale,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CampaignSizeCard extends StatelessWidget {
  const new({required this.size, required this.locale});

  final CampaignSizeView size;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final range = formatMoneyRange(
      size.minBudget,
      size.maxBudget,
      currency: size.currency,
      locale: locale,
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              campaignSizeLabel(
                l10n,
                size.size ?? CampaignSize.unknownDefaultOpenApi,
              ),
              style: context.text.titleSmall,
            ),
            if (range != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.catalogSizeBudget(range)),
            ],
            if (size.maxPhotos != null && size.maxPhotos! > 0)
              Text(
                l10n.catalogSizePhotos(size.minPhotos ?? 0, size.maxPhotos!),
              ),
            if (size.maxVideos != null && size.maxVideos! > 0)
              Text(
                l10n.catalogSizeVideos(size.minVideos ?? 0, size.maxVideos!),
              ),
            if (size.description != null && size.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(
                  size.description!,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _RoleRatesCard extends StatelessWidget {
  const new({required this.role, required this.ranges, required this.locale});

  final CreativeRole role;
  final List<RateRangeView> ranges;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(creativeRoleLabel(l10n, role), style: context.text.titleSmall),
            const SizedBox(height: AppSpacing.sm),
            for (final r in ranges)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        budgetTierLabel(
                          l10n,
                          r.budgetTier ?? BudgetTier.unknownDefaultOpenApi,
                        ),
                      ),
                    ),
                    Text(
                      formatMoneyRange(
                            r.minRate,
                            r.maxRate,
                            currency: r.currency,
                            locale: locale,
                          ) ??
                          '',
                      style: context.text.bodyMedium,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
