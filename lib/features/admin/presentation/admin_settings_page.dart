import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/admin/application/admin_providers.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Paramètres métier (`PUT /admin/settings/{key}`), audités par le serveur.
///
/// La liste montre la valeur **actuelle** de chaque paramètre
/// (`GET /admin/settings`) ; toucher une ligne préremplit le formulaire. Le
/// serveur valide la nouvelle valeur et l'écran montre ce qu'il a enregistré.
class AdminSettingsPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<AdminSettingsPage> createState() => _AdminSettingsPageState();
}

class _AdminSettingsPageState extends ConsumerState<AdminSettingsPage> {
  static const String _other = '';

  String _key = knownSettingKeys.first;
  final TextEditingController _otherKey = TextEditingController();
  final TextEditingController _value = TextEditingController();
  String? _keyError;
  String? _valueError;
  SettingView? _saved;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(adminActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  void dispose() {
    _otherKey.dispose();
    _value.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final key = _key == _other ? _otherKey.text.trim() : _key;
    final value = _value.text.trim();
    setState(() {
      _keyError = key.isEmpty ? l10n.adminSettingKeyRequired : null;
      _valueError = value.isEmpty ? l10n.adminSettingValueRequired : null;
      _saved = null;
    });
    if (key.isEmpty || value.isEmpty) return;
    final saved = await ref
        .read(adminActionsProvider.notifier)
        .saveSetting(key, value);
    if (mounted) setState(() => _saved = saved);
  }

  /// Prérempli le formulaire avec le paramètre touché dans la liste.
  void _pick(SettingEntry e) => setState(() {
    final key = e.key ?? '';
    if (knownSettingKeys.contains(key)) {
      _key = key;
    } else {
      _key = _other;
      _otherKey.text = key;
    }
    _value.text = e.value ?? '';
    _keyError = null;
    _valueError = null;
    _saved = null;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(adminActionsProvider);
    final saved = _saved;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminSettingsTitle)),
      body: FormLayout(
        header: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Text(l10n.adminSettingsHint),
        ),
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FailureBanner(failure: action.failure),
            if (saved != null && action.failure == null)
              SuccessBanner(
                message: l10n.adminSettingSaved(
                  saved.key ?? '',
                  saved.value ?? '',
                ),
              ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: l10n.adminSettingSave,
              expand: true,
              isLoading: action.isSubmitting,
              onPressed: () => unawaited(_save()),
            ),
          ],
        ),
        children: [
          FormSection(
            title: l10n.adminSettingsCurrent,
            icon: Icons.list_alt_outlined,
            subtitle: l10n.adminSettingsCurrentHint,
            children: [
              InlineAsyncView<List<SettingEntry>>(
                value: ref.watch(adminSettingsProvider),
                onRetry: () => ref.invalidate(adminSettingsProvider),
                errorMessage: (e) => errorMessageOf(l10n, e),
                isEmpty: (list) => list.isEmpty,
                emptyMessage: l10n.adminSettingsEmpty,
                data: (list) => Column(
                  children: [
                    for (final e in list)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(settingLabel(l10n, e.key ?? '')),
                        trailing: Text(e.value ?? ''),
                        onTap: () => _pick(e),
                      ),
                  ],
                ),
              ),
            ],
          ),
          FormSection(
            title: l10n.adminSettingSection,
            icon: Icons.tune,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _key,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.adminSettingKey),
                items: [
                  for (final k in knownSettingKeys)
                    DropdownMenuItem(
                      value: k,
                      child: Text(settingLabel(l10n, k)),
                    ),
                  DropdownMenuItem(
                    value: _other,
                    child: Text(l10n.adminSettingOther),
                  ),
                ],
                onChanged: action.isSubmitting
                    ? null
                    : (k) => setState(() => _key = k ?? _key),
              ),
              if (_key == _other)
                AppTextField(
                  label: l10n.adminSettingOtherKey,
                  controller: _otherKey,
                  errorText: _keyError,
                ),
              AppTextField(
                label: l10n.adminSettingValue,
                controller: _value,
                errorText: _valueError,
                enabled: !action.isSubmitting,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
