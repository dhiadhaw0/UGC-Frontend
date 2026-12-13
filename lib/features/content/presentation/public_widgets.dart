import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Langue (`fr`, `en`, `ar`) demandée au serveur : celle de l'interface.
String contentLanguageOf(BuildContext context) =>
    Localizations.localeOf(context).languageCode;

/// Écran de contenu public : barre d'application et colonne de lecture
/// centrée. Sans écran précédent (lien direct), un bouton ramène à l'accueil.
class PublicScaffold extends StatelessWidget {
  const new({required this.title, required this.children, super.key});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: context.canPop()
            ? null
            : IconButton(
                icon: const Icon(Icons.home_outlined),
                tooltip: l10n.contentBack,
                onPressed: () => context.go(AppRoutes.splash),
              ),
      ),
      body: PublicColumn(children: children),
    );
  }
}

/// Colonne de lecture qui défile, centrée et bornée en largeur.
class PublicColumn extends StatelessWidget {
  const new({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ListView(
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
              ...children,
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    ],
  );
}

/// Colonne de l'accueil public : plus large qu'une page de lecture, pour les
/// grilles de métiers et de témoignages.
class LandingColumn extends StatelessWidget {
  const new({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(AppSpacing.lg),
    children: [
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.landingMax,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ...children,
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    ],
  );
}

/// Carte cliquable d'une page de contenu : titre, résumé, flèche.
class ContentCard extends StatelessWidget {
  const new({
    required this.page,
    required this.onTap,
    this.index = 0,
    super.key,
  });

  final ContentPageSummary page;
  final VoidCallback onTap;
  final int index;

  @override
  Widget build(BuildContext context) {
    final summary = page.summary;
    return Reveal(
      index: index,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(page.title ?? '', style: context.text.titleMedium),
                        if (summary != null && summary.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            summary,
                            style: context.text.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Liens vers les textes légaux (pied de l'accueil, formulaire d'inscription).
class LegalLinks extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSpacing.sm,
      children: [
        TextButton(
          onPressed: () => unawaited(context.push(AppRoutes.legal('TERMS'))),
          child: Text(l10n.contentLegalTerms),
        ),
        TextButton(
          onPressed: () => unawaited(context.push(AppRoutes.legal('PRIVACY'))),
          child: Text(l10n.contentLegalPrivacy),
        ),
      ],
    );
  }
}
