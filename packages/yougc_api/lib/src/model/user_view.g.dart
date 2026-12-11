// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserView _$UserViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserView', json, ($checkedConvert) {
      final val = UserView(
        id: $checkedConvert('id', (v) => v as String?),
        email: $checkedConvert('email', (v) => v as String?),
        userType: $checkedConvert(
          'userType',
          (v) => $enumDecodeNullable(
            _$UserTypeEnumMap,
            v,
            unknownValue: UserType.unknownDefaultOpenApi,
          ),
        ),
        firstName: $checkedConvert('firstName', (v) => v as String?),
        lastName: $checkedConvert('lastName', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
        emailVerified: $checkedConvert('emailVerified', (v) => v as bool?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$AccountStatusEnumMap,
            v,
            unknownValue: AccountStatus.unknownDefaultOpenApi,
          ),
        ),
        lastLoginAt: $checkedConvert(
          'lastLoginAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserViewToJson(UserView instance) => <String, dynamic>{
  'id': ?instance.id,
  'email': ?instance.email,
  'userType': ?_$UserTypeEnumMap[instance.userType],
  'firstName': ?instance.firstName,
  'lastName': ?instance.lastName,
  'phone': ?instance.phone,
  'avatarUrl': ?instance.avatarUrl,
  'emailVerified': ?instance.emailVerified,
  'status': ?_$AccountStatusEnumMap[instance.status],
  'lastLoginAt': ?instance.lastLoginAt?.toIso8601String(),
  'createdAt': ?instance.createdAt?.toIso8601String(),
};

const _$UserTypeEnumMap = {
  UserType.BRAND: 'BRAND',
  UserType.CREATOR: 'CREATOR',
  UserType.ADMIN: 'ADMIN',
  UserType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$AccountStatusEnumMap = {
  AccountStatus.ACTIVE: 'ACTIVE',
  AccountStatus.SUSPENDED: 'SUSPENDED',
  AccountStatus.DELETED: 'DELETED',
  AccountStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
