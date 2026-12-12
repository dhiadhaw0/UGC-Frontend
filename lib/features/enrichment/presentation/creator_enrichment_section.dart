import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/enrichment/application/enrichment_providers.dart';
import 'package:yougc/features/enrichment/domain/enrichment_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Ce qui fait la confiance d'un créateur sur son profil public : badges,
/// chiffres de fiabilité (calculés par le serveur), compétences, langues,
/// secteurs, vidéo, certifications et études de cas.
class CreatorEnrichmentSection extends ConsumerWidget {
  const new({required this.creatorId, super.key});

  final String creatorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = creatorEnrichmentProvider(creatorId);
    return InlineAsyncView<CreatorEnrichmentView>(
      value: ref.watch(provider),
      onRetry: () => ref.invalidate(provider),
      errorMessage: (e) => errorMessageOf(l10n, e),
      data: (view) => _Body(view: view),
    );
  }
}

class _Body extends StatelessWidget {
  const new({required this.view});

  final CreatorEnrichmentView view;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final badges = [
      for (final b in view.badges ?? const <CreatorBadge>[])
        if (badgeLabel(l10n, b) != null) b,
    ];
    final skills = view.skills ?? const <String>[];
    final languages = view.languages ?? const <String>[];
    final sectors = [
      for (final s in view.sectors ?? const <Sector>[])
        if (s != Sector.unknownDefaultOpenApi) s,
    ];
    final certifications = view.certifications ?? const <CertificationView>[];
    final cases = view.caseStudies ?? const <CaseStudyView>[];
    final video = view.introVideoUrl;
    final turnaround = view.turnaroundDays;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (badges.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [for (final b in badges) _BadgeChip(badge: b)],
          ),
        ],
        if (view.stats != null) _Reliability(stats: view.stats!),
        if (turnaround != null) ...[
          const SizedBox(height: AppSpacing.md),
          Text(l10n.enrichTurnaround(turnaround)),
        ],
        if (skills.isNotEmpty)
          _ChipSection(title: l10n.enrichSkills, labels: skills),
        if (languages.isNotEmpty)
          _ChipSection(
            title: l10n.enrichLanguages,
            labels: [for (final c in languages) spokenLanguageLabel(l10n, c)],
          ),
        if (sectors.isNotEmpty)
          _ChipSection(
            title: l10n.enrichSectors,
            labels: [for (final s in sectors) sectorLabel(l10n, s)],
          ),
        if (video != null && _isWebUrl(video)) ...[
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: l10n.enrichIntroVideo,
              icon: Icons.play_circle_outline,
              variant: AppButtonVariant.text,
              onPressed: () => unawaited(_open(video)),
            ),
          ),
        ],
        if (certifications.isNotEmpty) ...[
          MarketSectionTitle(l10n.enrichCertifications),
          for (final c in certifications) _CertificationTile(item: c),
        ],
        if (cases.isNotEmpty) ...[
          MarketSectionTitle(l10n.enrichCaseStudies),
          for (final c in cases) CaseStudyCard(item: c),
        ],
      ],
    );
  }
}

bool _isWebUrl(String url) =>
    url.startsWith('https://') || url.startsWith('http://');

Future<void> _open(String url) =>
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

class _BadgeChip extends StatelessWidget {
  const new({required this.badge});

  final CreatorBadge badge;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = badgeLabel(l10n, badge) ?? '';
    return Tooltip(
      message: badgeHint(l10n, badge) ?? '',
      child: Chip(
        avatar: Icon(
          badge == CreatorBadge.VERIFIED
              ? Icons.verified_outlined
              : Icons.workspace_premium_outlined,
          color: context.semantic.accent,
        ),
        label: Text(label),
      ),
    );
  }
}

class _Reliability extends StatelessWidget {
  const new({required this.stats});

  final CreatorStatsView stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final success = stats.successPercent;
    final hours = stats.avgResponseHours;
    final completed = stats.completedBookings ?? 0;
    final lines = [
      if (success != null) l10n.enrichSuccessRate(success),
      if (hours != null) l10n.enrichResponseTime(hours),
      if (completed > 0) l10n.enrichCompleted(completed),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MarketSectionTitle(l10n.enrichReliability),
        if (lines.isEmpty)
          Text(l10n.enrichReliabilityNone)
        else
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Text(line),
            ),
      ],
    );
  }
}

class _ChipSection extends StatelessWidget {
  const new({required this.title, required this.labels});

  final String title;
  final List<String> labels;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      MarketSectionTitle(title),
      Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [for (final l in labels) Chip(label: Text(l))],
      ),
    ],
  );
}

class _CertificationTile extends StatelessWidget {
  const new({required this.item});

  final CertificationView item;

  @override
  Widget build(BuildContext context) {
    final detail = [
      if (item.issuer != null && item.issuer!.isNotEmpty) item.issuer!,
      if (item.year != null) '${item.year}',
    ].join(' · ');
    final url = item.credentialUrl;
    final link = url != null && _isWebUrl(url) ? url : null;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.workspace_premium_outlined),
      title: Text(item.name ?? ''),
      subtitle: detail.isEmpty ? null : Text(detail),
      trailing: link == null
          ? null
          : IconButton(
              icon: const Icon(Icons.open_in_new),
              tooltip: AppLocalizations.of(context).enrichCaseLink,
              onPressed: () => unawaited(_open(link)),
            ),
    );
  }
}

/// Une étude de cas : contexte, démarche, résultat.
class CaseStudyCard extends StatelessWidget {
  const new({required this.item, this.actions, super.key});

  final CaseStudyView item;

  /// Boutons d'action (modifier / retirer) sur l'écran d'édition.
  final Widget? actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final client = item.clientName;
    final link = item.linkUrl;
    Widget block(String heading, String? body) => body == null || body.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(heading, style: context.text.labelLarge),
                Text(body),
              ],
            ),
          );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.title ?? '', style: context.text.titleSmall),
            if (client != null && client.isNotEmpty)
              Text(
                l10n.enrichClient(client),
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            block(l10n.enrichChallenge, item.challenge),
            block(l10n.enrichSolution, item.solution),
            block(l10n.enrichResult, item.result),
            if (link != null && _isWebUrl(link))
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppButton(
                  label: l10n.enrichCaseLink,
                  icon: Icons.open_in_new,
                  variant: AppButtonVariant.text,
                  onPressed: () => unawaited(_open(link)),
                ),
              ),
            ?actions,
          ],
        ),
      ),
    );
  }
}
