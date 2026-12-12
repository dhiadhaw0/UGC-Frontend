import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/app/routes.dart';
import 'package:yougc/core/format/money.dart';
import 'package:yougc/core/pagination/paged.dart';
import 'package:yougc/core/pagination/paged_notifier.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/filter_chip_bar.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/paged_list_view.dart';
import 'package:yougc/design_system/components/status_badge.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/invoices/application/invoices_providers.dart';
import 'package:yougc/features/marketplace/presentation/marketplace_widgets.dart';
import 'package:yougc/features/matching/presentation/proposals_page.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Factures de commission et relevés de paiement. Le créateur lit les siens ;
/// l'admin ([admin]) les lit tous. Montants, TVA et numéros viennent du
/// serveur : l'écran n'additionne et ne calcule rien.
class InvoicesPage extends ConsumerStatefulWidget {
  const new({this.admin = false, super.key});

  final bool admin;

  @override
  ConsumerState<InvoicesPage> createState() => _InvoicesPageState();
}

class _InvoicesPageState extends ConsumerState<InvoicesPage> {
  InvoiceKind? _kind;

  AsyncNotifierProvider<PagedNotifier<InvoiceView>, Paged<InvoiceView>>
  get _provider =>
      widget.admin ? adminInvoicesProvider(_kind) : myInvoicesProvider(_kind);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final actions = ref.watch(invoiceActionsProvider);
    final value = ref.watch(_provider);

    Future<void> download(InvoiceView invoice) async {
      final saved = await ref
          .read(invoiceActionsProvider.notifier)
          .downloadPdf(invoice);
      if (saved && context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.invoicePdfSaved)));
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.admin ? l10n.adminInvoicesTitle : l10n.invoicesTitle,
        ),
        actions: [
          if (!widget.admin)
            IconButton(
              icon: const Icon(Icons.badge_outlined),
              tooltip: l10n.billingTitle,
              onPressed: () =>
                  unawaited(context.push(AppRoutes.creatorBilling)),
            ),
        ],
      ),
      body: PagedListView<InvoiceView>(
        value: value,
        onRetry: () => ref.invalidate(_provider),
        onLoadMore: () => unawaited(ref.read(_provider.notifier).fetchMore()),
        emptyMessage: l10n.invoicesEmpty,
        emptyIcon: Icons.receipt_long_outlined,
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!widget.admin)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  0,
                ),
                child: Text(l10n.invoicesIntro),
              ),
            FilterChipBar<InvoiceKind?>(
              selected: _kind,
              onSelected: (kind) => setState(() => _kind = kind),
              options: [
                (null, l10n.invoicesFilterAll),
                (InvoiceKind.COMMISSION_INVOICE, l10n.invoicesFilterInvoices),
                (InvoiceKind.PAYOUT_STATEMENT, l10n.invoicesFilterStatements),
                (
                  InvoiceKind.WITHHOLDING_CERTIFICATE,
                  l10n.invoicesFilterCertificates,
                ),
              ],
            ),
            if (actions.failure != null)
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.lg,
                ),
                child: FailureBanner(failure: actions.failure),
              ),
          ],
        ),
        itemBuilder: (context, invoice, index) => _InvoiceCard(
          invoice: invoice,
          index: index,
          busy: actions.isSubmitting,
          onDownload: () => unawaited(download(invoice)),
        ),
      ),
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  const new({
    required this.invoice,
    required this.index,
    required this.busy,
    required this.onDownload,
  });

  final InvoiceView invoice;
  final int index;
  final bool busy;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    String money(num? value) =>
        formatMoney(value ?? 0, currency: invoice.currency, locale: locale);
    final kind = invoice.kind;
    final isInvoice = kind == InvoiceKind.COMMISSION_INVOICE;
    final isCertificate = kind == InvoiceKind.WITHHOLDING_CERTIFICATE;
    final withheld = invoice.withholdingAmount ?? 0;
    final issued = invoice.issuedAt;
    final vat = invoice.vatPercent;
    return MarketCard(
      index: index,
      title: invoice.number ?? '',
      badge: StatusBadge(
        label: isInvoice
            ? l10n.invoiceKindInvoice
            : isCertificate
            ? l10n.invoiceKindCertificate
            : l10n.invoiceKindStatement,
        tone: isInvoice || isCertificate
            ? StatusTone.accent
            : StatusTone.neutral,
      ),
      subtitle: invoice.description,
      details: [
        if (issued != null) l10n.invoiceIssuedOn(shortDate(context, issued)),
        if (invoice.recipientName != null)
          '${l10n.invoiceRecipient} : ${invoice.recipientName}',
        // Facture : la commission détaillée (HT, TVA, TTC) ; relevé : la part,
        // la commission retenue et le net versé. Tout vient du serveur.
        if (isInvoice) ...[
          '${l10n.invoiceCommissionHt} : ${money(invoice.commissionHt)}',
          '${l10n.invoiceVatLine('${vat ?? 0}')} : ${money(invoice.vatAmount)}',
          '${l10n.invoiceCommissionTtc} : ${money(invoice.commissionTtc)}',
        ] else if (isCertificate) ...[
          '${l10n.invoiceGross} : ${money(invoice.gross)}',
          '${l10n.invoiceWithholdingLine('${invoice.withholdingPercent ?? 0}')} : ${money(invoice.withholdingAmount)}',
          '${l10n.invoiceNetPaid} : ${money(invoice.netPaid)}',
          l10n.invoiceCertificateNote,
        ] else ...[
          '${l10n.invoiceGross} : ${money(invoice.gross)}',
          '${l10n.invoiceCommissionWithheld} : ${money(invoice.commissionTtc)}',
          if (withheld > 0)
            '${l10n.invoiceWithholdingLine('${invoice.withholdingPercent ?? 0}')} : ${money(invoice.withholdingAmount)}',
          '${l10n.invoiceNetPaid} : ${money(invoice.netPaid)}',
          l10n.invoiceStatementNote,
        ],
      ],
      actions: [
        AppButton(
          label: l10n.invoicePdf,
          icon: Icons.picture_as_pdf_outlined,
          variant: AppButtonVariant.text,
          isLoading: busy,
          onPressed: busy ? null : onDownload,
        ),
      ],
    );
  }
}
