// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_creator_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CampaignCreatorView _$CampaignCreatorViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CampaignCreatorView', json, ($checkedConvert) {
      final val = CampaignCreatorView(
        id: $checkedConvert('id', (v) => v as String?),
        campaignId: $checkedConvert('campaignId', (v) => v as String?),
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        displayName: $checkedConvert('displayName', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$CreatorCampaignStatusEnumMap,
            v,
            unknownValue: CreatorCampaignStatus.unknownDefaultOpenApi,
          ),
        ),
        price: $checkedConvert('price', (v) => v as num?),
        estimatedViews: $checkedConvert(
          'estimatedViews',
          (v) => (v as num?)?.toInt(),
        ),
        brandFitScore: $checkedConvert(
          'brandFitScore',
          (v) => (v as num?)?.toDouble(),
        ),
        deliveryDeadline: $checkedConvert(
          'deliveryDeadline',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        offerQueuedAt: $checkedConvert(
          'offerQueuedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        offeredAt: $checkedConvert(
          'offeredAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        offerExpiresAt: $checkedConvert(
          'offerExpiresAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        respondedAt: $checkedConvert(
          'respondedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        replacedById: $checkedConvert('replacedById', (v) => v as String?),
        shippingStatus: $checkedConvert(
          'shippingStatus',
          (v) => $enumDecodeNullable(
            _$ShippingStatusEnumMap,
            v,
            unknownValue: ShippingStatus.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CampaignCreatorViewToJson(
  CampaignCreatorView instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'campaignId': ?instance.campaignId,
  'creatorId': ?instance.creatorId,
  'displayName': ?instance.displayName,
  'status': ?_$CreatorCampaignStatusEnumMap[instance.status],
  'price': ?instance.price,
  'estimatedViews': ?instance.estimatedViews,
  'brandFitScore': ?instance.brandFitScore,
  'deliveryDeadline': ?instance.deliveryDeadline?.toIso8601String(),
  'offerQueuedAt': ?instance.offerQueuedAt?.toIso8601String(),
  'offeredAt': ?instance.offeredAt?.toIso8601String(),
  'offerExpiresAt': ?instance.offerExpiresAt?.toIso8601String(),
  'respondedAt': ?instance.respondedAt?.toIso8601String(),
  'replacedById': ?instance.replacedById,
  'shippingStatus': ?_$ShippingStatusEnumMap[instance.shippingStatus],
};

const _$CreatorCampaignStatusEnumMap = {
  CreatorCampaignStatus.PENDING: 'PENDING',
  CreatorCampaignStatus.ACCEPTED: 'ACCEPTED',
  CreatorCampaignStatus.DECLINED: 'DECLINED',
  CreatorCampaignStatus.REPLACED: 'REPLACED',
  CreatorCampaignStatus.DELIVERED: 'DELIVERED',
  CreatorCampaignStatus.PAID: 'PAID',
  CreatorCampaignStatus.REMOVED: 'REMOVED',
  CreatorCampaignStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ShippingStatusEnumMap = {
  ShippingStatus.TO_SHIP: 'TO_SHIP',
  ShippingStatus.SHIPPED: 'SHIPPED',
  ShippingStatus.DELIVERED: 'DELIVERED',
  ShippingStatus.RECEIVED: 'RECEIVED',
  ShippingStatus.LOST: 'LOST',
  ShippingStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
