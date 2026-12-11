import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/storage/file_pick_service.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/media_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/profile/application/portfolio_controller.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Portfolio du créateur : ajout par envoi direct au stockage (progression,
/// annulation, reprise), aperçu et suppression.
class PortfolioPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(ownCreatorProfileProvider);
    final uploads = ref.watch(portfolioControllerProvider);

    Future<void> pick() async {
      final sources = await ref
          .read(filePickServiceProvider)
          .pickImagesAndVideos();
      ref.read(portfolioControllerProvider.notifier).add(sources);
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.portfolioTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(pick()),
        icon: const Icon(Icons.add_photo_alternate_outlined),
        label: Text(l10n.portfolioAdd),
      ),
      body: AsyncValueView<CreatorView>(
        value: profile,
        onRetry: () => ref.invalidate(ownCreatorProfileProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (creator) {
          final items = creator.portfolio ?? const <PortfolioItemView>[];
          return _PortfolioBody(items: items, uploads: uploads, onPick: pick);
        },
      ),
    );
  }
}

class _PortfolioBody extends ConsumerWidget {
  const new({required this.items, required this.uploads, required this.onPick});

  final List<PortfolioItemView> items;
  final List<PortfolioUpload> uploads;
  final Future<void> Function() onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    if (items.isEmpty && uploads.isEmpty) {
      return EmptyView(
        title: l10n.portfolioEmpty,
        message: l10n.portfolioEmptyHint,
        icon: Icons.photo_library_outlined,
        actionLabel: l10n.portfolioAdd,
        onAction: () => unawaited(onPick()),
      );
    }

    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= AppBreakpoints.desktop
        ? 5
        : width >= AppBreakpoints.tablet
        ? 4
        : 2;

    return CustomScrollView(
      slivers: [
        if (uploads.isNotEmpty)
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              0,
            ),
            sliver: SliverList.separated(
              itemCount: uploads.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, i) => _UploadTile(upload: uploads[i]),
            ),
          ),
        SliverPadding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          sliver: SliverToBoxAdapter(
            child: Text(
              l10n.portfolioCount(items.length),
              style: context.text.titleSmall,
            ),
          ),
        ),
        SliverPadding(
          // Place pour le bouton flottant.
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xxl * 3,
          ),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
            ),
            itemCount: items.length,
            itemBuilder: (context, i) => _PortfolioTile(item: items[i]),
          ),
        ),
      ],
    );
  }
}

class _UploadTile extends ConsumerWidget {
  const new({required this.upload});

  final PortfolioUpload upload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(portfolioControllerProvider.notifier);
    final failed = upload.status == PortfolioUploadStatus.failed;
    final percent = (upload.progress * 100).round();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.portfolioUploadingName(upload.source.name),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (failed)
                  IconButton(
                    tooltip: l10n.portfolioRetryUpload,
                    icon: const Icon(Icons.refresh),
                    onPressed: () => controller.retry(upload.id),
                  ),
                IconButton(
                  tooltip: failed
                      ? l10n.portfolioDismiss
                      : l10n.portfolioCancelUpload,
                  icon: const Icon(Icons.close),
                  onPressed: () => controller.cancel(upload.id),
                ),
              ],
            ),
            if (failed)
              Semantics(
                liveRegion: true,
                child: Text(
                  uploadErrorMessage(l10n, upload.error ?? upload),
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.error,
                  ),
                ),
              )
            else if (upload.status == PortfolioUploadStatus.queued)
              Text(l10n.portfolioQueued)
            else
              Semantics(
                label:
                    '${l10n.portfolioUploadingName(upload.source.name)} $percent %',
                child: Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(value: upload.progress),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Text('$percent %'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PortfolioTile extends ConsumerWidget {
  const new({required this.item});

  final PortfolioItemView item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final id = item.id;
    final url = item.mediaUrl;
    final title = (item.title == null || item.title!.isEmpty)
        ? l10n.portfolioUntitled
        : item.title!;
    final deleting =
        id != null && ref.watch(deletePortfolioItemProvider).contains(id);

    Future<void> confirmDelete() async {
      final ok = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.portfolioDeleteTitle),
          content: Text(l10n.portfolioDeleteBody),
          actions: [
            AppButton(
              label: l10n.commonCancel,
              variant: AppButtonVariant.text,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            AppButton(
              label: l10n.commonDelete,
              variant: AppButtonVariant.destructive,
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        ),
      );
      if (ok != true || id == null || !context.mounted) return;
      try {
        await ref.read(deletePortfolioItemProvider.notifier).delete(id);
      } on ApiFailure catch (failure) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failureMessage(l10n, failure))));
      }
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        if (url != null)
          MediaThumbnail(
            url: url,
            type: item.mediaType ?? MediaType.unknownDefaultOpenApi,
            semanticLabel: title,
            onTap: () => unawaited(
              showMediaViewer(
                context,
                url: url,
                type: item.mediaType ?? MediaType.unknownDefaultOpenApi,
                title: title,
              ),
            ),
          ),
        PositionedDirectional(
          top: AppSpacing.xs,
          end: AppSpacing.xs,
          child: deleting
              ? const SizedBox(
                  width: AppSpacing.minTapTarget,
                  height: AppSpacing.minTapTarget,
                  child: Center(child: CircularProgressIndicator()),
                )
              : IconButton.filledTonal(
                  tooltip: l10n.portfolioDeleteItem(title),
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => unawaited(confirmDelete()),
                ),
        ),
      ],
    );
  }
}
