import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/auth_actions.dart';
import 'package:yougc/features/auth/presentation/auth_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

class LoginPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    // En cas de succès la session s'ouvre : le routeur redirige vers l'accueil.
    await ref
        .read(loginControllerProvider.notifier)
        .submit(email: _email.text, password: _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(loginControllerProvider);
    final failure = state.failure;

    return AuthScaffold(
      title: l10n.loginTitle,
      subtitle: l10n.loginSubtitle,
      children: [
        Form(
          key: _formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: l10n.fieldEmail,
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.username],
                  validator: validatorFor(l10n, FormValidators.email),
                  errorText: serverFieldError(l10n, failure, 'email'),
                ),
                const SizedBox(height: AppSpacing.lg),
                PasswordField(
                  label: l10n.fieldPassword,
                  controller: _password,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  validator: validatorFor(
                    l10n,
                    FormValidators.existingPassword,
                  ),
                  onSubmitted: () => unawaited(_submit()),
                ),
                const SizedBox(height: AppSpacing.lg),
                FailureBanner(failure: failure),
                if (failure?.code == 'EMAIL_NOT_VERIFIED') ...[
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: l10n.loginVerifyCta,
                    variant: AppButtonVariant.text,
                    onPressed: () => context.go(
                      AppRoutes.verifyEmail,
                      extra: _email.text.trim(),
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: l10n.loginSubmit,
                  isLoading: state.isSubmitting,
                  expand: true,
                  onPressed: () => unawaited(_submit()),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.loginForgot,
          variant: AppButtonVariant.text,
          onPressed: () => context.go(AppRoutes.forgotPassword),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(l10n.loginNoAccount, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.loginCreateAccount,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: () => context.go(AppRoutes.register),
        ),
      ],
    );
  }
}
