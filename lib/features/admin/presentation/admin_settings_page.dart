import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/admin/application/admin_actions.dart';
import 'package:yougc/features/admin/domain/admin_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Paramètres métier (`PUT /admin/settings/{key}`), audités par le serveur.
///
/// Le contrat n'a **aucune lecture** des paramètres : l'écran n'affiche pas la
/// valeur actuelle, il écrit la nouvelle et montre ce que le serveur a
/// enregistré.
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(adminActionsProvider);
    final saved = _saved;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminSettingsTitle)),
      body: ListView(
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
                  Text(l10n.adminSettingsHint),
                  const SizedBox(height: AppSpacing.lg),
                  DropdownButtonFormField<String>(
                    initialValue: _key,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.adminSettingKey,
                    ),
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
                  if (_key == _other) ...[
                    const SizedBox(height: AppSpacing.md),
                    AppTextField(
                      label: l10n.adminSettingOtherKey,
                      controller: _otherKey,
                      errorText: _keyError,
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: l10n.adminSettingValue,
                    controller: _value,
                    errorText: _valueError,
                    enabled: !action.isSubmitting,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FailureBanner(failure: action.failure),
                  if (saved != null && action.failure == null)
                    SuccessBanner(
                      message: l10n.adminSettingSaved(
                        saved.key ?? '',
                        saved.value ?? '',
                      ),
                    ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: l10n.adminSettingSave,
                    expand: true,
                    isLoading: action.isSubmitting,
                    onPressed: () => unawaited(_save()),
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
