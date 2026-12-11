// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RegisterRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['email', 'password', 'userType']);
      final val = RegisterRequest(
        email: $checkedConvert('email', (v) => v as String),
        password: $checkedConvert('password', (v) => v as String),
        userType: $checkedConvert(
          'userType',
          (v) => $enumDecode(
            _$UserTypeEnumMap,
            v,
            unknownValue: UserType.unknownDefaultOpenApi,
          ),
        ),
        firstName: $checkedConvert('firstName', (v) => v as String?),
        lastName: $checkedConvert('lastName', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        companyName: $checkedConvert('companyName', (v) => v as String?),
        displayName: $checkedConvert('displayName', (v) => v as String?),
        primaryRole: $checkedConvert(
          'primaryRole',
          (v) => $enumDecodeNullable(
            _$CreativeRoleEnumMap,
            v,
            unknownValue: CreativeRole.unknownDefaultOpenApi,
          ),
        ),
        locale: $checkedConvert('locale', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'firstName': ?instance.firstName,
      'lastName': ?instance.lastName,
      'phone': ?instance.phone,
      'companyName': ?instance.companyName,
      'displayName': ?instance.displayName,
      'primaryRole': ?_$CreativeRoleEnumMap[instance.primaryRole],
      'locale': ?instance.locale,
    };

const _$UserTypeEnumMap = {
  UserType.BRAND: 'BRAND',
  UserType.CREATOR: 'CREATOR',
  UserType.ADMIN: 'ADMIN',
  UserType.unknownDefaultOpenApi: 'unknown_default_open_api',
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
