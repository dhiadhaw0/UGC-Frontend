import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/account/application/account_controllers.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Informations du compte : prénom, nom, téléphone. L'adresse e-mail se lit
/// seulement (elle sert à se connecter).
class AccountPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final account = ref.watch(myAccountProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.accountTitle)),
      body: AsyncValueView<UserView>(
        value: account,
        onRetry: () => ref.invalidate(myAccountProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (user) => _AccountForm(user: user),
      ),
    );
  }
}

class _AccountForm extends ConsumerStatefulWidget {
  const new({required this.user});

  final UserView user;

  @override
  ConsumerState<_AccountForm> createState() => _AccountFormState();
}

class _AccountFormState extends ConsumerState<_AccountForm> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  late final TextEditingController _email = TextEditingController(
    text: widget.user.email ?? '',
  );
  late final TextEditingController _first = TextEditingController(
    text: widget.user.firstName ?? '',
  );
  late final TextEditingController _last = TextEditingController(
    text: widget.user.lastName ?? '',
  );
  late final TextEditingController _phone = TextEditingController(
    text: widget.user.phone ?? '',
  );
  bool _saved = false;

  @override
  void dispose() {
    _email.dispose();
    _first.dispose();
    _last.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final ok = await ref
        .read(accountUpdateProvider.notifier)
        .save(
          firstName: _first.text.trim(),
          lastName: _last.text.trim(),
          phone: _phone.text.trim(),
        );
    if (mounted) setState(() => _saved = ok);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(accountUpdateProvider);
    final failure = state.failure;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppBreakpoints.contentMax,
            ),
            child: Form(
              key: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    label: l10n.fieldEmail,
                    controller: _email,
                    enabled: false,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppTextField(
                    label: l10n.accountFirstName,
                    controller: _first,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.givenName],
                    validator: validatorFor(l10n, FormValidators.optionalText),
                    errorText: serverFieldError(l10n, failure, 'firstName'),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppTextField(
                    label: l10n.accountLastName,
                    controller: _last,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.familyName],
                    validator: validatorFor(l10n, FormValidators.optionalText),
                    errorText: serverFieldError(l10n, failure, 'lastName'),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppTextField(
                    label: l10n.accountPhone,
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    autofillHints: const [AutofillHints.telephoneNumber],
                    validator: validatorFor(l10n, FormValidators.optionalPhone),
                    errorText: serverFieldError(l10n, failure, 'phone'),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FailureBanner(failure: failure),
                  if (_saved && failure == null)
                    SuccessBanner(message: l10n.accountSaved),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: l10n.commonSave,
                    expand: true,
                    isLoading: state.isSubmitting,
                    onPressed: () => unawaited(_save()),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
