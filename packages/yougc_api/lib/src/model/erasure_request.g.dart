// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'erasure_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErasureRequest _$ErasureRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ErasureRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['password']);
      final val = ErasureRequest(
        password: $checkedConvert('password', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$ErasureRequestToJson(ErasureRequest instance) =>
    <String, dynamic>{'password': instance.password};
