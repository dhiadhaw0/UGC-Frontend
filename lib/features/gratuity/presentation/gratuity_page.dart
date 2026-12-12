import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/core/payments/payment_sheet_service.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/booking/data/booking_repository.dart';
import 'package:yougc/features/gratuity/application/gratuity_providers.dart';
import 'package:yougc/features/gratuity/presentation/gratuity_section.dart';
import 'package:yougc/features/payment/application/pay_controller.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Remercier un créateur d'une réservation terminée (marque) : un pourboire
/// libre ou un bonus. Le montant est payé comme une réservation, puis versé au
/// créateur **aussitôt** (pas de séquestre) ; il est définitif.
class GratuityPage extends ConsumerWidget {
  const new({required this.bookingId, super.key});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.gratuityTitle)),
      body: AsyncValueView<BookingView>(
        value: ref.watch(bookingByIdProvider(bookingId)),
        onRetry: () => ref.invalidate(bookingByIdProvider(bookingId)),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (booking) => _Form(booking: booking),
      ),
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const new({required this.booking});

  final BookingView booking;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  final _message = TextEditingController();
  String? _creatorId;
  GratuityKind _kind = GratuityKind.TIP;
  GratuityDraft? _draft;

  /// Garde le contrôleur de paiement en vie dès le départ : sans écouteur, un
  /// provider `autoDispose` serait détruit pendant l'attente de la réponse.
  ProviderSubscription<PayState>? _keepAlive;

  @override
  void dispose() {
    _keepAlive?.close();
    _amount.dispose();
    _message.dispose();
    super.dispose();
  }

  List<BookingMemberView> get _team => [
    for (final m in widget.booking.members ?? const <BookingMemberView>[])
      if (m.inviteStatus == MemberInviteStatus.ACCEPTED &&
          m.replacedByMemberId == null &&
          m.creatorId != null)
        m,
  ];

  GratuityDraft? _buildDraft() {
    final creator =
        _creatorId ?? (_team.length == 1 ? _team.first.creatorId : null);
    final amount = FormValidators.parseMoney(_amount.text);
    final id = widget.booking.id;
    if (creator == null || amount == null || id == null) return null;
    final message = _message.text.trim();
    return GratuityDraft(
      bookingId: id,
      creatorId: creator,
      kind: _kind,
      amount: amount,
      message: message.isEmpty ? null : message,
    );
  }

  Future<void> _pay() async {
    final l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final draft = _buildDraft();
    if (draft == null) return;
    final locale = Localizations.localeOf(context).languageCode;
    final amount = formatMoney(
      draft.amount,
      currency: widget.booking.currency,
      locale: locale,
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.gratuityConfirmTitle),
        content: Text(l10n.gratuityConfirmBody(amount)),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          AppButton(
            label: l10n.gratuityConfirmAction,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _draft = draft);
    _keepAlive?.close();
    _keepAlive = ref.listenManual(
      gratuityPayControllerProvider(draft),
      (_, _) {},
    );
    await ref.read(gratuityPayControllerProvider(draft).notifier).pay();
    if (!mounted) return;
    if (ref.read(gratuityPayControllerProvider(draft)).phase ==
        PayPhase.succeeded) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.gratuityPaid)));
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final supported = ref.watch(paymentSheetServiceProvider).isSupported;
    final draft = _draft;
    final pay = draft == null
        ? const PayState()
        : ref.watch(gratuityPayControllerProvider(draft));
    final team = _team;
    final selected =
        _creatorId ?? (team.length == 1 ? team.first.creatorId : null);
    return Form(
      key: _formKey,
      child: FormLayout(
        header: Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
          child: Text(l10n.gratuityIntro, style: context.text.bodyMedium),
        ),
        footer: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Feedback(state: pay),
            if (pay.phase == PayPhase.confirming)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Text(l10n.payConfirming),
              ),
            if (!supported)
              Text(l10n.payUnsupported)
            else if (pay.phase == PayPhase.timedOut && draft != null)
              AppButton(
                label: l10n.payRecheck,
                expand: true,
                onPressed: () => unawaited(
                  ref
                      .read(gratuityPayControllerProvider(draft).notifier)
                      .recheck(),
                ),
              )
            else
              AppButton(
                label: switch (pay.phase) {
                  PayPhase.failed || PayPhase.canceled => l10n.commonRetry,
                  _ => l10n.gratuityPay,
                },
                icon: Icons.lock_outline,
                expand: true,
                isLoading: pay.isBusy,
                onPressed: pay.isBusy ? null : () => unawaited(_pay()),
              ),
          ],
        ),
        children: [
          FormSection(
            title: l10n.gratuitySectionWho,
            icon: Icons.favorite_border,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.gratuityCreator, style: context.text.titleSmall),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: [
                      for (final m in team)
                        ChoiceChip(
                          label: Text(m.displayName ?? ''),
                          selected: selected == m.creatorId,
                          onSelected: (_) =>
                              setState(() => _creatorId = m.creatorId),
                        ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.gratuityKind, style: context.text.titleSmall),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: [
                      for (final kind in [GratuityKind.TIP, GratuityKind.BONUS])
                        ChoiceChip(
                          label: Text(gratuityKindLabel(l10n, kind)),
                          selected: _kind == kind,
                          onSelected: (_) => setState(() => _kind = kind),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          FormSection(
            title: l10n.gratuitySectionAmount,
            icon: Icons.payments_outlined,
            children: [
              AppTextField(
                label: l10n.gratuityAmount,
                helperText: widget.booking.currency,
                controller: _amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: validatorFor(l10n, FormValidators.requiredMoney),
              ),
              AppTextField(
                label: l10n.fieldOptional(l10n.gratuityMessage),
                controller: _message,
                maxLines: 3,
                maxLength: 300,
                validator: validatorFor(
                  l10n,
                  (v) => FormValidators.optionalText(v, maxLength: 300),
                ),
              ),
              Text(l10n.gratuityFinal, style: context.text.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}

class _Feedback extends StatelessWidget {
  const new({required this.state});

  final PayState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = switch (state.phase) {
      PayPhase.canceled => l10n.payCanceled,
      PayPhase.timedOut => l10n.payTimedOut,
      PayPhase.failed when state.failure == null => l10n.payFailed,
      _ => null,
    };
    final failure = state.phase == PayPhase.failed ? state.failure : null;
    if (text == null && failure == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: FailureBannerMessage(
        message:
            text ??
            (failure!.code == 'PAYMENT_UNSUPPORTED'
                ? l10n.payUnsupported
                : failureMessage(l10n, failure)),
      ),
    );
  }
}
