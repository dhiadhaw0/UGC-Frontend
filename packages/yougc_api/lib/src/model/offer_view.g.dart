// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offer_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfferView _$OfferViewFromJson(Map<String, dynamic> json) => $checkedCreate(
  'OfferView',
  json,
  ($checkedConvert) {
    final val = OfferView(
      campaignCreatorId: $checkedConvert(
        'campaignCreatorId',
        (v) => v as String?,
      ),
      campaignId: $checkedConvert('campaignId', (v) => v as String?),
      campaignName: $checkedConvert('campaignName', (v) => v as String?),
      brandName: $checkedConvert('brandName', (v) => v as String?),
      objective: $checkedConvert(
        'objective',
        (v) => $enumDecodeNullable(
          _$CampaignObjectiveEnumMap,
          v,
          unknownValue: CampaignObjective.unknownDefaultOpenApi,
        ),
      ),
      productType: $checkedConvert('productType', (v) => v as String?),
      tone: $checkedConvert('tone', (v) => v as String?),
      briefText: $checkedConvert('briefText', (v) => v as String?),
      briefGuidelines: $checkedConvert('briefGuidelines', (v) => v as String?),
      price: $checkedConvert('price', (v) => v as num?),
      status: $checkedConvert(
        'status',
        (v) => $enumDecodeNullable(
          _$CreatorCampaignStatusEnumMap,
          v,
          unknownValue: CreatorCampaignStatus.unknownDefaultOpenApi,
        ),
      ),
      shipsProduct: $checkedConvert('shipsProduct', (v) => v as bool?),
      startDate: $checkedConvert(
        'startDate',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      endDate: $checkedConvert(
        'endDate',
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
      deliveryDeadline: $checkedConvert(
        'deliveryDeadline',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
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
  },
);

Map<String, dynamic> _$OfferViewToJson(OfferView instance) => <String, dynamic>{
  'campaignCreatorId': ?instance.campaignCreatorId,
  'campaignId': ?instance.campaignId,
  'campaignName': ?instance.campaignName,
  'brandName': ?instance.brandName,
  'objective': ?_$CampaignObjectiveEnumMap[instance.objective],
  'productType': ?instance.productType,
  'tone': ?instance.tone,
  'briefText': ?instance.briefText,
  'briefGuidelines': ?instance.briefGuidelines,
  'price': ?instance.price,
  'status': ?_$CreatorCampaignStatusEnumMap[instance.status],
  'shipsProduct': ?instance.shipsProduct,
  'startDate': ?instance.startDate?.toIso8601String(),
  'endDate': ?instance.endDate?.toIso8601String(),
  'offeredAt': ?instance.offeredAt?.toIso8601String(),
  'offerExpiresAt': ?instance.offerExpiresAt?.toIso8601String(),
  'deliveryDeadline': ?instance.deliveryDeadline?.toIso8601String(),
  'shippingStatus': ?_$ShippingStatusEnumMap[instance.shippingStatus],
};

const _$CampaignObjectiveEnumMap = {
  CampaignObjective.AWARENESS: 'AWARENESS',
  CampaignObjective.UGC_CREATION: 'UGC_CREATION',
  CampaignObjective.CONVERSIONS: 'CONVERSIONS',
  CampaignObjective.EVENT: 'EVENT',
  CampaignObjective.PRODUCT_SEEDING: 'PRODUCT_SEEDING',
  CampaignObjective.unknownDefaultOpenApi: 'unknown_default_open_api',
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
