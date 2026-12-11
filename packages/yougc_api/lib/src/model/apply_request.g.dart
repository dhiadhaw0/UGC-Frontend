// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplyRequest _$ApplyRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ApplyRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['price', 'deliveryDays', 'message']);
  final val = ApplyRequest(
    price: $checkedConvert('price', (v) => v as num),
    deliveryDays: $checkedConvert('deliveryDays', (v) => (v as num).toInt()),
    message: $checkedConvert('message', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$ApplyRequestToJson(ApplyRequest instance) =>
    <String, dynamic>{
      'price': instance.price,
      'deliveryDays': instance.deliveryDays,
      'message': instance.message,
    };
