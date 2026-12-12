// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InvoiceView _$InvoiceViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('InvoiceView', json, ($checkedConvert) {
  final val = InvoiceView(
    id: $checkedConvert('id', (v) => v as String?),
    number: $checkedConvert('number', (v) => v as String?),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecodeNullable(
        _$InvoiceKindEnumMap,
        v,
        unknownValue: InvoiceKind.unknownDefaultOpenApi,
      ),
    ),
    issuedAt: $checkedConvert(
      'issuedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    currency: $checkedConvert('currency', (v) => v as String?),
    gross: $checkedConvert('gross', (v) => v as num?),
    commissionTtc: $checkedConvert('commissionTtc', (v) => v as num?),
    commissionHt: $checkedConvert('commissionHt', (v) => v as num?),
    vatPercent: $checkedConvert('vatPercent', (v) => v as num?),
    vatAmount: $checkedConvert('vatAmount', (v) => v as num?),
    netPaid: $checkedConvert('netPaid', (v) => v as num?),
    withholdingPercent: $checkedConvert('withholdingPercent', (v) => v as num?),
    withholdingAmount: $checkedConvert('withholdingAmount', (v) => v as num?),
    description: $checkedConvert('description', (v) => v as String?),
    issuerName: $checkedConvert('issuerName', (v) => v as String?),
    issuerTaxId: $checkedConvert('issuerTaxId', (v) => v as String?),
    recipientName: $checkedConvert('recipientName', (v) => v as String?),
    recipientTaxId: $checkedConvert('recipientTaxId', (v) => v as String?),
    recipientAddress: $checkedConvert('recipientAddress', (v) => v as String?),
    bookingId: $checkedConvert('bookingId', (v) => v as String?),
    ugcCampaignId: $checkedConvert('ugcCampaignId', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$InvoiceViewToJson(InvoiceView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'number': ?instance.number,
      'kind': ?_$InvoiceKindEnumMap[instance.kind],
      'issuedAt': ?instance.issuedAt?.toIso8601String(),
      'currency': ?instance.currency,
      'gross': ?instance.gross,
      'commissionTtc': ?instance.commissionTtc,
      'commissionHt': ?instance.commissionHt,
      'vatPercent': ?instance.vatPercent,
      'vatAmount': ?instance.vatAmount,
      'netPaid': ?instance.netPaid,
      'withholdingPercent': ?instance.withholdingPercent,
      'withholdingAmount': ?instance.withholdingAmount,
      'description': ?instance.description,
      'issuerName': ?instance.issuerName,
      'issuerTaxId': ?instance.issuerTaxId,
      'recipientName': ?instance.recipientName,
      'recipientTaxId': ?instance.recipientTaxId,
      'recipientAddress': ?instance.recipientAddress,
      'bookingId': ?instance.bookingId,
      'ugcCampaignId': ?instance.ugcCampaignId,
    };

const _$InvoiceKindEnumMap = {
  InvoiceKind.COMMISSION_INVOICE: 'COMMISSION_INVOICE',
  InvoiceKind.PAYOUT_STATEMENT: 'PAYOUT_STATEMENT',
  InvoiceKind.WITHHOLDING_CERTIFICATE: 'WITHHOLDING_CERTIFICATE',
  InvoiceKind.unknownDefaultOpenApi: 'unknown_default_open_api',
};
