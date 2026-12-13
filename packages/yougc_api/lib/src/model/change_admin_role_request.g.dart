// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_admin_role_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeAdminRoleRequest _$ChangeAdminRoleRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ChangeAdminRoleRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['role']);
  final val = ChangeAdminRoleRequest(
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

Map<String, dynamic> _$ChangeAdminRoleRequestToJson(
  ChangeAdminRoleRequest instance,
) => <String, dynamic>{'role': _$AdminRoleEnumMap[instance.role]!};

const _$AdminRoleEnumMap = {
  AdminRole.SUPER: 'SUPER',
  AdminRole.SUPPORT: 'SUPPORT',
  AdminRole.FINANCE: 'FINANCE',
  AdminRole.MODERATION: 'MODERATION',
  AdminRole.unknownDefaultOpenApi: 'unknown_default_open_api',
};
