// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserRow _$AdminUserRowFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminUserRow', json, ($checkedConvert) {
      final val = AdminUserRow(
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
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(
            _$AccountStatusEnumMap,
            v,
            unknownValue: AccountStatus.unknownDefaultOpenApi,
          ),
        ),
        displayName: $checkedConvert('displayName', (v) => v as String?),
        adminRole: $checkedConvert(
          'adminRole',
          (v) => $enumDecodeNullable(
            _$AdminRoleEnumMap,
            v,
            unknownValue: AdminRole.unknownDefaultOpenApi,
          ),
        ),
        emailVerified: $checkedConvert('emailVerified', (v) => v as bool?),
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

Map<String, dynamic> _$AdminUserRowToJson(AdminUserRow instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'email': ?instance.email,
      'userType': ?_$UserTypeEnumMap[instance.userType],
      'status': ?_$AccountStatusEnumMap[instance.status],
      'displayName': ?instance.displayName,
      'adminRole': ?_$AdminRoleEnumMap[instance.adminRole],
      'emailVerified': ?instance.emailVerified,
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

const _$AdminRoleEnumMap = {
  AdminRole.SUPER: 'SUPER',
  AdminRole.SUPPORT: 'SUPPORT',
  AdminRole.FINANCE: 'FINANCE',
  AdminRole.MODERATION: 'MODERATION',
  AdminRole.unknownDefaultOpenApi: 'unknown_default_open_api',
};
