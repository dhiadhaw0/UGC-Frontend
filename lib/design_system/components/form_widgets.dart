import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Traduit un [FieldIssue] de validation locale.
String fieldIssueMessage(AppLocalizations l10n, FieldIssue issue) =>
    switch (issue) {
      FieldIssue.required => l10n.fieldRequired,
      FieldIssue.emailInvalid => l10n.fieldEmailInvalid,
      FieldIssue.passwordRule => l10n.fieldPasswordRule,
      FieldIssue.passwordMismatch => l10n.fieldPasswordMismatch,
      FieldIssue.phoneInvalid => l10n.fieldPhoneInvalid,
      FieldIssue.tooLong => l10n.fieldTooLong,
      FieldIssue.numberInvalid => l10n.fieldNumberInvalid,
      FieldIssue.rateOrder => l10n.fieldRateOrder,
      FieldIssue.urlInvalid => l10n.fieldUrlInvalid,
      FieldIssue.countryInvalid => l10n.fieldCountryInvalid,
      FieldIssue.currencyInvalid => l10n.fieldCurrencyInvalid,
      FieldIssue.usernameInvalid => l10n.fieldUsernameInvalid,
      FieldIssue.experienceInvalid => l10n.fieldExperienceInvalid,
    };

/// Adapte un validateur de domaine au `validator` d'un `TextFormField`.
FormFieldValidator<String> validatorFor(
  AppLocalizations l10n,
  FieldIssue? Function(String? value) rule,
) {
  return (value) {
    final issue = rule(value);
    return issue == null ? null : fieldIssueMessage(l10n, issue);
  };
}

/// Message d'erreur serveur d'un champ (`errors[]` de la réponse 400).
String? serverFieldError(
  AppLocalizations l10n,
  ApiFailure? failure,
  String field,
) {
  final violation = failure?.violationFor(field);
  return violation == null ? null : fieldViolationMessage(l10n, violation);
}

/// Champ mot de passe avec bouton « afficher / masquer ».
class PasswordField extends StatefulWidget {
  const new({
    required this.label,
    required this.controller,
    this.validator,
    this.errorText,
    this.textInputAction,
    this.autofillHints,
    this.onSubmitted,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final String? errorText;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final VoidCallback? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppTextField(
      label: widget.label,
      controller: widget.controller,
      validator: widget.validator,
      errorText: widget.errorText,
      obscureText: _hidden,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      onSubmitted: widget.onSubmitted == null
          ? null
          : (_) => widget.onSubmitted!(),
      suffixIcon: IconButton(
        tooltip: _hidden ? l10n.commonShowPassword : l10n.commonHidePassword,
        icon: Icon(_hidden ? Icons.visibility_outlined : Icons.visibility_off),
        onPressed: () => setState(() => _hidden = !_hidden),
      ),
    );
  }
}

/// Bandeau d'erreur d'un formulaire (annoncé par les lecteurs d'écran).
///
/// Masqué quand l'échec n'est qu'une validation dont chaque champ affiche déjà
/// son message.
class FailureBanner extends StatelessWidget {
  const new({required this.failure, super.key});

  final ApiFailure? failure;

  @override
  Widget build(BuildContext context) {
    final f = failure;
    if (f == null) return const SizedBox.shrink();
    if (f.code == 'VALIDATION_FAILED' && f.fieldErrors.isNotEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    return _Banner(
      message: failureMessage(l10n, f),
      icon: Icons.error_outline,
      color: context.colors.error,
      background: context.colors.errorContainer,
      foreground: context.colors.onErrorContainer,
    );
  }
}

/// Bandeau d'erreur à partir d'un message déjà traduit.
class FailureBannerMessage extends StatelessWidget {
  const new({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return _Banner(
      message: message,
      icon: Icons.error_outline,
      color: context.colors.error,
      background: context.colors.errorContainer,
      foreground: context.colors.onErrorContainer,
    );
  }
}

/// Bandeau de succès.
class SuccessBanner extends StatelessWidget {
  const new({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return _Banner(
      message: message,
      icon: Icons.check_circle_outline,
      color: context.semantic.success,
      background: context.semantic.background(
        StatusTone.positive,
        context.colors,
      ),
      foreground: context.colors.onSurface,
    );
  }
}

class _Banner extends StatelessWidget {
  const new({
    required this.message,
    required this.icon,
    required this.color,
    required this.background,
    required this.foreground,
  });

  final String message;
  final IconData icon;
  final Color color;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadii.md),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(child: Icon(icon, color: color)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  message,
                  style: context.text.bodyMedium?.copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
