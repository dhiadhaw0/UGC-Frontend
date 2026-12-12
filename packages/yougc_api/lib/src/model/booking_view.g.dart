// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingView _$BookingViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('BookingView', json, ($checkedConvert) {
  final val = BookingView(
    id: $checkedConvert('id', (v) => v as String?),
    briefId: $checkedConvert('briefId', (v) => v as String?),
    brandId: $checkedConvert('brandId', (v) => v as String?),
    suggestedTeamId: $checkedConvert('suggestedTeamId', (v) => v as String?),
    campaignProposalId: $checkedConvert(
      'campaignProposalId',
      (v) => v as String?,
    ),
    bookingMode: $checkedConvert(
      'bookingMode',
      (v) => $enumDecodeNullable(
        _$BookingModeEnumMap,
        v,
        unknownValue: BookingMode.unknownDefaultOpenApi,
      ),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$BookingStatusEnumMap,
        v,
        unknownValue: BookingStatus.unknownDefaultOpenApi,
      ),
    ),
    totalCost: $checkedConvert('totalCost', (v) => v as num?),
    currency: $checkedConvert('currency', (v) => v as String?),
    platformFee: $checkedConvert('platformFee', (v) => v as num?),
    shootDate: $checkedConvert(
      'shootDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    shootLocation: $checkedConvert('shootLocation', (v) => v as String?),
    members: $checkedConvert(
      'members',
      (v) => (v as List<dynamic>?)
          ?.map((e) => BookingMemberView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    unfilledRoles: $checkedConvert(
      'unfilledRoles',
      (v) => (v as List<dynamic>?)
          ?.map((e) => $enumDecode(_$CreativeRoleEnumMap, e, unknownValue: CreativeRole.unknownDefaultOpenApi))
          .toList(),
    ),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    title: $checkedConvert('title', (v) => v as String?),
    deliveryDays: $checkedConvert('deliveryDays', (v) => (v as num?)?.toInt()),
    sourceType: $checkedConvert(
      'sourceType',
      (v) => $enumDecodeNullable(
        _$BookingSourceEnumMap,
        v,
        unknownValue: BookingSource.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$BookingViewToJson(BookingView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'briefId': ?instance.briefId,
      'brandId': ?instance.brandId,
      'suggestedTeamId': ?instance.suggestedTeamId,
      'campaignProposalId': ?instance.campaignProposalId,
      'bookingMode': ?_$BookingModeEnumMap[instance.bookingMode],
      'status': ?_$BookingStatusEnumMap[instance.status],
      'totalCost': ?instance.totalCost,
      'currency': ?instance.currency,
      'platformFee': ?instance.platformFee,
      'shootDate': ?instance.shootDate?.toIso8601String(),
      'shootLocation': ?instance.shootLocation,
      'members': ?instance.members?.map((e) => e.toJson()).toList(),
      'unfilledRoles': ?instance.unfilledRoles
          ?.map((e) => _$CreativeRoleEnumMap[e]!)
          .toList(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'title': ?instance.title,
      'deliveryDays': ?instance.deliveryDays,
      'sourceType': ?_$BookingSourceEnumMap[instance.sourceType],
    };

const _$BookingModeEnumMap = {
  BookingMode.BUILD: 'BUILD',
  BookingMode.SUGGEST: 'SUGGEST',
  BookingMode.CURATED: 'CURATED',
  BookingMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$BookingStatusEnumMap = {
  BookingStatus.PENDING: 'PENDING',
  BookingStatus.CONFIRMED: 'CONFIRMED',
  BookingStatus.IN_PROGRESS: 'IN_PROGRESS',
  BookingStatus.DELIVERED: 'DELIVERED',
  BookingStatus.COMPLETED: 'COMPLETED',
  BookingStatus.CANCELLED: 'CANCELLED',
  BookingStatus.DISPUTED: 'DISPUTED',
  BookingStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$CreativeRoleEnumMap = {
  CreativeRole.PHOTOGRAPHER: 'PHOTOGRAPHER',
  CreativeRole.VIDEOGRAPHER: 'VIDEOGRAPHER',
  CreativeRole.MODEL: 'MODEL',
  CreativeRole.MUA: 'MUA',
  CreativeRole.STYLIST: 'STYLIST',
  CreativeRole.DA: 'DA',
  CreativeRole.AUDIO: 'AUDIO',
  CreativeRole.EDITOR: 'EDITOR',
  CreativeRole.PRODUCER: 'PRODUCER',
  CreativeRole.UGC_CREATOR: 'UGC_CREATOR',
  CreativeRole.STUDIO: 'STUDIO',
  CreativeRole.MARKETING_STRATEGIST: 'MARKETING_STRATEGIST',
  CreativeRole.COMMUNITY_MANAGER: 'COMMUNITY_MANAGER',
  CreativeRole.COPYWRITER: 'COPYWRITER',
  CreativeRole.GRAPHIC_DESIGNER: 'GRAPHIC_DESIGNER',
  CreativeRole.MOTION_DESIGNER: 'MOTION_DESIGNER',
  CreativeRole.SEO_SPECIALIST: 'SEO_SPECIALIST',
  CreativeRole.PAID_ADS: 'PAID_ADS',
  CreativeRole.PR_INFLUENCE: 'PR_INFLUENCE',
  CreativeRole.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$BookingSourceEnumMap = {
  BookingSource.BRIEF: 'BRIEF',
  BookingSource.JOB: 'JOB',
  BookingSource.GIG: 'GIG',
  BookingSource.QUOTE: 'QUOTE',
  BookingSource.RETAINER: 'RETAINER',
  BookingSource.unknownDefaultOpenApi: 'unknown_default_open_api',
};
