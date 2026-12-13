// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_administrator_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateAdministratorRequest _$CreateAdministratorRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('CreateAdministratorRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['email', 'password', 'role']);
  final val = CreateAdministratorRequest(
    email: $checkedConvert('email', (v) => v as String),
    password: $checkedConvert('password', (v) => v as String),
    firstName: $checkedConvert('firstName', (v) => v as String?),
    lastName: $checkedConvert('lastName', (v) => v as String?),
    role: $checkedConvert(
      'role',
      (v) => $enumDecode(
        _$AdminRoleEnumMap,
        v,
        unknownValue: AdminRole.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$CreateAdministratorRequestToJson(
  CreateAdministratorRequest instance,
) => <String, dynamic>{
  'email': instance.email,
  'password': instance.password,
  'firstName': ?instance.firstName,
  'lastName': ?instance.lastName,
  'role': _$AdminRoleEnumMap[instance.role]!,
};

const _$AdminRoleEnumMap = {
  AdminRole.SUPER: 'SUPER',
  AdminRole.SUPPORT: 'SUPPORT',
  AdminRole.FINANCE: 'FINANCE',
  AdminRole.MODERATION: 'MODERATION',
  AdminRole.unknownDefaultOpenApi: 'unknown_default_open_api',
};
