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

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref
        .read(forgotPasswordControllerProvider.notifier)
        .submit(_email.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(forgotPasswordControllerProvider);

    return AuthScaffold(
      title: l10n.forgotTitle,
      subtitle: l10n.forgotBody,
      showBack: true,
      children: [
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.fieldEmail,
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.email],
                validator: validatorFor(l10n, FormValidators.email),
                errorText: serverFieldError(l10n, state.failure, 'email'),
                onSubmitted: (_) => unawaited(_submit()),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (state.succeeded) ...[
                SuccessBanner(message: l10n.forgotSent),
                const SizedBox(height: AppSpacing.lg),
              ],
              FailureBanner(failure: state.failure),
              if (state.failure != null) const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: l10n.forgotSubmit,
                isLoading: state.isSubmitting,
                expand: true,
                onPressed: () => unawaited(_submit()),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton(
          label: l10n.verifyGoLogin,
          variant: AppButtonVariant.text,
          onPressed: () => context.go(AppRoutes.login),
        ),
      ],
    );
  }
}
