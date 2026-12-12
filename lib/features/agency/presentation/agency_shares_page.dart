import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/agency/application/agency_actions.dart';
import 'package:yougc/features/agency/application/agency_providers.dart';
import 'package:yougc/features/agency/domain/agency_format.dart';
import 'package:yougc/features/agency/presentation/agency_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Répartition des revenus (`/creator/agency/shares`) : un pourcentage par
/// membre actif, total exactement 100 %. Le serveur revérifie la somme ; une
/// modification ne touche que les réservations à venir.
class AgencySharesPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.agencySharesTitle)),
      body: AsyncValueView<AgencyView?>(
        value: ref.watch(myAgencyProvider),
        onRetry: () => ref.invalidate(myAgencyProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        isEmpty: (agency) => agency == null,
        data: (agency) => _SharesForm(members: activeMembers(agency!)),
      ),
    );
  }
}

class _SharesForm extends ConsumerStatefulWidget {
  const new({required this.members});

  final List<AgencyMemberView> members;

  @override
  ConsumerState<_SharesForm> createState() => _SharesFormState();
}

class _SharesFormState extends ConsumerState<_SharesForm>
    with ResetAgencyActions {
  late final Map<String, TextEditingController> _fields = {
    for (final m in widget.members)
      if (m.creator?.id != null)
        m.creator!.id!: TextEditingController(
          text: shareInput(m.shareBps ?? 0),
        ),
  };

  @override
  void dispose() {
    for (final c in _fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  /// Parts saisies en points de base ; `null` si un champ est invalide.
  Map<String, int>? _parsed() {
    final out = <String, int>{};
    for (final e in _fields.entries) {
      final bps = parseShareBps(e.value.text);
      if (bps == null) return null;
      out[e.key] = bps;
    }
    return out;
  }

  Future<void> _save(Map<String, int> shares) async {
    final ok = await ref.read(agencyActionsProvider.notifier).setShares(shares);
    if (!ok || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).agencySharesSaved)),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final state = ref.watch(agencyActionsProvider);
    final parsed = _parsed();
    final total = parsed?.values.fold<int>(0, (a, b) => a + b);
    final full = total == 10000;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppBreakpoints.contentMax,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.agencySharesHint, style: context.text.bodyMedium),
              const SizedBox(height: AppSpacing.lg),
              for (final m in widget.members)
                if (m.creator?.id != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: AppTextField(
                      label: l10n.agencyShareField(memberName(m)),
                      controller: _fields[m.creator!.id!],
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (_) => setState(() {}),
                      validator: (v) => parseShareBps(v) == null
                          ? l10n.agencySharesInvalid
                          : null,
                    ),
                  ),
              Semantics(
                liveRegion: true,
                child: Text(
                  total == null
                      ? l10n.agencySharesInvalid
                      : l10n.agencySharesTotal(
                          formatShare(total, locale: locale),
                        ),
                  style: context.text.titleMedium,
                ),
              ),
              if (total != null && !full)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: Text(
                    l10n.agencySharesNeedFull,
                    style: context.text.bodySmall,
                  ),
                ),
              const SizedBox(height: AppSpacing.lg),
              FailureBanner(failure: state.failure),
              if (state.failure != null) const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: l10n.commonSave,
                isLoading: state.isSubmitting,
                expand: true,
                onPressed: parsed == null || !full
                    ? null
                    : () => unawaited(_save(parsed)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
