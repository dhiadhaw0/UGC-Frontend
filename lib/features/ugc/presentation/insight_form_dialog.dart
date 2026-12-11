import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Saisie des performances d'un contenu publié (lien, vues, interactions).
///
/// Utilisée par le créateur et par la marque ; le serveur exige un contenu
/// `FINAL` approuvé et refuse les chiffres incohérents (`INCONSISTENT_METRICS`).
class InsightFormDialog extends ConsumerStatefulWidget {
  const new({required this.campaignCreatorId, super.key});

  final String campaignCreatorId;

  @override
  ConsumerState<InsightFormDialog> createState() => _InsightFormDialogState();
}

class _InsightFormDialogState extends ConsumerState<InsightFormDialog> {
  final TextEditingController _url = TextEditingController();
  final TextEditingController _views = TextEditingController();
  final TextEditingController _likes = TextEditingController();
  final TextEditingController _comments = TextEditingController();
  final TextEditingController _shares = TextEditingController();
  final TextEditingController _saves = TextEditingController();
  bool _checked = false;

  @override
  void dispose() {
    for (final c in [_url, _views, _likes, _comments, _shares, _saves]) {
      c.dispose();
    }
    super.dispose();
  }

  int? _int(TextEditingController c) => int.tryParse(c.text.trim());

  bool _intOk(TextEditingController c, {required bool required}) {
    final text = c.text.trim();
    if (text.isEmpty) return !required;
    final value = int.tryParse(text);
    return value != null && value >= 0;
  }

  bool get _urlOk {
    final text = _url.text.trim();
    return text.isNotEmpty && FormValidators.optionalUrl(text) == null;
  }

  bool get _valid =>
      _urlOk &&
      _intOk(_views, required: true) &&
      _intOk(_likes, required: false) &&
      _intOk(_comments, required: false) &&
      _intOk(_shares, required: false) &&
      _intOk(_saves, required: false);

  Future<void> _send() async {
    setState(() => _checked = true);
    if (!_valid) return;
    final ok = await ref
        .read(insightRecorderProvider(widget.campaignCreatorId).notifier)
        .record(
          InsightRequest(
            postUrl: _url.text.trim(),
            views: _int(_views)!,
            likes: _int(_likes),
            comments: _int(_comments),
            shares: _int(_shares),
            saves: _int(_saves),
          ),
        );
    if (ok && mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final action = ref.watch(insightRecorderProvider(widget.campaignCreatorId));

    String? intError(TextEditingController c, {required bool required}) =>
        _checked && !_intOk(c, required: required) ? l10n.fieldInvalid : null;

    Widget number(
      TextEditingController c,
      String label, {
      required bool required,
    }) => AppTextField(
      label: label,
      controller: c,
      keyboardType: TextInputType.number,
      enabled: !action.isSubmitting,
      errorText: intError(c, required: required),
    );

    return AlertDialog(
      title: Text(l10n.ugcInsightFormTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.ugcInsightFormHint),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              label: l10n.ugcInsightPostUrl,
              controller: _url,
              keyboardType: TextInputType.url,
              enabled: !action.isSubmitting,
              errorText: _checked && !_urlOk ? l10n.fieldUrlInvalid : null,
            ),
            number(_views, l10n.ugcInsightViews, required: true),
            number(_likes, l10n.ugcInsightLikes, required: false),
            number(_comments, l10n.ugcInsightComments, required: false),
            number(_shares, l10n.ugcInsightShares, required: false),
            number(_saves, l10n.ugcInsightSaves, required: false),
            FailureBanner(failure: action.failure),
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: action.isSubmitting
              ? null
              : () => Navigator.of(context).pop(false),
        ),
        AppButton(
          label: l10n.ugcInsightSave,
          isLoading: action.isSubmitting,
          onPressed: () => unawaited(_send()),
        ),
      ],
    );
  }
}
