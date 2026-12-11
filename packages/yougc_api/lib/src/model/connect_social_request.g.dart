// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connect_social_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConnectSocialRequest _$ConnectSocialRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ConnectSocialRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['accessToken']);
  final val = ConnectSocialRequest(
    accessToken: $checkedConvert('accessToken', (v) => v as String),
    refreshToken: $checkedConvert('refreshToken', (v) => v as String?),
    expiresInSeconds: $checkedConvert(
      'expiresInSeconds',
      (v) => (v as num?)?.toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ConnectSocialRequestToJson(
  ConnectSocialRequest instance,
) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': ?instance.refreshToken,
  'expiresInSeconds': ?instance.expiresInSeconds,
};
