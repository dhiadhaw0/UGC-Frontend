import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/auth_actions.dart';
import 'package:yougc/features/auth/data/auth_repository.dart';
import 'package:yougc/features/auth/presentation/auth_widgets.dart';
import 'package:yougc/features/content/presentation/public_widgets.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

class RegisterPage extends ConsumerStatefulWidget {
  /// [initialType] : `creator` ou `brand` (lien de l'accueil public) ; toute
  /// autre valeur garde « marque ».
  const new({this.initialType, super.key});

  final String? initialType;

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _phone = TextEditingController();
  final _companyName = TextEditingController();
  final _displayName = TextEditingController();

  late UserType _type = widget.initialType == 'creator'
      ? UserType.CREATOR
      : UserType.BRAND;
  CreativeRole? _role;

  @override
  void dispose() {
    for (final c in [
      _email,
      _password,
      _firstName,
      _lastName,
      _phone,
      _companyName,
      _displayName,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _optional(TextEditingController c) {
    final text = c.text.trim();
    return text.isEmpty ? null : text;
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final email = _email.text.trim();
    final RegistrationData data;
    if (_type == UserType.BRAND) {
      data = RegistrationData.brand(
        email: email,
        password: _password.text,
        companyName: _companyName.text.trim(),
        firstName: _optional(_firstName),
        lastName: _optional(_lastName),
        phone: _optional(_phone),
      );
    } else {
      data = RegistrationData.creator(
        email: email,
        password: _password.text,
        displayName: _displayName.text.trim(),
        primaryRole: _role!,
        firstName: _optional(_firstName),
        lastName: _optional(_lastName),
        phone: _optional(_phone),
      );
    }
    final ok = await ref.read(registerControllerProvider.notifier).submit(data);
    if (ok && mounted) context.go(AppRoutes.verifyEmail, extra: email);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(registerControllerProvider);
    final failure = state.failure;
    final isBrand = _type == UserType.BRAND;

    String optionalLabel(String label) => l10n.fieldOptional(label);

    return AuthScaffold(
      title: l10n.registerTitle,
      showBack: true,
      children: [
        Form(
          key: _formKey,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.registerRoleQuestion,
                  style: context.text.titleMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                SegmentedButton<UserType>(
                  segments: [
                    ButtonSegment(
                      value: UserType.BRAND,
                      label: Text(l10n.registerBrand),
                      icon: const Icon(Icons.storefront_outlined),
                    ),
                    ButtonSegment(
                      value: UserType.CREATOR,
                      label: Text(l10n.registerCreator),
                      icon: const Icon(Icons.photo_camera_outlined),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (selection) =>
                      setState(() => _type = selection.first),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  isBrand ? l10n.registerBrandHint : l10n.registerCreatorHint,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                if (isBrand)
                  AppTextField(
                    label: l10n.fieldCompanyName,
                    controller: _companyName,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.organizationName],
                    validator: validatorFor(l10n, FormValidators.requiredText),
                    errorText: serverFieldError(l10n, failure, 'companyName'),
                  )
                else ...[
                  AppTextField(
                    label: l10n.fieldDisplayName,
                    controller: _displayName,
                    textInputAction: TextInputAction.next,
                    validator: validatorFor(
                      l10n,
                      (v) => FormValidators.requiredText(v, maxLength: 100),
                    ),
                    errorText: serverFieldError(l10n, failure, 'displayName'),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  DropdownButtonFormField<CreativeRole>(
                    initialValue: _role,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.fieldPrimaryRole,
                      errorText: serverFieldError(l10n, failure, 'primaryRole'),
                    ),
                    items: [
                      for (final role in selectableCreativeRoles)
                        DropdownMenuItem(
                          value: role,
                          child: Text(creativeRoleLabel(l10n, role)),
                        ),
                    ],
                    validator: (value) =>
                        value == null ? l10n.fieldRequired : null,
                    onChanged: (value) => setState(() => _role = value),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: l10n.fieldEmail,
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  validator: validatorFor(l10n, FormValidators.email),
                  errorText: serverFieldError(l10n, failure, 'email'),
                ),
                const SizedBox(height: AppSpacing.lg),
                PasswordField(
                  label: l10n.fieldNewPassword,
                  controller: _password,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: validatorFor(l10n, FormValidators.newPassword),
                  errorText: serverFieldError(l10n, failure, 'password'),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: optionalLabel(l10n.fieldFirstName),
                  controller: _firstName,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.givenName],
                  validator: validatorFor(l10n, FormValidators.optionalText),
                  errorText: serverFieldError(l10n, failure, 'firstName'),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: optionalLabel(l10n.fieldLastName),
                  controller: _lastName,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.familyName],
                  validator: validatorFor(l10n, FormValidators.optionalText),
                  errorText: serverFieldError(l10n, failure, 'lastName'),
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: optionalLabel(l10n.fieldPhone),
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.telephoneNumber],
                  validator: validatorFor(l10n, FormValidators.optionalPhone),
                  errorText: serverFieldError(l10n, failure, 'phone'),
                  onSubmitted: (_) => unawaited(_submit()),
                ),
                const SizedBox(height: AppSpacing.lg),
                FailureBanner(failure: failure),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: l10n.registerSubmit,
                  isLoading: state.isSubmitting,
                  expand: true,
                  onPressed: () => unawaited(_submit()),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          l10n.contentLegalHint,
          textAlign: TextAlign.center,
          style: context.text.bodySmall,
        ),
        const LegalLinks(),
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.registerHaveAccount, textAlign: TextAlign.center),
        AppButton(
          label: l10n.registerSignIn,
          variant: AppButtonVariant.text,
          onPressed: () => context.go(AppRoutes.login),
        ),
      ],
    );
  }
}
