import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/design_system/components/media_widgets.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/delivery/domain/delivery_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un fichier d'une livraison. Le lien n'existe que si l'analyse est `CLEAN`
/// (le serveur ne renvoie `fileUrl` qu'à ce moment-là) : sinon, aucun lien.
class DeliveryFileTile extends StatelessWidget {
  const new({required this.file, super.key});

  final DeliveryFileView file;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final url = file.fileUrl;
    final scan = file.scanStatus ?? FileScanStatus.unknownDefaultOpenApi;
    final type = file.fileType ?? DeliverableType.unknownDefaultOpenApi;
    final media = file.mediaType ?? MediaType.unknownDefaultOpenApi;
    final typeLabel = deliverableTypeLabel(l10n, type);
    final ready = scan == FileScanStatus.CLEAN && url != null;

    final status = switch (scan) {
      FileScanStatus.CLEAN when url != null => null,
      FileScanStatus.INFECTED ||
      FileScanStatus.ERROR => l10n.deliveryFileBlocked,
      _ => l10n.deliveryFileScanning,
    };

    Future<void> open() async {
      if (url == null) return;
      if (media == MediaType.IMAGE || media == MediaType.VIDEO) {
        await showMediaViewer(context, url: url, type: media, title: typeLabel);
      } else {
        await launchUrl(Uri.parse(url));
      }
    }

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Row(
        children: [
          SizedBox.square(
            dimension: AppSpacing.xxl + AppSpacing.xl,
            child: ready
                ? MediaThumbnail(
                    url: url,
                    type: media,
                    semanticLabel: l10n.deliveryFileOpen(typeLabel),
                    onTap: () => unawaited(open()),
                  )
                : ColoredBox(
                    color: context.colors.surfaceContainerHighest,
                    child: Icon(
                      status == l10n.deliveryFileBlocked
                          ? Icons.block
                          : Icons.hourglass_top_outlined,
                    ),
                  ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(typeLabel, style: context.text.titleSmall),
                if (status != null)
                  Text(
                    status,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
