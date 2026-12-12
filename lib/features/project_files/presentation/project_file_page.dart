import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/media_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/timed_player.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/project_files/application/project_files_providers.dart';
import 'package:yougc/features/project_files/presentation/project_files_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un fichier de projet : versions, lecture (vidéo ou son annotables à la
/// seconde) et commentaires de la version choisie.
class ProjectFilePage extends ConsumerStatefulWidget {
  const new({required this.bookingId, required this.fileId, super.key});

  final String bookingId;
  final String fileId;

  @override
  ConsumerState<ProjectFilePage> createState() => _ProjectFilePageState();
}

class _ProjectFilePageState extends ConsumerState<ProjectFilePage> {
  final _handle = PlaybackHandle();
  final _pin = ValueNotifier<({int x, int y})?>(null);
  String? _versionId;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(projectFilesActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  void dispose() {
    _handle.dispose();
    _pin.dispose();
    super.dispose();
  }

  Future<void> _addVersion() async {
    final actions = ref.read(projectFilesActionsProvider.notifier);
    final source = await actions.pick();
    if (source == null || !mounted) return;
    final answer = await showUploadDialog(
      context,
      suggestedName: source.name,
      askName: false,
    );
    if (answer == null) return;
    final ok = await actions.uploadVersion(
      widget.bookingId,
      widget.fileId,
      source,
      note: answer.note,
    );
    if (ok && mounted) {
      _pin.value = null;
      setState(() => _versionId = null); // nouvelle version : la plus récente
    }
  }

  Future<void> _deleteVersion(ProjectFileVersionView version) async {
    final l10n = AppLocalizations.of(context);
    final id = version.id;
    if (id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: l10n.fileVersionDeleteTitle(version.versionNumber ?? 1),
      body: l10n.fileVersionDeleteBody,
      confirmLabel: l10n.commonDelete,
      destructive: true,
    );
    if (!ok) return;
    final done = await ref
        .read(projectFilesActionsProvider.notifier)
        .deleteVersion(widget.bookingId, widget.fileId, id);
    if (done && mounted) {
      _pin.value = null;
      setState(() => _versionId = null);
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showConfirmDialog(
      context,
      title: l10n.projectFileDeleteTitle,
      body: l10n.projectFileDeleteBody,
      confirmLabel: l10n.commonDelete,
      destructive: true,
    );
    if (!ok) return;
    final done = await ref
        .read(projectFilesActionsProvider.notifier)
        .delete(widget.bookingId, widget.fileId);
    if (!done || !mounted) return;
    // Ouvert par un lien de notification : rien à dépiler, on retourne à la liste.
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(
        ref.read(currentRoleProvider) == AppRole.brand
            ? AppRoutes.brandProjectFiles(widget.bookingId)
            : AppRoutes.creatorProjectFiles(widget.bookingId),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final key = (bookingId: widget.bookingId, fileId: widget.fileId);
    final provider = fileVersionsProvider(key);
    final file = ref
        .watch(projectFilesProvider(widget.bookingId))
        .value
        ?.where((f) => f.id == widget.fileId)
        .firstOrNull;
    final name = file?.name;
    final busy = ref.watch(projectFilesActionsProvider).isSubmitting;
    return Scaffold(
      appBar: AppBar(
        title: Text(name ?? l10n.projectFilesTitle),
        actions: [
          // Le serveur dit qui peut supprimer (la marque ou l'auteur).
          if (file?.canDelete ?? false)
            IconButton(
              tooltip: l10n.projectFileDelete,
              icon: const Icon(Icons.delete_outline),
              onPressed: busy ? null : () => unawaited(_delete()),
            ),
        ],
      ),
      body: AsyncValueView<List<ProjectFileVersionView>>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        errorMessage: (e) =>
            isNotFoundFailure(e) ? l10n.errorNotFound : errorMessageOf(l10n, e),
        isEmpty: (v) => v.isEmpty,
        empty: EmptyView(
          message: l10n.errorNotFound,
          icon: Icons.folder_off_outlined,
        ),
        data: (versions) {
          final selected = versions.firstWhere(
            (v) => v.id == _versionId,
            orElse: () => versions.first,
          );
          return ListView(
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
                      const UploadStatusBanner(),
                      _VersionChips(
                        versions: versions,
                        selectedId: selected.id,
                        onSelect: (id) {
                          _pin.value = null;
                          setState(() => _versionId = id);
                        },
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _VersionBody(
                        bookingId: widget.bookingId,
                        fileId: widget.fileId,
                        version: selected,
                        handle: _handle,
                        pin: _pin,
                      ),
                      Wrap(
                        spacing: AppSpacing.sm,
                        children: [
                          AppButton(
                            label: l10n.projectFileAddVersion,
                            icon: Icons.upload_file_outlined,
                            variant: AppButtonVariant.text,
                            isLoading: busy,
                            onPressed: () => unawaited(_addVersion()),
                          ),
                          if ((selected.canDelete ?? false) &&
                              versions.length > 1)
                            AppButton(
                              label: l10n.fileVersionDelete,
                              icon: Icons.delete_outline,
                              variant: AppButtonVariant.text,
                              onPressed: busy
                                  ? null
                                  : () => unawaited(_deleteVersion(selected)),
                            ),
                        ],
                      ),
                      MarketSectionTitle(l10n.fileCommentsTitle),
                      _Comments(
                        bookingId: widget.bookingId,
                        fileId: widget.fileId,
                        version: selected,
                        handle: _handle,
                        pin: _pin,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                    ],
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

class _VersionChips extends StatelessWidget {
  const new({
    required this.versions,
    required this.selectedId,
    required this.onSelect,
  });

  final List<ProjectFileVersionView> versions;
  final String? selectedId;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final v in versions)
          ChoiceChip(
            label: Text(l10n.projectFileVersionLabel(v.versionNumber ?? 1)),
            selected: v.id == selectedId,
            onSelected: v.id == null ? null : (_) => onSelect(v.id!),
          ),
      ],
    );
  }
}

class _VersionBody extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.fileId,
    required this.version,
    required this.handle,
    required this.pin,
  });

  final String bookingId;
  final String fileId;
  final ProjectFileVersionView version;
  final PlaybackHandle handle;
  final ValueNotifier<({int x, int y})?> pin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final url = version.downloadUrl;
    final media = version.mediaType ?? MediaType.unknownDefaultOpenApi;
    final notice = scanNotice(l10n, version.scanStatus);
    final author = version.uploadedByName ?? '';
    final created = version.createdAt;

    Widget content;
    if (url == null) {
      content = FailureBannerNotice(
        message: notice ?? l10n.projectFileScanPending,
      );
    } else if (media == MediaType.VIDEO || media == MediaType.AUDIO) {
      content = ref.watch(timedPlayerBuilderProvider)(
        context,
        url: url,
        handle: handle,
        audioOnly: media == MediaType.AUDIO,
      );
    } else {
      final open = Align(
        alignment: AlignmentDirectional.centerStart,
        child: AppButton(
          label: l10n.projectFileOpenExternal,
          icon: Icons.open_in_new,
          variant: AppButtonVariant.secondary,
          onPressed: () => unawaited(
            media == MediaType.IMAGE
                ? showMediaViewer(context, url: url, type: media)
                : launchUrl(
                    Uri.parse(url),
                    mode: LaunchMode.externalApplication,
                  ),
          ),
        ),
      );
      content = media == MediaType.IMAGE && version.id != null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _PinnableImage(
                  url: url,
                  pin: pin,
                  comments:
                      ref
                          .watch(
                            fileCommentsProvider((
                              bookingId: bookingId,
                              fileId: fileId,
                              versionId: version.id!,
                            )),
                          )
                          .value ??
                      const [],
                ),
                const SizedBox(height: AppSpacing.sm),
                open,
              ],
            )
          : open;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        content,
        const SizedBox(height: AppSpacing.sm),
        Text(
          [
            if (author.isNotEmpty) l10n.projectFileUploadedBy(author),
            formatFileSize(version.sizeBytes ?? 0, locale),
            if (created != null) shortDate(context, created.toLocal()),
          ].join(' · '),
          style: context.text.bodySmall,
        ),
        if ((version.note ?? '').isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(version.note!),
        ],
      ],
    );
  }
}

/// Image sur laquelle on touche pour placer un repère (coordonnées 0–1000 de
/// l'image, indépendantes de l'écran et du sens de lecture). Les repères des
/// commentaires existants y sont dessinés.
class _PinnableImage extends ConsumerWidget {
  const new({required this.url, required this.pin, required this.comments});

  final String url;
  final ValueNotifier<({int x, int y})?> pin;
  final List<FileCommentView> comments;

  static Alignment _at(int x, int y) => Alignment(x / 500 - 1, y / 500 - 1);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final size = ref.watch(imageSizeProvider(url)).value;
    final ratio = size == null || size.height == 0
        ? 4 / 3
        : size.width / size.height;
    final image = ref.watch(networkImageBuilderProvider);
    final marks = [
      for (final c in comments)
        if (c.pinX != null && c.pinY != null && !(c.resolved ?? false))
          (c.pinX!, c.pinY!),
    ];
    return Semantics(
      label: l10n.fileCommentPinHint,
      image: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadii.md),
        child: AspectRatio(
          aspectRatio: ratio,
          child: LayoutBuilder(
            builder: (context, box) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (d) {
                if (box.maxWidth <= 0 || box.maxHeight <= 0) return;
                pin.value = (
                  x: (d.localPosition.dx / box.maxWidth * 1000).round().clamp(
                    0,
                    1000,
                  ),
                  y: (d.localPosition.dy / box.maxHeight * 1000).round().clamp(
                    0,
                    1000,
                  ),
                );
              },
              child: Stack(
                fit: StackFit.expand,
                children: [
                  image(context, url, fit: BoxFit.fill),
                  for (final (x, y) in marks)
                    Align(
                      alignment: _at(x, y),
                      child: Icon(
                        Icons.location_on,
                        color: context.colors.primary,
                      ),
                    ),
                  ValueListenableBuilder<({int x, int y})?>(
                    valueListenable: pin,
                    builder: (context, p, _) => p == null
                        ? const SizedBox.shrink()
                        : Align(
                            alignment: _at(p.x, p.y),
                            child: Icon(
                              Icons.location_on,
                              color: context.colors.error,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Message d'état d'un fichier indisponible (analyse en cours ou refusée).
class FailureBannerNotice extends StatelessWidget {
  const new({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.colors.secondaryContainer,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Text(message),
    ),
  );
}

class _Comments extends ConsumerStatefulWidget {
  const new({
    required this.bookingId,
    required this.fileId,
    required this.version,
    required this.handle,
    required this.pin,
  });

  final String bookingId;
  final String fileId;
  final ProjectFileVersionView version;
  final PlaybackHandle handle;
  final ValueNotifier<({int x, int y})?> pin;

  @override
  ConsumerState<_Comments> createState() => _CommentsState();
}

class _CommentsState extends ConsumerState<_Comments> {
  final _text = TextEditingController();
  final _page = TextEditingController();
  bool _attachTime = false;

  @override
  void dispose() {
    _text.dispose();
    _page.dispose();
    super.dispose();
  }

  bool get _timed {
    final media = widget.version.mediaType;
    return media == MediaType.VIDEO || media == MediaType.AUDIO;
  }

  bool get _isPdf => widget.version.mimeType == 'application/pdf';

  bool get _pinnable =>
      widget.version.mediaType == MediaType.IMAGE &&
      widget.version.downloadUrl != null;

  Future<void> _send() async {
    final message = _text.text.trim();
    final versionId = widget.version.id;
    if (message.isEmpty || versionId == null) return;
    final pin = _pinnable ? widget.pin.value : null;
    final ok = await ref
        .read(projectFilesActionsProvider.notifier)
        .comment(
          widget.bookingId,
          widget.fileId,
          versionId,
          message,
          timecodeMs: _timed && _attachTime
              ? widget.handle.position.value.inMilliseconds
              : null,
          pageNumber: _isPdf ? int.tryParse(_page.text.trim()) : null,
          pinX: pin?.x,
          pinY: pin?.y,
        );
    if (ok && mounted) {
      _text.clear();
      _page.clear();
      widget.pin.value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final versionId = widget.version.id ?? '';
    final provider = fileCommentsProvider((
      bookingId: widget.bookingId,
      fileId: widget.fileId,
      versionId: versionId,
    ));
    final busy = ref.watch(projectFilesActionsProvider).isSubmitting;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InlineAsyncView<List<FileCommentView>>(
          value: ref.watch(provider),
          onRetry: () => ref.invalidate(provider),
          errorMessage: (e) => errorMessageOf(l10n, e),
          isEmpty: (list) => list.isEmpty,
          emptyMessage: l10n.fileCommentsEmpty,
          data: (list) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final c in list)
                _CommentTile(
                  bookingId: widget.bookingId,
                  fileId: widget.fileId,
                  versionId: versionId,
                  comment: c,
                  handle: widget.handle,
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppTextField(
          label: l10n.fileCommentLabel,
          controller: _text,
          maxLines: 3,
          maxLength: 1000,
        ),
        if (_isPdf)
          AppTextField(
            label: l10n.fileCommentPageField,
            controller: _page,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 5,
          ),
        if (_pinnable)
          ValueListenableBuilder<({int x, int y})?>(
            valueListenable: widget.pin,
            builder: (context, p, _) => Row(
              children: [
                Expanded(
                  child: Text(
                    p == null
                        ? l10n.fileCommentPinHint
                        : l10n.fileCommentPinPlaced,
                    style: context.text.bodySmall,
                  ),
                ),
                if (p != null)
                  AppButton(
                    label: l10n.fileCommentPinClear,
                    icon: Icons.close,
                    variant: AppButtonVariant.text,
                    onPressed: () => widget.pin.value = null,
                  ),
              ],
            ),
          ),
        if (_timed)
          ValueListenableBuilder<Duration>(
            valueListenable: widget.handle.position,
            builder: (context, position, _) => CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _attachTime,
              title: Text(
                l10n.fileCommentAtTime(formatTimecode(position.inMilliseconds)),
              ),
              onChanged: (v) => setState(() => _attachTime = v ?? false),
            ),
          ),
        AppButton(
          label: l10n.fileCommentSend,
          icon: Icons.send_outlined,
          isLoading: busy,
          onPressed: () => unawaited(_send()),
        ),
      ],
    );
  }
}

class _CommentTile extends ConsumerWidget {
  const new({
    required this.bookingId,
    required this.fileId,
    required this.versionId,
    required this.comment,
    required this.handle,
  });

  final String bookingId;
  final String fileId;
  final String versionId;
  final FileCommentView comment;
  final PlaybackHandle handle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final actions = ref.read(projectFilesActionsProvider.notifier);
    final id = comment.id;
    final resolved = comment.resolved ?? false;
    final ms = comment.timecodeMs;
    final page = comment.pageNumber;
    final hasPin = comment.pinX != null && comment.pinY != null;
    final created = comment.createdAt;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (ms != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: AppSpacing.sm,
                    ),
                    child: ActionChip(
                      avatar: const Icon(Icons.schedule),
                      label: Text(formatTimecode(ms)),
                      tooltip: l10n.fileCommentJump(formatTimecode(ms)),
                      onPressed: () =>
                          handle.seekTo(Duration(milliseconds: ms)),
                    ),
                  ),
                if (page != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: AppSpacing.sm,
                    ),
                    child: Chip(
                      avatar: const Icon(Icons.description_outlined),
                      label: Text(l10n.fileCommentPageChip(page)),
                    ),
                  ),
                if (hasPin)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: AppSpacing.sm,
                    ),
                    child: Chip(
                      avatar: const Icon(Icons.location_on_outlined),
                      label: Text(l10n.fileCommentPinChip),
                    ),
                  ),
                Expanded(
                  child: Text(
                    comment.authorName ?? '',
                    style: context.text.titleSmall,
                  ),
                ),
                if (resolved) Text(l10n.fileCommentResolved),
              ],
            ),
            if (created != null)
              Text(
                shortDate(context, created.toLocal()),
                style: context.text.bodySmall,
              ),
            const SizedBox(height: AppSpacing.xs),
            Text(comment.message ?? ''),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                AppButton(
                  label: resolved
                      ? l10n.fileCommentReopen
                      : l10n.fileCommentResolve,
                  icon: resolved ? Icons.undo : Icons.check_circle_outline,
                  variant: AppButtonVariant.text,
                  onPressed: id == null
                      ? null
                      : () => unawaited(
                          actions.setResolved(
                            bookingId,
                            fileId,
                            versionId,
                            id,
                            resolved: !resolved,
                          ),
                        ),
                ),
                if (comment.canDelete ?? false)
                  AppButton(
                    label: l10n.fileCommentDelete,
                    icon: Icons.delete_outline,
                    variant: AppButtonVariant.text,
                    onPressed: id == null
                        ? null
                        : () => unawaited(
                            actions.deleteComment(
                              bookingId,
                              fileId,
                              versionId,
                              id,
                            ),
                          ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
