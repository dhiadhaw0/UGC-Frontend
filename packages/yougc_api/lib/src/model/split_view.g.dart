// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'split_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SplitView _$SplitViewFromJson(Map<String, dynamic> json) => $checkedCreate(
  'SplitView',
  json,
  ($checkedConvert) {
    final val = SplitView(
      id: $checkedConvert('id', (v) => v as String?),
      creatorId: $checkedConvert('creatorId', (v) => v as String?),
      bookingMemberId: $checkedConvert('bookingMemberId', (v) => v as String?),
      amount: $checkedConvert('amount', (v) => v as num?),
      platformFee: $checkedConvert('platformFee', (v) => v as num?),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(
          _$SplitStatusEnumMap,
          v,
          unknownValue: SplitStatus.unknownDefaultOpenApi,
        ),
      ),
      releasedAt: $checkedConvert(
        'releasedAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$SplitViewToJson(SplitView instance) => <String, dynamic>{
  'id': ?instance.id,
  'creatorId': ?instance.creatorId,
  'bookingMemberId': ?instance.bookingMemberId,
  'amount': ?instance.amount,
  'platformFee': ?instance.platformFee,
  'status': ?_$SplitStatusEnumMap[instance.status],
  'releasedAt': ?instance.releasedAt?.toIso8601String(),
};

const _$SplitStatusEnumMap = {
  SplitStatus.PENDING: 'PENDING',
  SplitStatus.RELEASED: 'RELEASED',
  SplitStatus.REFUNDED: 'REFUNDED',
  SplitStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
