// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_delivery_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitDeliveryRequest _$SubmitDeliveryRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SubmitDeliveryRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['files']);
  final val = SubmitDeliveryRequest(
    files: $checkedConvert(
      'files',
      (v) => (v as List<dynamic>)
          .map((e) => DeliveryFileRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$SubmitDeliveryRequestToJson(
  SubmitDeliveryRequest instance,
) => <String, dynamic>{'files': instance.files.map((e) => e.toJson()).toList()};
