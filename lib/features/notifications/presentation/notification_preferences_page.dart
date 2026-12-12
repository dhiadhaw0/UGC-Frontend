import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/api_failure.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/notifications/application/notification_preferences_controller.dart';
import 'package:yougc/features/notifications/domain/notification_preferences.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Préférences de notification : pour chaque famille d'événements, recevoir
/// (ou non) dans l'app, par e-mail et par notification push.
class NotificationPreferencesPage extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<NotificationPreferencesPage> createState() =>
      _NotificationPreferencesPageState();
}

class _NotificationPreferencesPageState
    extends ConsumerState<NotificationPreferencesPage> {
  bool _busy = false;
  ApiFailure? _failure;

  Future<void> _change(
    NotificationGroup group,
    NotificationChannel channel,
    bool enabled,
  ) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failure = null;
    });
    final failure = await ref
        .read(notificationPreferencesProvider.notifier)
        .setGroup(group, channel, enabled: enabled);
    if (mounted) {
      setState(() {
        _busy = false;
        _failure = failure;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(notificationPreferencesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.notifPrefsTitle)),
      body: AsyncValueView<PreferencesView>(
        value: prefs,
        onRetry: () => ref.invalidate(notificationPreferencesProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (view) => ListView(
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
                    Text(l10n.notifPrefsIntro),
                    if (_failure != null) ...[
                      const SizedBox(height: AppSpacing.md),
                      FailureBanner(failure: _failure),
                    ],
                    for (final group in NotificationGroup.values) ...[
                      const SizedBox(height: AppSpacing.md),
                      _GroupCard(
                        group: group,
                        saved: view.items ?? const [],
                        busy: _busy,
                        onChanged: (channel, enabled) =>
                            unawaited(_change(group, channel, enabled)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupCard extends StatelessWidget {
  const new({
    required this.group,
    required this.saved,
    required this.busy,
    required this.onChanged,
  });

  final NotificationGroup group;
  final List<PreferenceItem> saved;
  final bool busy;
  final void Function(NotificationChannel channel, bool enabled) onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xs,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notificationGroupLabel(l10n, group),
                    style: context.text.titleSmall,
                  ),
                  Text(
                    notificationGroupHint(l10n, group),
                    style: context.text.bodySmall,
                  ),
                ],
              ),
            ),
            for (final channel in preferenceChannels)
              SwitchListTile(
                title: Text(notificationChannelLabel(l10n, channel)),
                value: groupEnabled(saved, group, channel),
                onChanged: busy ? null : (value) => onChanged(channel, value),
              ),
          ],
        ),
      ),
    );
  }
}

String notificationGroupLabel(AppLocalizations l10n, NotificationGroup g) =>
    switch (g) {
      NotificationGroup.messages => l10n.notifGroupMessages,
      NotificationGroup.bookings => l10n.notifGroupBookings,
      NotificationGroup.deliveries => l10n.notifGroupDeliveries,
      NotificationGroup.payments => l10n.notifGroupPayments,
      NotificationGroup.campaigns => l10n.notifGroupCampaigns,
      NotificationGroup.marketplace => l10n.notifGroupMarketplace,
      NotificationGroup.project => l10n.notifGroupProject,
      NotificationGroup.disputes => l10n.notifGroupDisputes,
      NotificationGroup.account => l10n.notifGroupAccount,
    };

String notificationGroupHint(AppLocalizations l10n, NotificationGroup g) =>
    switch (g) {
      NotificationGroup.messages => l10n.notifGroupMessagesHint,
      NotificationGroup.bookings => l10n.notifGroupBookingsHint,
      NotificationGroup.deliveries => l10n.notifGroupDeliveriesHint,
      NotificationGroup.payments => l10n.notifGroupPaymentsHint,
      NotificationGroup.campaigns => l10n.notifGroupCampaignsHint,
      NotificationGroup.marketplace => l10n.notifGroupMarketplaceHint,
      NotificationGroup.project => l10n.notifGroupProjectHint,
      NotificationGroup.disputes => l10n.notifGroupDisputesHint,
      NotificationGroup.account => l10n.notifGroupAccountHint,
    };

String notificationChannelLabel(AppLocalizations l10n, NotificationChannel c) =>
    switch (c) {
      NotificationChannel.IN_APP => l10n.notifChannelInApp,
      NotificationChannel.EMAIL => l10n.notifChannelEmail,
      NotificationChannel.PUSH => l10n.notifChannelPush,
      _ => l10n.notifChannelInApp,
    };
