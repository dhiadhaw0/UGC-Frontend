import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/brand_jobs_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Carte récapitulative d'une mission (titre, statut, conditions, description).
class JobSummaryCard extends StatelessWidget {
  const new({required this.job, super.key});

  final JobView job;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = job.status ?? JobStatus.unknownDefaultOpenApi;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    job.title ?? '',
                    style: context.text.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                StatusBadge(
                  label: jobStatusLabel(l10n, status),
                  tone: jobStatusTone(status),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final line in jobCardDetails(context, job))
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colors.surfaceContainer,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs + 2,
                      ),
                      child: Text(line, style: context.text.labelMedium),
                    ),
                  ),
              ],
            ),
            if (job.description != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(job.description!, style: context.text.bodyLarge),
            ],
          ],
        ),
      ),
    );
  }
}
