// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserDetail _$AdminUserDetailFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminUserDetail', json, ($checkedConvert) {
      final val = AdminUserDetail(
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
        firstName: $checkedConvert('firstName', (v) => v as String?),
        lastName: $checkedConvert('lastName', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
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
        creatorId: $checkedConvert('creatorId', (v) => v as String?),
        verificationStatus: $checkedConvert(
          'verificationStatus',
          (v) => $enumDecodeNullable(
            _$VerificationStatusEnumMap,
            v,
            unknownValue: VerificationStatus.unknownDefaultOpenApi,
          ),
        ),
        brandId: $checkedConvert('brandId', (v) => v as String?),
        history: $checkedConvert(
          'history',
          (v) => (v as List<dynamic>?)
              ?.map((e) => UserStatusEntry.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminUserDetailToJson(AdminUserDetail instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'email': ?instance.email,
      'userType': ?_$UserTypeEnumMap[instance.userType],
      'status': ?_$AccountStatusEnumMap[instance.status],
      'displayName': ?instance.displayName,
      'firstName': ?instance.firstName,
      'lastName': ?instance.lastName,
      'phone': ?instance.phone,
      'adminRole': ?_$AdminRoleEnumMap[instance.adminRole],
      'emailVerified': ?instance.emailVerified,
      'lastLoginAt': ?instance.lastLoginAt?.toIso8601String(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'creatorId': ?instance.creatorId,
      'verificationStatus':
          ?_$VerificationStatusEnumMap[instance.verificationStatus],
      'brandId': ?instance.brandId,
      'history': ?instance.history?.map((e) => e.toJson()).toList(),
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

const _$VerificationStatusEnumMap = {
  VerificationStatus.PENDING: 'PENDING',
  VerificationStatus.VERIFIED: 'VERIFIED',
  VerificationStatus.REJECTED: 'REJECTED',
  VerificationStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
