import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/auth/session_state.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/preferences/app_preferences.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/account/application/account_controllers.dart';
import 'package:yougc/features/auth/application/session_controller.dart';
import 'package:yougc/features/notifications/data/notification_repository.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Réglages : compte, affichage (langue, thème), export de mes données,
/// suppression du compte et déconnexion.
class SettingsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(sessionProvider);
    final user = session is SessionSignedIn ? session.user : null;
    final language = ref.watch(languageProvider);
    final theme = ref.watch(themeChoiceProvider);
    final export = ref.watch(dataExportProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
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
                  _SectionTitle(l10n.settingsAccount),
                  const SizedBox(height: AppSpacing.sm),
                  if (user != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Row(
                          children: [
                            InitialsAvatar(name: user.email),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.email,
                                    style: context.text.titleSmall,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Wrap(
                                    children: [
                                      StatusBadge(
                                        label: _roleLabel(l10n, user.role),
                                        tone: StatusTone.info,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.sm),
                  ActionTile(
                    icon: Icons.edit_outlined,
                    label: l10n.settingsMyAccount,
                    subtitle: l10n.settingsMyAccountHint,
                    onTap: () =>
                        unawaited(context.push(AppRoutes.settingsAccount)),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ActionTile(
                    icon: Icons.notifications_outlined,
                    label: l10n.settingsNotifications,
                    subtitle: l10n.settingsNotificationsHint,
                    onTap: () => unawaited(
                      context.push(AppRoutes.settingsNotifications),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ActionTile(
                    icon: Icons.help_outline_rounded,
                    label: l10n.contentSettingsHelp,
                    onTap: () => unawaited(context.push(AppRoutes.help)),
                  ),
                  if (user != null && user.role != AppRole.admin) ...[
                    const SizedBox(height: AppSpacing.sm),
                    ActionTile(
                      icon: Icons.flag_outlined,
                      label: l10n.settingsMyReports,
                      subtitle: l10n.settingsMyReportsHint,
                      onTap: () =>
                          unawaited(context.push(AppRoutes.settingsReports)),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    ActionTile(
                      icon: Icons.badge_outlined,
                      label: l10n.settingsMyProfile,
                      onTap: () => unawaited(
                        context.push(
                          user.role == AppRole.brand
                              ? AppRoutes.brandProfile
                              : AppRoutes.creatorProfile,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  _SectionTitle(l10n.settingsPreferences),
                  const SizedBox(height: AppSpacing.md),
                  Text(l10n.settingsLanguage, style: context.text.labelLarge),
                  const SizedBox(height: AppSpacing.xs),
                  // Quatre choix : des puces qui passent à la ligne plutôt qu'un
                  // bouton segmenté qui déborderait sur un petit écran.
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final (value, label) in [
                        (AppLanguage.system, l10n.settingsLanguageSystem),
                        (AppLanguage.fr, l10n.settingsLanguageFr),
                        (AppLanguage.en, l10n.settingsLanguageEn),
                        (AppLanguage.ar, l10n.settingsLanguageAr),
                      ])
                        ChoiceChip(
                          label: Text(label),
                          selected: language == value,
                          showCheckmark: false,
                          onSelected: (_) =>
                              unawaited(_selectLanguage(ref, value)),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(l10n.settingsTheme, style: context.text.labelLarge),
                  const SizedBox(height: AppSpacing.xs),
                  SegmentedButton<AppThemeChoice>(
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(
                        value: AppThemeChoice.system,
                        label: Text(l10n.settingsThemeSystem),
                      ),
                      ButtonSegment(
                        value: AppThemeChoice.light,
                        label: Text(l10n.settingsThemeLight),
                      ),
                      ButtonSegment(
                        value: AppThemeChoice.dark,
                        label: Text(l10n.settingsThemeDark),
                      ),
                    ],
                    selected: {theme},
                    onSelectionChanged: (s) => unawaited(
                      ref.read(themeChoiceProvider.notifier).select(s.first),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _SectionTitle(l10n.settingsData),
                  const SizedBox(height: AppSpacing.xs),
                  Text(l10n.settingsExportHint),
                  const SizedBox(height: AppSpacing.md),
                  FailureBanner(failure: export.failure),
                  if (export.succeeded)
                    SuccessBanner(message: l10n.settingsExportDone),
                  AppButton(
                    label: l10n.settingsExport,
                    icon: Icons.download_outlined,
                    variant: AppButtonVariant.secondary,
                    expand: true,
                    isLoading: export.isSubmitting,
                    onPressed: () => unawaited(
                      ref.read(dataExportProvider.notifier).export(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _SectionTitle(l10n.settingsDanger),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: l10n.settingsDelete,
                    icon: Icons.delete_outline,
                    variant: AppButtonVariant.destructive,
                    expand: true,
                    onPressed: () => showDialog<void>(
                      context: context,
                      builder: (_) => const _DeleteAccountDialog(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  AppButton(
                    label: l10n.settingsSignOut,
                    variant: AppButtonVariant.secondary,
                    icon: Icons.logout,
                    expand: true,
                    onPressed: () =>
                        unawaited(ref.read(sessionProvider.notifier).signOut()),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Change la langue de l'écran, puis prévient le serveur : c'est aussi la
  /// langue des e-mails et des notifications push. Le serveur ne connaît que
  /// `fr` et `en` ; « Système » envoie la langue de l'appareil, à défaut `fr`.
  Future<void> _selectLanguage(WidgetRef ref, AppLanguage language) async {
    await ref.read(languageProvider.notifier).select(language);
    await ref
        .read(notificationRepositoryProvider)
        .syncLocale(serverLocaleCode(language));
  }

  String _roleLabel(AppLocalizations l10n, AppRole role) => switch (role) {
    AppRole.brand => l10n.userTypeBrand,
    AppRole.creator => l10n.userTypeCreator,
    AppRole.admin => l10n.userTypeAdmin,
  };
}

/// Confirmation de la suppression : le mot de passe est redemandé. Le serveur
/// refuse tant qu'un engagement est en cours et dit lesquels.
class _DeleteAccountDialog extends ConsumerStatefulWidget {
  const new();

  @override
  ConsumerState<_DeleteAccountDialog> createState() =>
      _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends ConsumerState<_DeleteAccountDialog> {
  final TextEditingController _password = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final l10n = AppLocalizations.of(context);
    if (_password.text.isEmpty) {
      setState(() => _error = l10n.fieldRequired);
      return;
    }
    setState(() => _error = null);
    final ok = await ref
        .read(accountErasureProvider.notifier)
        .erase(_password.text);
    if (ok && mounted) Navigator.of(context).pop();
  }

  String _obligation(AppLocalizations l10n, String field) => switch (field) {
    'bookings' => l10n.accountObligationBookings,
    'campaigns' => l10n.accountObligationCampaigns,
    'funds' => l10n.accountObligationFunds,
    _ => l10n.accountObligationUnknown,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(accountErasureProvider);
    final failure = state.failure;
    final blocked = failure?.code == 'ACCOUNT_HAS_OPEN_OBLIGATIONS';

    return AlertDialog(
      title: Text(l10n.settingsDeleteTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.settingsDeleteBody),
            const SizedBox(height: AppSpacing.md),
            PasswordField(
              label: l10n.settingsDeletePassword,
              controller: _password,
              errorText: _error,
              onSubmitted: () => unawaited(_confirm()),
            ),
            if (blocked) ...[
              const SizedBox(height: AppSpacing.md),
              Text(l10n.settingsDeleteBlocked, style: context.text.labelLarge),
              for (final v in failure!.fieldErrors)
                Text('• ${_obligation(l10n, v.field)}'),
            ] else if (failure != null) ...[
              const SizedBox(height: AppSpacing.md),
              FailureBannerMessage(message: failureMessage(l10n, failure)),
            ],
          ],
        ),
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: state.isSubmitting
              ? null
              : () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.settingsDeleteConfirm,
          variant: AppButtonVariant.destructive,
          isLoading: state.isSubmitting,
          onPressed: () => unawaited(_confirm()),
        ),
      ],
    );
  }
}

/// Titre de section : petite barre jaune puis texte, pour rythmer la page.
class _SectionTitle extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.primary,
            borderRadius: BorderRadius.circular(AppRadii.sm),
          ),
          child: const SizedBox(width: AppSpacing.xs, height: AppSpacing.lg),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(text, style: context.text.titleMedium)),
      ],
    ),
  );
}
