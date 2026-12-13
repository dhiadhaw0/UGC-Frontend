import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/capsule_header.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/admin/presentation/admin_home_growth.dart';
import 'package:yougc/features/admin/presentation/admin_home_sections.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Accueil d'un administrateur **non super** : seuls les blocs de son rôle
/// (finance, modération ou support), puis les courbes de croissance. Le serveur
/// ne renseigne que ce que le rôle peut voir ; l'écran affiche ce qu'il reçoit.
class AdminRoleHome extends ConsumerWidget {
  const new({required this.view, super.key});

  final AdminHomeView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = view.role;
    return Scaffold(
      body: Column(
        children: [
          CapsuleHeader(
            title: l10n.homeAdminTitle,
            bottom: Text(
              role == null
                  ? l10n.adminHeroSubtitle
                  : adminRoleLabel(l10n, role),
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(adminHomeProvider);
                await ref.read(adminHomeProvider.future);
              },
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: AppBreakpoints.desktop - AppSpacing.xxl * 2,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (view.finance != null)
                            AdminFinanceSection(finance: view.finance!),
                          if (view.moderation != null)
                            AdminModerationSection(
                              moderation: view.moderation!,
                            ),
                          if (view.support != null)
                            AdminSupportSection(support: view.support!),
                          if (view.growth != null)
                            AdminGrowthSection(growth: view.growth!),
                        ],
                      ),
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
