// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earning_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarningItem _$EarningItemFromJson(Map<String, dynamic> json) => $checkedCreate(
  'EarningItem',
  json,
  ($checkedConvert) {
    final val = EarningItem(
      splitId: $checkedConvert('splitId', (v) => v as String?),
      source_: $checkedConvert(
        'source',
        (v) => $enumDecodeNullable(
          _$EarningSourceEnumMap,
          v,
          unknownValue: EarningSource.unknownDefaultOpenApi,
        ),
      ),
      bookingId: $checkedConvert('bookingId', (v) => v as String?),
      campaignId: $checkedConvert('campaignId', (v) => v as String?),
      campaignName: $checkedConvert('campaignName', (v) => v as String?),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(
          _$SplitStatusEnumMap,
          v,
          unknownValue: SplitStatus.unknownDefaultOpenApi,
        ),
      ),
      amount: $checkedConvert('amount', (v) => v as num?),
      platformFee: $checkedConvert('platformFee', (v) => v as num?),
      withholdingAmount: $checkedConvert('withholdingAmount', (v) => v as num?),
      netAmount: $checkedConvert('netAmount', (v) => v as num?),
      currency: $checkedConvert('currency', (v) => v as String?),
      releasedAt: $checkedConvert(
        'releasedAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      createdAt: $checkedConvert(
        'createdAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'source_': 'source'},
);

Map<String, dynamic> _$EarningItemToJson(EarningItem instance) =>
    <String, dynamic>{
      'splitId': ?instance.splitId,
      'source': ?_$EarningSourceEnumMap[instance.source_],
      'bookingId': ?instance.bookingId,
      'campaignId': ?instance.campaignId,
      'campaignName': ?instance.campaignName,
      'status': ?_$SplitStatusEnumMap[instance.status],
      'amount': ?instance.amount,
      'platformFee': ?instance.platformFee,
      'withholdingAmount': ?instance.withholdingAmount,
      'netAmount': ?instance.netAmount,
      'currency': ?instance.currency,
      'releasedAt': ?instance.releasedAt?.toIso8601String(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
    };

const _$EarningSourceEnumMap = {
  EarningSource.BOOKING: 'BOOKING',
  EarningSource.CAMPAIGN: 'CAMPAIGN',
  EarningSource.GRATUITY: 'GRATUITY',
  EarningSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$SplitStatusEnumMap = {
  SplitStatus.PENDING: 'PENDING',
  SplitStatus.RELEASED: 'RELEASED',
  SplitStatus.REFUNDED: 'REFUNDED',
  SplitStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
