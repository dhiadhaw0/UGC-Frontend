// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_device_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterDeviceRequest _$RegisterDeviceRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RegisterDeviceRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['token', 'platform']);
  final val = RegisterDeviceRequest(
    token: $checkedConvert('token', (v) => v as String),
    platform: $checkedConvert(
      'platform',
      (v) => $enumDecode(
        _$DevicePlatformEnumMap,
        v,
        unknownValue: DevicePlatform.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$RegisterDeviceRequestToJson(
  RegisterDeviceRequest instance,
) => <String, dynamic>{
  'token': instance.token,
  'platform': _$DevicePlatformEnumMap[instance.platform]!,
};

const _$DevicePlatformEnumMap = {
  DevicePlatform.IOS: 'IOS',
  DevicePlatform.ANDROID: 'ANDROID',
  DevicePlatform.WEB: 'WEB',
  DevicePlatform.unknownDefaultOpenApi: 'unknown_default_open_api',
};
