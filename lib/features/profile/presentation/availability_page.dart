import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/profile/application/profile_actions.dart';
import 'package:yougc/features/profile/application/profile_providers.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Nombre maximal de périodes acceptées par le backend.
const int maxAvailabilityEntries = 100;

/// Calendrier de disponibilités : périodes libres ou indisponibles.
///
/// Le backend **remplace** tout le calendrier à chaque enregistrement : la
/// liste affichée est donc éditée localement, puis envoyée en bloc.
class AvailabilityPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(ownCreatorProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.availabilityTitle)),
      body: AsyncValueView<CreatorView>(
        value: profile,
        onRetry: () => ref.invalidate(ownCreatorProfileProvider),
        errorMessage: (e) =>
            e is ApiFailure ? failureMessage(l10n, e) : l10n.errorUnexpected,
        data: (creator) =>
            _AvailabilityEditor(initial: creator.availability ?? const []),
      ),
    );
  }
}

DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

class _AvailabilityEditor extends ConsumerStatefulWidget {
  const new({required this.initial});

  final List<AvailabilityView> initial;

  @override
  ConsumerState<_AvailabilityEditor> createState() =>
      _AvailabilityEditorState();
}

class _AvailabilityEditorState extends ConsumerState<_AvailabilityEditor> {
  late List<AvailabilityEntry> _entries = [
    for (final a in widget.initial)
      if (a.startDate != null && a.endDate != null && a.kind != null)
        AvailabilityEntry(
          startDate: _dayOnly(a.startDate!),
          endDate: _dayOnly(a.endDate!),
          kind: a.kind!,
        ),
  ];
  bool _dirty = false;

  Future<void> _add() async {
    final l10n = AppLocalizations.of(context);
    final today = _dayOnly(DateTime.now());
    final range = await showDateRangePicker(
      context: context,
      firstDate: today.subtract(const Duration(days: 1)),
      lastDate: today.add(const Duration(days: 365 * 3)),
      helpText: l10n.availabilityAddPeriod,
    );
    if (range == null || !mounted) return;

    final kind = await showDialog<AvailabilityKind>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l10n.availabilityPickKind),
        children: [
          for (final k in [
            AvailabilityKind.AVAILABLE,
            AvailabilityKind.BLOCKED,
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.of(context).pop(k),
              child: Text(availabilityKindLabel(l10n, k)),
            ),
        ],
      ),
    );
    if (kind == null || !mounted) return;

    setState(() {
      _entries = [
        ..._entries,
        AvailabilityEntry(
          startDate: _dayOnly(range.start),
          endDate: _dayOnly(range.end),
          kind: kind,
        ),
      ]..sort((a, b) => a.startDate.compareTo(b.startDate));
      _dirty = true;
    });
  }

  void _remove(int index) {
    setState(() {
      _entries = [..._entries]..removeAt(index);
      _dirty = true;
    });
  }

  Future<void> _save() async {
    final ok = await ref
        .read(availabilityControllerProvider.notifier)
        .save(_entries);
    if (ok && mounted) {
      setState(() => _dirty = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).commonSaved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final fmt = DateFormat.yMMMd(locale);
    final state = ref.watch(availabilityControllerProvider);
    final full = _entries.length >= maxAvailabilityEntries;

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
                Text(
                  l10n.availabilityHelp,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                if (_entries.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.xl,
                    ),
                    child: Text(
                      l10n.availabilityEmpty,
                      textAlign: TextAlign.center,
                    ),
                  ),
                for (var i = 0; i < _entries.length; i++)
                  Card(
                    margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: ListTile(
                      leading: Icon(
                        _entries[i].kind == AvailabilityKind.AVAILABLE
                            ? Icons.event_available_outlined
                            : Icons.event_busy_outlined,
                        color: _entries[i].kind == AvailabilityKind.AVAILABLE
                            ? context.semantic.success
                            : context.colors.onSurfaceVariant,
                      ),
                      title: Text(
                        l10n.availabilityRange(
                          fmt.format(_entries[i].startDate),
                          fmt.format(_entries[i].endDate),
                        ),
                      ),
                      subtitle: Text(
                        availabilityKindLabel(l10n, _entries[i].kind),
                      ),
                      trailing: IconButton(
                        tooltip: l10n.availabilityRemove(
                          '${fmt.format(_entries[i].startDate)} → ${fmt.format(_entries[i].endDate)}',
                        ),
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _remove(i),
                      ),
                    ),
                  ),
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: l10n.availabilityAddPeriod,
                  icon: Icons.add,
                  variant: AppButtonVariant.secondary,
                  expand: true,
                  onPressed: full ? null : () => unawaited(_add()),
                ),
                if (full)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: Text(l10n.availabilityLimit),
                  ),
                const SizedBox(height: AppSpacing.lg),
                FailureBanner(failure: state.failure),
                if (state.failure != null)
                  const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: l10n.commonSave,
                  isLoading: state.isSubmitting,
                  expand: true,
                  onPressed: _dirty ? () => unawaited(_save()) : null,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
