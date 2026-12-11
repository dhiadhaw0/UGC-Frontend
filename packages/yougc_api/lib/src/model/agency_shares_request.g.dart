// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_shares_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencySharesRequest _$AgencySharesRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AgencySharesRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['shares']);
      final val = AgencySharesRequest(
        shares: $checkedConvert(
          'shares',
          (v) => (v as List<dynamic>)
              .map(
                (e) => AgencyShareRequest.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AgencySharesRequestToJson(
  AgencySharesRequest instance,
) => <String, dynamic>{
  'shares': instance.shares.map((e) => e.toJson()).toList(),
};
