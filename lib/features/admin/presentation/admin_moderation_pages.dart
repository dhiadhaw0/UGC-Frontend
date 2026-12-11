import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/features/admin/presentation/admin_dialogs.dart';
import 'package:yougc/features/admin/presentation/admin_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Signalements de messages et d'éléments de portfolio : rejeter, ou retirer
/// le contenu (motif obligatoire).
class AdminReportsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminReportsPage> createState() => _AdminReportsPageState();
}

class _AdminReportsPageState extends ConsumerState<AdminReportsPage> {
  ReportStatus? _status = ReportStatus.OPEN;

  Future<void> _dismiss(AdminReportView r) async {
    final id = r.id;
    if (id == null) return;
    final l10n = AppLocalizations.of(context);
    final note = await showReasonDialog(
      context,
      title: l10n.adminReportDismissTitle,
      label: l10n.adminReportNote,
      confirmLabel: l10n.adminReportDismiss,
    );
    if (note == null) return;
    await ref
        .read(adminActionsProvider.notifier)
        .resolveReport(
          id,
          action: ModerationAction.DISMISS,
          note: note.isEmpty ? null : note,
        );
  }

  Future<void> _remove(AdminReportView r) async {
    final id = r.id;
    if (id == null) return;
    final l10n = AppLocalizations.of(context);
    final note = await showReasonDialog(
      context,
      title: l10n.adminReportRemoveTitle,
      label: l10n.adminReportNote,
      confirmLabel: l10n.adminReportRemove,
      requiredMessage: l10n.adminReportNoteRequired,
      destructive: true,
    );
    if (note == null) return;
    await ref
        .read(adminActionsProvider.notifier)
        .resolveReport(id, action: ModerationAction.REMOVE_CONTENT, note: note);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(adminReportsProvider(_status));
    final action = ref.watch(adminActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminReportsTitle)),
      body: Column(
        children: [
          AdminFilterChips<ReportStatus?>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              (null, l10n.adminFilterAll),
              for (final s in const [
                ReportStatus.OPEN,
                ReportStatus.ACTIONED,
                ReportStatus.DISMISSED,
              ])
                (s, reportStatusLabel(l10n, s)),
            ],
          ),
          if (action.failure != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: FailureBanner(failure: action.failure),
            ),
          Expanded(
            child: AdminPagedList<AdminReportView>(
              value: list,
              onRetry: () => ref.invalidate(adminReportsProvider(_status)),
              onLoadMore: () => unawaited(
                ref.read(adminReportsProvider(_status).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminReportsEmpty,
              emptyIcon: Icons.flag_outlined,
              itemBuilder: (context, r) {
                final status = r.status ?? ReportStatus.unknownDefaultOpenApi;
                final busy = action.isSubmitting;
                final preview = (r.contentPreview ?? '').trim();
                final details = (r.details ?? '').trim();
                final note = (r.resolutionNote ?? '').trim();
                return AdminCard(
                  title: reportTargetLabel(
                    l10n,
                    r.targetType ?? ReportTargetType.unknownDefaultOpenApi,
                  ),
                  subtitle: reportReasonLabel(
                    l10n,
                    r.reason ?? ReportReason.unknownDefaultOpenApi,
                  ),
                  badge: StatusBadge(
                    label: reportStatusLabel(l10n, status),
                    tone: reportStatusTone(status),
                  ),
                  details: [
                    if (preview.isNotEmpty) preview,
                    if (details.isNotEmpty) details,
                    if (note.isNotEmpty) l10n.adminReportNoteLine(note),
                  ],
                  actions: [
                    if (status == ReportStatus.OPEN) ...[
                      AppButton(
                        label: l10n.adminReportDismiss,
                        variant: AppButtonVariant.secondary,
                        onPressed: busy ? null : () => unawaited(_dismiss(r)),
                      ),
                      AppButton(
                        label: l10n.adminReportRemove,
                        variant: AppButtonVariant.destructive,
                        onPressed: busy ? null : () => unawaited(_remove(r)),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Fichiers et résultat de l'analyse antivirus ; relance d'une analyse en
/// erreur.
class AdminFilesPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminFilesPage> createState() => _AdminFilesPageState();
}

class _AdminFilesPageState extends ConsumerState<AdminFilesPage> {
  FileScanStatus? _status = FileScanStatus.ERROR;

  String _size(AppLocalizations l10n, int bytes) {
    final format = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toString(),
      decimalDigits: 1,
    );
    const mega = 1024 * 1024;
    return bytes >= mega
        ? l10n.adminFileSizeMb(format.format(bytes / mega))
        : l10n.adminFileSizeKb(format.format(bytes / 1024));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(adminFilesProvider(_status));
    final action = ref.watch(adminActionsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminFilesTitle)),
      body: Column(
        children: [
          AdminFilterChips<FileScanStatus?>(
            selected: _status,
            onSelected: (s) => setState(() => _status = s),
            options: [
              (null, l10n.adminFilterAll),
              for (final s in const [
                FileScanStatus.PENDING,
                FileScanStatus.CLEAN,
                FileScanStatus.INFECTED,
                FileScanStatus.ERROR,
              ])
                (s, fileScanLabel(l10n, s)),
            ],
          ),
          if (action.failure != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: FailureBanner(failure: action.failure),
            ),
          Expanded(
            child: AdminPagedList<FileView>(
              value: list,
              onRetry: () => ref.invalidate(adminFilesProvider(_status)),
              onLoadMore: () => unawaited(
                ref.read(adminFilesProvider(_status).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminFilesEmpty,
              emptyIcon: Icons.insert_drive_file_outlined,
              itemBuilder: (context, f) {
                final scan =
                    f.scanStatus ?? FileScanStatus.unknownDefaultOpenApi;
                return AdminCard(
                  title: f.mimeType ?? shortId(f.id),
                  subtitle: [
                    filePurposeLabel(
                      l10n,
                      f.purpose ?? FilePurpose.unknownDefaultOpenApi,
                    ),
                    if (f.sizeBytes != null) _size(l10n, f.sizeBytes!),
                  ].join(' · '),
                  badge: StatusBadge(
                    label: fileScanLabel(l10n, scan),
                    tone: fileScanTone(scan),
                  ),
                  details: [
                    if ((f.scanAttempts ?? 0) > 0)
                      l10n.adminFileAttempts(f.scanAttempts!),
                    if (f.createdAt != null)
                      shortDate(context, f.createdAt!.toLocal()),
                  ],
                  actions: [
                    if (scan == FileScanStatus.ERROR && f.id != null)
                      AppButton(
                        label: l10n.adminFileRescan,
                        icon: Icons.refresh,
                        variant: AppButtonVariant.secondary,
                        onPressed: action.isSubmitting
                            ? null
                            : () => unawaited(
                                ref
                                    .read(adminActionsProvider.notifier)
                                    .rescanFile(f.id!),
                              ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Journal d'audit (append-only, lecture seule), filtrable par entité.
class AdminAuditPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminAuditPage> createState() => _AdminAuditPageState();
}

class _AdminAuditPageState extends ConsumerState<AdminAuditPage> {
  final TextEditingController _type = TextEditingController();
  final TextEditingController _id = TextEditingController();
  AuditFilter _filter = (entityType: null, entityId: null);

  @override
  void dispose() {
    _type.dispose();
    _id.dispose();
    super.dispose();
  }

  String? _clean(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  void _apply() => setState(
    () => _filter = (entityType: _clean(_type), entityId: _clean(_id)),
  );

  void _clear() {
    _type.clear();
    _id.clear();
    _apply();
  }

  static String _pretty(Map<String, Object>? data) =>
      const JsonEncoder.withIndent('  ').convert(data);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(adminAuditProvider(_filter));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminAuditTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: AppBreakpoints.tileWidth,
                  child: AppTextField(
                    label: l10n.adminAuditEntityType,
                    controller: _type,
                    onSubmitted: (_) => _apply(),
                  ),
                ),
                SizedBox(
                  width: AppBreakpoints.contentMax / 2,
                  child: AppTextField(
                    label: l10n.adminAuditEntityId,
                    controller: _id,
                    onSubmitted: (_) => _apply(),
                  ),
                ),
                AppButton(label: l10n.adminAuditFilter, onPressed: _apply),
                AppButton(
                  label: l10n.adminAuditClear,
                  variant: AppButtonVariant.text,
                  onPressed: _clear,
                ),
              ],
            ),
          ),
          Expanded(
            child: AdminPagedList<AuditLogView>(
              value: list,
              onRetry: () => ref.invalidate(adminAuditProvider(_filter)),
              onLoadMore: () => unawaited(
                ref.read(adminAuditProvider(_filter).notifier).fetchMore(),
              ),
              emptyMessage: l10n.adminAuditEmpty,
              emptyIcon: Icons.history,
              itemBuilder: (context, e) => Card(
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                child: ExpansionTile(
                  title: Text(e.action ?? ''),
                  subtitle: Text(
                    [
                      if (e.entityType != null) e.entityType!,
                      if (e.entityId != null) shortId(e.entityId),
                      if (e.createdAt != null)
                        shortDate(context, e.createdAt!.toLocal()),
                    ].join(' · '),
                  ),
                  childrenPadding: const EdgeInsets.all(AppSpacing.lg),
                  expandedCrossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (e.actorId != null)
                      Text(l10n.adminAuditActor(shortId(e.actorId))),
                    if (e.before != null) ...[
                      Text(
                        l10n.adminAuditBefore,
                        style: context.text.labelLarge,
                      ),
                      SelectableText(_pretty(e.before)),
                    ],
                    if (e.after != null) ...[
                      Text(
                        l10n.adminAuditAfter,
                        style: context.text.labelLarge,
                      ),
                      SelectableText(_pretty(e.after)),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
