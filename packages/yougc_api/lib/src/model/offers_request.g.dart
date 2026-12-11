// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offers_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OffersRequest _$OffersRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OffersRequest', json, ($checkedConvert) {
      final val = OffersRequest(
        campaignCreatorIds: $checkedConvert(
          'campaignCreatorIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$OffersRequestToJson(OffersRequest instance) =>
    <String, dynamic>{'campaignCreatorIds': ?instance.campaignCreatorIds};
