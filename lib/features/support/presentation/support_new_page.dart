import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/support/application/support_providers.dart';
import 'package:yougc/features/support/presentation/support_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Nouvelle demande. Avec une réservation (`?booking=`), le sujet par défaut
/// est la médiation ; sans réservation, la médiation n'est pas proposée (elle
/// se demande depuis le détail d'une réservation).
class SupportNewPage extends ConsumerStatefulWidget {
  const new({this.category, this.bookingId, super.key});

  final String? category;
  final String? bookingId;

  @override
  ConsumerState<SupportNewPage> createState() => _SupportNewPageState();
}

class _SupportNewPageState extends ConsumerState<SupportNewPage> {
  final _formKey = GlobalKey<FormState>();
  final _subject = TextEditingController();
  final _body = TextEditingController();
  late SupportCategory _category = _initialCategory();

  bool get _withBooking => (widget.bookingId ?? '').isNotEmpty;

  SupportCategory _initialCategory() {
    if (_withBooking && widget.category == SupportCategory.MEDIATION.value) {
      return SupportCategory.MEDIATION;
    }
    return SupportCategory.values
            .where((c) => c.value == widget.category)
            .where((c) => c != SupportCategory.MEDIATION)
            .firstOrNull ??
        SupportCategory.GENERAL;
  }

  @override
  void initState() {
    super.initState();
    unawaited(
      Future.microtask(() {
        if (mounted) ref.read(supportActionsProvider.notifier).reset();
      }),
    );
  }

  @override
  void dispose() {
    _subject.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final actions = ref.read(supportActionsProvider.notifier);
    final ok = await actions.open(
      SupportTicketRequest(
        category: _category,
        subject: _subject.text.trim(),
        body: _body.text.trim(),
        bookingId: _withBooking ? widget.bookingId : null,
      ),
    );
    final id = actions.openedId;
    if (!ok || id == null || !mounted) return;
    context.pushReplacement(AppRoutes.supportTicket(id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(supportActionsProvider);
    final mediation = _category == SupportCategory.MEDIATION;
    final choices = [
      SupportCategory.GENERAL,
      SupportCategory.PAYMENT,
      SupportCategory.ACCOUNT,
      SupportCategory.TECHNICAL,
      if (_withBooking) SupportCategory.MEDIATION,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(mediation ? l10n.supportMediationTitle : l10n.supportNew),
      ),
      body: Form(
        key: _formKey,
        child: FormLayout(
          footer: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FailureBanner(failure: state.failure),
              if (state.failure != null) const SizedBox(height: AppSpacing.sm),
              AppButton(
                label: l10n.supportSend,
                expand: true,
                isLoading: state.isSubmitting,
                onPressed: () => unawaited(_send()),
              ),
            ],
          ),
          children: [
            FormSection(
              title: l10n.supportFieldCategory,
              icon: Icons.support_agent_outlined,
              subtitle: mediation ? l10n.supportMediationIntro : null,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final c in choices)
                      ChoiceChip(
                        label: Text(supportCategoryLabel(l10n, c)),
                        selected: _category == c,
                        onSelected: (_) => setState(() => _category = c),
                      ),
                  ],
                ),
              ],
            ),
            FormSection(
              title: l10n.supportFieldBody,
              icon: Icons.edit_outlined,
              children: [
                AppTextField(
                  label: l10n.supportFieldSubject,
                  controller: _subject,
                  maxLength: 160,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 160),
                  ),
                ),
                AppTextField(
                  label: l10n.supportFieldBody,
                  controller: _body,
                  maxLines: 8,
                  maxLength: 4000,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredText(v, maxLength: 4000),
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
