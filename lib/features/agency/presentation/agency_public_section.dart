import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/agency/application/agency_providers.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// L'agence d'un créateur sur son profil public : nom, présentation,
/// responsable de compte et membres, sans aucun pourcentage. N'affiche rien
/// pendant le chargement, en cas d'erreur ou quand il n'a pas d'agence.
class AgencyPublicSection extends ConsumerWidget {
  const new({required this.creatorId, super.key});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final agency = ref.watch(creatorAgencyProvider(creatorId)).value;
    if (agency == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final manager = agency.accountManager;
    final description = agency.description;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarketSectionTitle(l10n.agencyPublicTitle),
        Text(agency.name ?? '', style: context.text.titleMedium),
        if (description != null && description.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.xs),
            child: Text(description, style: context.text.bodyMedium),
          ),
        if (manager != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Text(
              l10n.agencyManagerLabel(manager.displayName ?? ''),
              style: context.text.bodyMedium,
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        for (final m in agency.members ?? const <MarketplaceCreatorView>[])
          MarketCreatorRow(creator: m),
      ],
    );
  }
}
