import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/inline_async_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Envoi d'un produit à un créateur de campagne : statut, suivi et actions.
///
/// - **Créateur** (`asCreator`) : saisit son adresse, puis confirme la
///   réception (le délai de livraison démarre alors).
/// - **Marque** : voit l'adresse, saisit transporteur + suivi, puis signale
///   `DELIVERED` ou `LOST`.
///
/// Les boutons ne sont qu'une aide : le serveur tranche (`SHIPPING_CLOSED`,
/// `ADDRESS_MISSING`…) et l'écran relit l'envoi après chaque action.
class ShippingSection extends ConsumerWidget {
  const new({
    required this.campaignCreatorId,
    required this.asCreator,
    super.key,
  });

  final String campaignCreatorId;
  final bool asCreator;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final shipping = ref.watch(shippingProvider(campaignCreatorId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.shippingTitle, style: context.text.titleMedium),
            InlineAsyncView<ShippingView>(
              value: shipping,
              onRetry: () =>
                  ref.invalidate(shippingProvider(campaignCreatorId)),
              errorMessage: (e) => errorMessageOf(l10n, e),
              data: (view) => _Body(
                campaignCreatorId: campaignCreatorId,
                view: view,
                asCreator: asCreator,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Body extends ConsumerStatefulWidget {
  const new({
    required this.campaignCreatorId,
    required this.view,
    required this.asCreator,
  });

  final String campaignCreatorId;
  final ShippingView view;
  final bool asCreator;

  @override
  ConsumerState<_Body> createState() => _BodyState();
}

class _BodyState extends ConsumerState<_Body> {
  late final TextEditingController _address = TextEditingController(
    text: widget.view.address ?? '',
  );
  final TextEditingController _carrier = TextEditingController();
  final TextEditingController _tracking = TextEditingController();
  String? _addressError;
  String? _shipError;
  bool _addressSaved = false;

  @override
  void dispose() {
    _address.dispose();
    _carrier.dispose();
    _tracking.dispose();
    super.dispose();
  }

  ShippingActionsController get _actions =>
      ref.read(shippingActionsProvider(widget.campaignCreatorId).notifier);

  Future<void> _saveAddress() async {
    final l10n = AppLocalizations.of(context);
    final text = _address.text.trim();
    if (text.isEmpty) {
      setState(() => _addressError = l10n.shippingAddressRequired);
      return;
    }
    setState(() => _addressError = null);
    final ok = await _actions.saveAddress(text);
    if (mounted) setState(() => _addressSaved = ok);
  }

  Future<void> _ship() async {
    final l10n = AppLocalizations.of(context);
    final carrier = _carrier.text.trim();
    final tracking = _tracking.text.trim();
    if (carrier.isEmpty || tracking.isEmpty) {
      setState(() => _shipError = l10n.shippingFieldsRequired);
      return;
    }
    setState(() => _shipError = null);
    await _actions.ship(carrier: carrier, trackingNumber: tracking);
  }

  Future<void> _lost() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shippingLostTitle),
        content: Text(l10n.shippingLostBody),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.shippingMarkLost,
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (ok ?? false) await _actions.report(ShippingStatus.LOST);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final view = widget.view;
    final status = view.status ?? ShippingStatus.TO_SHIP;
    final action = ref.watch(shippingActionsProvider(widget.campaignCreatorId));
    final busy = action.isSubmitting;
    final address = (view.address ?? '').trim();
    final carrier = (view.carrier ?? '').trim();
    final tracking = (view.trackingNumber ?? '').trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.sm),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusBadge(
            label: shippingStatusLabel(l10n, status),
            tone: shippingStatusTone(status),
          ),
        ),
        if (carrier.isNotEmpty || tracking.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.shippingTrackingLine(carrier, tracking)),
        ],
        if (view.shippedAt != null)
          Text(
            l10n.shippingShippedOn(
              shortDate(context, view.shippedAt!.toLocal()),
            ),
          ),
        if (view.receivedAt != null)
          Text(
            l10n.shippingReceivedOn(
              shortDate(context, view.receivedAt!.toLocal()),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        if (widget.asCreator)
          ..._creator(l10n, status, address, busy)
        else
          ..._brand(l10n, status, address, busy),
        if (_addressSaved && !busy && action.failure == null) ...[
          const SizedBox(height: AppSpacing.sm),
          SuccessBanner(message: l10n.shippingAddressSaved),
        ],
        if (action.failure != null) ...[
          const SizedBox(height: AppSpacing.sm),
          FailureBanner(failure: action.failure),
        ],
      ],
    );
  }

  List<Widget> _creator(
    AppLocalizations l10n,
    ShippingStatus status,
    String address,
    bool busy,
  ) {
    return [
      if (status == ShippingStatus.TO_SHIP) ...[
        AppTextField(
          label: l10n.shippingAddressLabel,
          hint: l10n.shippingAddressHint,
          helperText: l10n.shippingAddressPrivacy,
          controller: _address,
          errorText: _addressError,
          maxLines: 4,
          enabled: !busy,
          keyboardType: TextInputType.streetAddress,
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: l10n.shippingAddressSave,
          expand: true,
          isLoading: busy,
          onPressed: () => unawaited(_saveAddress()),
        ),
        if (address.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(l10n.shippingWaitingProduct),
        ],
      ] else if (address.isNotEmpty) ...[
        Text(l10n.shippingAddressLabel, style: context.text.labelLarge),
        Text(address),
      ],
      if (status == ShippingStatus.SHIPPED ||
          status == ShippingStatus.DELIVERED) ...[
        const SizedBox(height: AppSpacing.md),
        Text(l10n.shippingReceivedHint),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.shippingReceivedAction,
          icon: Icons.inventory_2_outlined,
          expand: true,
          isLoading: busy,
          onPressed: () => unawaited(_actions.confirmReceived()),
        ),
      ],
      if (status == ShippingStatus.LOST) ...[
        const SizedBox(height: AppSpacing.sm),
        Text(l10n.shippingLostCreator),
      ],
    ];
  }

  List<Widget> _brand(
    AppLocalizations l10n,
    ShippingStatus status,
    String address,
    bool busy,
  ) {
    return [
      Text(l10n.shippingAddressLabel, style: context.text.labelLarge),
      Text(address.isEmpty ? l10n.shippingWaitingAddress : address),
      if (status == ShippingStatus.TO_SHIP && address.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          label: l10n.shippingCarrier,
          controller: _carrier,
          enabled: !busy,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppTextField(
          label: l10n.shippingTracking,
          controller: _tracking,
          errorText: _shipError,
          enabled: !busy,
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: l10n.shippingShipAction,
          icon: Icons.local_shipping_outlined,
          expand: true,
          isLoading: busy,
          onPressed: () => unawaited(_ship()),
        ),
      ],
      if (status == ShippingStatus.SHIPPED) ...[
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: l10n.shippingMarkDelivered,
          icon: Icons.inventory_outlined,
          expand: true,
          isLoading: busy,
          onPressed: () => unawaited(_actions.report(ShippingStatus.DELIVERED)),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.shippingMarkLost,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: busy ? null : () => unawaited(_lost()),
        ),
      ],
    ];
  }
}
