// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterResponse _$RegisterResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RegisterResponse', json, ($checkedConvert) {
      final val = RegisterResponse(
        userId: $checkedConvert('userId', (v) => v as String?),
        email: $checkedConvert('email', (v) => v as String?),
        userType: $checkedConvert(
          'userType',
          (v) => $enumDecodeNullable(
            _$UserTypeEnumMap,
            v,
            unknownValue: UserType.unknownDefaultOpenApi,
          ),
        ),
        emailVerificationRequired: $checkedConvert(
          'emailVerificationRequired',
          (v) => v as bool?,
        ),
      );
      return val;
    });

Map<String, dynamic> _$RegisterResponseToJson(RegisterResponse instance) =>
    <String, dynamic>{
      'userId': ?instance.userId,
      'email': ?instance.email,
      'userType': ?_$UserTypeEnumMap[instance.userType],
      'emailVerificationRequired': ?instance.emailVerificationRequired,
    };

const _$UserTypeEnumMap = {
  UserType.BRAND: 'BRAND',
  UserType.CREATOR: 'CREATOR',
  UserType.ADMIN: 'ADMIN',
  UserType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
