// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_payment_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignPaymentView _$CampaignPaymentViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignPaymentView', json, ($checkedConvert) {
      final val = CampaignPaymentView(
        id: $checkedConvert('id', (v) => v as String?),
        campaignId: $checkedConvert('campaignId', (v) => v as String?),
        amount: $checkedConvert('amount', (v) => v as num?),
        platformFee: $checkedConvert('platformFee', (v) => v as num?),
        currency: $checkedConvert('currency', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$PaymentStatusEnumMap,
            v,
            unknownValue: PaymentStatus.unknownDefaultOpenApi,
          ),
        ),
        paidAt: $checkedConvert(
          'paidAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        escrowBalance: $checkedConvert('escrowBalance', (v) => v as num?),
        splits: $checkedConvert(
          'splits',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => CampaignSplitView.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignPaymentViewToJson(
  CampaignPaymentView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'campaignId': ?instance.campaignId,
  'amount': ?instance.amount,
  'platformFee': ?instance.platformFee,
  'currency': ?instance.currency,
  'status': ?_$PaymentStatusEnumMap[instance.status],
  'paidAt': ?instance.paidAt?.toIso8601String(),
  'escrowBalance': ?instance.escrowBalance,
  'splits': ?instance.splits?.map((e) => e.toJson()).toList(),
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.PENDING: 'PENDING',
  PaymentStatus.ESCROWED: 'ESCROWED',
  PaymentStatus.PARTIALLY_RELEASED: 'PARTIALLY_RELEASED',
  PaymentStatus.RELEASED: 'RELEASED',
  PaymentStatus.REFUNDED: 'REFUNDED',
  PaymentStatus.FAILED: 'FAILED',
  PaymentStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
