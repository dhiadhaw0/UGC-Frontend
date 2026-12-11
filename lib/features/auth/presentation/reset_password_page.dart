import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/auth_actions.dart';
import 'package:yougc/features/auth/presentation/auth_widgets.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Réinitialisation via le lien reçu par e-mail (`/reset-password?token=`).
class ResetPasswordPage extends ConsumerStatefulWidget {
  const new({this.token, super.key});

  final String? token;

  @override
  ConsumerState<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends ConsumerState<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref
        .read(resetPasswordControllerProvider.notifier)
        .submit(token: widget.token!, newPassword: _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(resetPasswordControllerProvider);
    final token = widget.token;

    if (token == null || token.trim().isEmpty) {
      return AuthScaffold(
        title: l10n.resetTitle,
        children: [
          FailureBannerMessage(message: l10n.resetMissingToken),
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: l10n.forgotSubmit,
            expand: true,
            onPressed: () => context.go(AppRoutes.forgotPassword),
          ),
        ],
      );
    }

    if (state.succeeded) {
      return AuthScaffold(
        title: l10n.resetTitle,
        children: [
          SuccessBanner(message: l10n.resetDone),
          const SizedBox(height: AppSpacing.xl),
          AppButton(
            label: l10n.verifyGoLogin,
            expand: true,
            onPressed: () => context.go(AppRoutes.login),
          ),
        ],
      );
    }

    return AuthScaffold(
      title: l10n.resetTitle,
      children: [
        Form(
          key: _formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PasswordField(
                  label: l10n.fieldNewPassword,
                  controller: _password,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: validatorFor(l10n, FormValidators.newPassword),
                  errorText: serverFieldError(
                    l10n,
                    state.failure,
                    'newPassword',
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                PasswordField(
                  label: l10n.fieldConfirmPassword,
                  controller: _confirmation,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.confirmation(v, _password.text),
                  ),
                  onSubmitted: () => unawaited(_submit()),
                ),
                const SizedBox(height: AppSpacing.lg),
                FailureBanner(failure: state.failure),
                if (state.failure != null)
                  const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: l10n.resetSubmit,
                  isLoading: state.isSubmitting,
                  expand: true,
                  onPressed: () => unawaited(_submit()),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
