import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/auth/app_user.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/confirm_dialog.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/auth/application/current_user.dart';
import 'package:yougc/features/marketplace/application/marketplace_actions.dart';
import 'package:yougc/features/marketplace/application/marketplace_providers.dart';
import 'package:yougc/features/marketplace/domain/marketplace_labels.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart'
    show shortDate;
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Un devis (`/brand/quotes/:id`, `/creator/quotes/:id`) : la demande, l'offre
/// du créateur, et la discussion (chat). La marque accepte, refuse ou retire ;
/// le créateur fait ou refait une offre. Accepter crée la réservation, que la
/// marque règle ensuite en séquestre.
class QuoteDetailPage extends ConsumerWidget {
  const new({required this.quoteId, super.key});

  final String quoteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentRoleProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.quoteDetailTitle)),
      body: AsyncValueView<QuoteView>(
        value: ref.watch(quoteByIdProvider(quoteId)),
        onRetry: () => ref.invalidate(quoteByIdProvider(quoteId)),
        errorMessage: (e) =>
            isNotFoundFailure(e) ? l10n.quoteNotFound : errorMessageOf(l10n, e),
        data: (quote) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(quoteByIdProvider(quoteId));
            await ref.read(quoteByIdProvider(quoteId).future);
          },
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppBreakpoints.contentMax,
                  ),
                  child: role == AppRole.creator
                      ? _CreatorView(quote: quote)
                      : _BrandView(quote: quote),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Demande et offre en cours, communes aux deux rôles.
class _QuoteSummary extends StatelessWidget {
  const new({required this.quote, required this.isCreator});

  final QuoteView quote;
  final bool isCreator;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final status = quote.status ?? QuoteStatus.unknownDefaultOpenApi;
    final price = quote.price;
    final days = quote.deliveryDays;
    final expires = quote.offerExpiresAt;
    final hint = quote.budgetHint;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        quote.title ?? '',
                        style: context.text.titleLarge,
                      ),
                    ),
                    StatusBadge(
                      label: quoteStatusLabel(l10n, status),
                      tone: quoteStatusTone(status),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                if (isCreator && quote.brandName != null)
                  MarketFact(
                    icon: Icons.business_rounded,
                    text: quote.brandName!,
                  ),
                if (!isCreator && quote.creator != null)
                  MarketCreatorRow(creator: quote.creator!),
                if (hint != null)
                  MarketFact(
                    icon: Icons.payments_outlined,
                    text: l10n.quoteBudgetHintLine(
                      formatMoney(
                        hint,
                        currency: quote.currency,
                        locale: locale,
                      ),
                    ),
                  ),
                const SizedBox(height: AppSpacing.sm),
                Text(quote.description ?? '', style: context.text.bodyLarge),
              ],
            ),
          ),
        ),
        if (price != null) ...[
          MarketSectionTitle(l10n.quoteOfferTitle),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    formatMoney(
                      price,
                      currency: quote.currency,
                      locale: locale,
                    ),
                    style: context.text.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (days != null)
                    MarketFact(
                      icon: Icons.schedule_rounded,
                      text: l10n.marketDeliveryDays(days),
                    ),
                  if (expires != null && status == QuoteStatus.OFFERED)
                    MarketFact(
                      icon: Icons.hourglass_bottom_rounded,
                      text: l10n.quoteValidUntil(shortDate(context, expires)),
                    ),
                  if (status == QuoteStatus.EXPIRED)
                    MarketFact(
                      icon: Icons.hourglass_disabled_rounded,
                      text: l10n.quoteExpiredNote,
                    ),
                  if (quote.offerMessage != null &&
                      quote.offerMessage!.isNotEmpty)
                    Text(quote.offerMessage!, style: context.text.bodyLarge),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Boutons « Discuter » et « Voir la réservation », s'il y a lieu.
List<Widget> _links(
  BuildContext context,
  QuoteView quote, {
  required bool isCreator,
}) {
  final l10n = AppLocalizations.of(context);
  final conversationId = quote.conversationId;
  final bookingId = quote.bookingId;
  return [
    if (conversationId != null)
      AppButton(
        label: l10n.quoteOpenChat,
        icon: Icons.chat_bubble_outline_rounded,
        variant: AppButtonVariant.secondary,
        onPressed: () =>
            unawaited(context.push(AppRoutes.chatOf(conversationId))),
      ),
    if (bookingId != null)
      AppButton(
        label: l10n.marketOpenBooking,
        icon: Icons.event_note_outlined,
        onPressed: () => unawaited(
          context.push(
            isCreator
                ? AppRoutes.creatorBooking(bookingId)
                : AppRoutes.brandBooking(bookingId),
          ),
        ),
      ),
  ];
}

// ------------------------------------------------------------------- marque

class _BrandView extends ConsumerStatefulWidget {
  const new({required this.quote});

  final QuoteView quote;

  @override
  ConsumerState<_BrandView> createState() => _BrandViewState();
}

class _BrandViewState extends ConsumerState<_BrandView>
    with ResetMarketplaceActions {
  MarketplaceActions get _actions =>
      ref.read(marketplaceActionsProvider.notifier);

  Future<void> _accept() async {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final quote = widget.quote;
    final id = quote.id;
    final price = quote.price;
    if (id == null || price == null) return;
    final ok = await showConfirmDialog(
      context,
      title: l10n.quoteAcceptConfirmTitle,
      body: l10n.quoteAcceptConfirmBody(
        formatMoney(price, currency: quote.currency, locale: locale),
      ),
      confirmLabel: l10n.quoteAccept,
    );
    if (!ok || !mounted) return;
    final accepted = await _actions.acceptQuote(id);
    final bookingId = accepted?.bookingId;
    if (accepted != null && bookingId != null && mounted) {
      unawaited(context.push(AppRoutes.brandBooking(bookingId)));
    }
  }

  Future<void> _end({required bool withdraw}) async {
    final l10n = AppLocalizations.of(context);
    final id = widget.quote.id;
    if (id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: withdraw
          ? l10n.quoteWithdrawConfirmTitle
          : l10n.quoteDeclineConfirmTitle,
      body: withdraw
          ? l10n.quoteWithdrawConfirmBody
          : l10n.quoteDeclineConfirmBody,
      confirmLabel: withdraw ? l10n.quoteWithdraw : l10n.quoteDecline,
      destructive: true,
    );
    if (!ok || !mounted) return;
    if (withdraw) {
      await _actions.withdrawQuote(id);
    } else {
      await _actions.declineQuote(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final quote = widget.quote;
    final status = quote.status;
    final busy = state.isSubmitting;
    final offered = status == QuoteStatus.OFFERED;
    final waiting = status == QuoteStatus.REQUESTED;
    final expired = status == QuoteStatus.EXPIRED;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _QuoteSummary(quote: quote, isCreator: false),
        if (waiting)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.lg),
            child: Text(
              l10n.quoteWaitingForOffer,
              style: context.text.bodyMedium,
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            if (offered)
              AppButton(
                label: l10n.quoteAccept,
                icon: Icons.check_rounded,
                onPressed: busy ? null : () => unawaited(_accept()),
              ),
            ..._links(context, quote, isCreator: false),
            if (offered)
              AppButton(
                label: l10n.quoteDecline,
                variant: AppButtonVariant.text,
                onPressed: busy ? null : () => unawaited(_end(withdraw: false)),
              ),
            if (waiting || expired || offered)
              AppButton(
                label: l10n.quoteWithdraw,
                variant: AppButtonVariant.text,
                onPressed: busy ? null : () => unawaited(_end(withdraw: true)),
              ),
          ],
        ),
        if (state.failure != null) ...[
          const SizedBox(height: AppSpacing.md),
          FailureBanner(failure: state.failure),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------- créateur

class _CreatorView extends ConsumerStatefulWidget {
  const new({required this.quote});

  final QuoteView quote;

  @override
  ConsumerState<_CreatorView> createState() => _CreatorViewState();
}

class _CreatorViewState extends ConsumerState<_CreatorView>
    with ResetMarketplaceActions {
  final _formKey = GlobalKey<FormState>();
  late final _price = TextEditingController(
    text: moneyInputText(widget.quote.price),
  );
  late final _days = TextEditingController(
    text: widget.quote.deliveryDays?.toString() ?? '',
  );
  late final _message = TextEditingController(text: widget.quote.offerMessage);
  final _validDays = TextEditingController(text: '7');

  @override
  void dispose() {
    _price.dispose();
    _days.dispose();
    _message.dispose();
    _validDays.dispose();
    super.dispose();
  }

  Future<void> _offer() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final id = widget.quote.id;
    final price = FormValidators.parseMoney(_price.text);
    final days = int.tryParse(_days.text.trim());
    if (id == null || price == null || days == null) return;
    final message = _message.text.trim();
    final sent = await ref
        .read(marketplaceActionsProvider.notifier)
        .offerQuote(
          id,
          QuoteOfferRequest(
            price: price,
            deliveryDays: days,
            message: message.isEmpty ? null : message,
            validDays: int.tryParse(_validDays.text.trim()),
          ),
        );
    if (sent != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).quoteOfferSent)),
      );
    }
  }

  Future<void> _decline() async {
    final l10n = AppLocalizations.of(context);
    final id = widget.quote.id;
    if (id == null) return;
    final ok = await showConfirmDialog(
      context,
      title: l10n.quoteDeclineConfirmTitle,
      body: l10n.quoteDeclineCreatorConfirmBody,
      confirmLabel: l10n.quoteDecline,
      destructive: true,
    );
    if (ok && mounted) {
      await ref.read(marketplaceActionsProvider.notifier).declineQuote(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(marketplaceActionsProvider);
    final failure = state.failure;
    String? server(String field) => serverFieldError(l10n, failure, field);
    final quote = widget.quote;
    final status = quote.status;
    final canOffer =
        status == QuoteStatus.REQUESTED ||
        status == QuoteStatus.OFFERED ||
        status == QuoteStatus.EXPIRED;
    final reoffer = status != QuoteStatus.REQUESTED;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _QuoteSummary(quote: quote, isCreator: true),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: _links(context, quote, isCreator: true),
        ),
        if (canOffer)
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MarketSectionTitle(
                  reoffer ? l10n.quoteOfferEditTitle : l10n.quoteOfferFormTitle,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: l10n.applyFieldPrice,
                        controller: _price,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputAction: TextInputAction.next,
                        validator: validatorFor(
                          l10n,
                          FormValidators.requiredMoney,
                        ),
                        errorText: server('price'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: AppTextField(
                        label: l10n.applyFieldDays,
                        controller: _days,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        validator: validatorFor(
                          l10n,
                          FormValidators.requiredInt,
                        ),
                        errorText: server('deliveryDays'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.fieldOptional(l10n.quoteOfferMessage),
                  controller: _message,
                  maxLines: 4,
                  maxLength: 2000,
                  keyboardType: TextInputType.multiline,
                  errorText: server('message'),
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: l10n.quoteOfferValidDays,
                  helperText: l10n.quoteOfferValidDaysHint,
                  controller: _validDays,
                  keyboardType: TextInputType.number,
                  validator: validatorFor(
                    l10n,
                    (v) => FormValidators.requiredInt(v, max: 30),
                  ),
                  errorText: server('validDays'),
                ),
                const SizedBox(height: AppSpacing.lg),
                FailureBanner(failure: failure),
                if (failure != null) const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: reoffer ? l10n.quoteOfferResend : l10n.quoteOfferSend,
                  isLoading: state.isSubmitting,
                  expand: true,
                  onPressed: () => unawaited(_offer()),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l10n.quoteDecline,
                  variant: AppButtonVariant.text,
                  onPressed: state.isSubmitting
                      ? null
                      : () => unawaited(_decline()),
                ),
              ],
            ),
          )
        else if (failure != null) ...[
          const SizedBox(height: AppSpacing.md),
          FailureBanner(failure: failure),
        ],
      ],
    );
  }
}
