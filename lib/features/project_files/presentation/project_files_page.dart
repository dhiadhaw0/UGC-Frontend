import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/project_files/application/project_files_providers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Taille lisible d'un fichier (« 3,2 Mo »).
String formatFileSize(int bytes, String locale) {
  if (bytes < 1024) return '$bytes o';
  final kb = bytes / 1024;
  if (kb < 1024) return '${kb.toStringAsFixed(0)} Ko';
  final mb = kb / 1024;
  return '${mb.toStringAsFixed(1)} Mo';
}

IconData mediaIcon(MediaType? type) => switch (type) {
  MediaType.VIDEO => Icons.movie_outlined,
  MediaType.AUDIO => Icons.audiotrack_outlined,
  MediaType.IMAGE => Icons.image_outlined,
  _ => Icons.description_outlined,
};

/// Message de l'état d'analyse d'un fichier, ou `null` s'il est sain.
String? scanNotice(AppLocalizations l10n, FileScanStatus? status) =>
    switch (status) {
      FileScanStatus.PENDING => l10n.projectFileScanPending,
      FileScanStatus.INFECTED ||
      FileScanStatus.ERROR => l10n.projectFileScanRejected,
      _ => null,
    };

/// Saisie du nom et/ou de la note d'un dépôt. Rend `(nom, note)` ou `null`.
Future<({String name, String? note})?> showUploadDialog(
  BuildContext context, {
  required String suggestedName,
  required bool askName,
}) => showDialog<({String name, String? note})>(
  context: context,
  builder: (_) => _UploadDialog(suggestedName: suggestedName, askName: askName),
);

class _UploadDialog extends StatefulWidget {
  const new({required this.suggestedName, required this.askName});

  final String suggestedName;
  final bool askName;

  @override
  State<_UploadDialog> createState() => _UploadDialogState();
}

class _UploadDialogState extends State<_UploadDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.suggestedName);
  final _note = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final note = _note.text.trim();
    Navigator.of(context)
        .pop((name: _name.text.trim(), note: note.isEmpty ? null : note));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(
        widget.askName ? l10n.projectFileAdd : l10n.projectFileAddVersion,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.askName) ...[
                AppTextField(
                  label: l10n.projectFileNameField,
                  controller: _name,
                  autofocus: true,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 160),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              AppTextField(
                label: l10n.projectFileNoteField,
                controller: _note,
                maxLines: 2,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 500),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.commonAdd)),
      ],
    );
  }
}

/// Bandeau d'envoi : progression, échec, annulation.
class UploadStatusBanner extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(projectFilesActionsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FailureBanner(failure: state.failure),
        if (state.uploadError != null)
          FailureBannerMessage(
            message: uploadErrorMessage(l10n, state.uploadError!),
          ),
        if (state.isSubmitting && state.progress != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.projectFileUploading),
                LinearProgressIndicator(
                  value: state.progress,
                  semanticsLabel: l10n.projectFileUploading,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Fichiers partagés d'un projet.
class ProjectFilesPage extends ConsumerStatefulWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  ConsumerState<ProjectFilesPage> createState() => _ProjectFilesPageState();
}

class _ProjectFilesPageState extends ConsumerState<ProjectFilesPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(projectFilesActionsProvider.notifier).reset();
      }),
    );
  }

  Future<void> _add() async {
    final actions = ref.read(projectFilesActionsProvider.notifier);
    final source = await actions.pick();
    if (source == null || !mounted) return;
    final answer = await showUploadDialog(
      context,
      suggestedName: source.name,
      askName: true,
    );
    if (answer == null) return;
    await actions.uploadNew(
      widget.bookingId,
      source,
      name: answer.name,
      note: answer.note,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = projectFilesProvider(widget.bookingId);
    final busy = ref.watch(projectFilesActionsProvider).isSubmitting;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.projectFilesTitle)),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: UploadStatusBanner(),
          ),
          Expanded(
            child: AsyncValueView<List<ProjectFileView>>(
              value: ref.watch(provider),
              onRetry: () => ref.invalidate(provider),
              errorMessage: (e) => errorMessageOf(l10n, e),
              isEmpty: (files) => files.isEmpty,
              empty: EmptyView(
                message: l10n.projectFilesEmpty,
                icon: Icons.folder_open_outlined,
                actionLabel: l10n.projectFileAdd,
                onAction: busy ? null : () => unawaited(_add()),
              ),
              data: (files) => ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  for (final f in files)
                    _FileCard(bookingId: widget.bookingId, file: f),
                  const SizedBox(height: AppSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: AppButton(
                      label: l10n.projectFileAdd,
                      icon: Icons.upload_file_outlined,
                      variant: AppButtonVariant.text,
                      isLoading: busy,
                      onPressed: () => unawaited(_add()),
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

class _FileCard extends ConsumerWidget {
  const new({required this.bookingId, required this.file});

  final String bookingId;
  final ProjectFileView file;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final isBrand = ref.watch(currentRoleProvider) == AppRole.brand;
    final open = file.openCommentCount ?? 0;
    final notice = scanNotice(l10n, file.scanStatus);
    final id = file.id;
    return MarketCard(
      title: file.name ?? '',
      badge: open > 0
          ? StatusBadge(
              label: l10n.projectFileOpenComments(open),
              tone: StatusTone.attention,
            )
          : null,
      subtitle: notice,
      details: [
        [
          l10n.projectFileVersionLabel(file.currentVersion ?? 1),
          l10n.projectFileVersionsCount(file.versionCount ?? 1),
          formatFileSize(file.sizeBytes ?? 0, locale),
        ].join(' · '),
        if ((file.uploadedByName ?? '').isNotEmpty)
          l10n.projectFileUploadedBy(file.uploadedByName!),
      ],
      onTap: id == null
          ? null
          : () => unawaited(
              context.push(
                isBrand
                    ? AppRoutes.brandProjectFile(bookingId, id)
                    : AppRoutes.creatorProjectFile(bookingId, id),
              ),
            ),
    );
  }
}
