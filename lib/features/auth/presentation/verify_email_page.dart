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

/// Vérification d'e-mail : lien profond (`?token=`), code collé, ou renvoi.
class VerifyEmailPage extends ConsumerStatefulWidget {
  const new({this.token, this.email, super.key});

  /// Jeton du lien reçu par e-mail : validé automatiquement à l'ouverture.
  final String? token;

  /// Adresse saisie à l'inscription (pour proposer « Renvoyer l'e-mail »).
  final String? email;

  @override
  ConsumerState<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends ConsumerState<VerifyEmailPage> {
  final _tokenFormKey = GlobalKey<FormState>();
  final _resendFormKey = GlobalKey<FormState>();
  late final TextEditingController _token = TextEditingController(
    text: widget.token ?? '',
  );
  late final TextEditingController _email = TextEditingController(
    text: widget.email ?? '',
  );

  @override
  void initState() {
    super.initState();
    final token = widget.token;
    if (token != null && token.trim().isNotEmpty) {
      // Après le premier rendu : le contrôleur est prêt.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_verify(token));
      });
    }
  }

  @override
  void dispose() {
    _token.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _verify(String token) =>
      ref.read(verifyEmailControllerProvider.notifier).submit(token);

  Future<void> _submitToken() async {
    if (!(_tokenFormKey.currentState?.validate() ?? false)) return;
    await _verify(_token.text);
  }

  Future<void> _resend() async {
    if (!(_resendFormKey.currentState?.validate() ?? false)) return;
    await ref
        .read(resendVerificationControllerProvider.notifier)
        .submit(_email.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final verify = ref.watch(verifyEmailControllerProvider);
    final resend = ref.watch(resendVerificationControllerProvider);
    final known = widget.email;

    if (verify.succeeded) {
      return AuthScaffold(
        title: l10n.verifyTitle,
        children: [
          SuccessBanner(message: l10n.verifyDone),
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
      title: l10n.verifyTitle,
      subtitle: known != null && known.isNotEmpty
          ? l10n.verifySentTo(known)
          : l10n.verifySentGeneric,
      showBack: true,
      children: [
        Form(
          key: _tokenFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.fieldVerifyToken,
                controller: _token,
                textInputAction: TextInputAction.done,
                validator: validatorFor(l10n, FormValidators.requiredText),
                errorText: serverFieldError(l10n, verify.failure, 'token'),
                onSubmitted: (_) => unawaited(_submitToken()),
              ),
              const SizedBox(height: AppSpacing.lg),
              FailureBanner(failure: verify.failure),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: l10n.verifySubmit,
                isLoading: verify.isSubmitting,
                expand: true,
                onPressed: () => unawaited(_submitToken()),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Form(
          key: _resendFormKey,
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
                onSubmitted: (_) => unawaited(_resend()),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (resend.succeeded) ...[
                SuccessBanner(message: l10n.verifyResent),
                const SizedBox(height: AppSpacing.lg),
              ],
              FailureBanner(failure: resend.failure),
              if (resend.failure != null) const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: l10n.verifyResend,
                variant: AppButtonVariant.secondary,
                isLoading: resend.isSubmitting,
                expand: true,
                onPressed: () => unawaited(_resend()),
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
