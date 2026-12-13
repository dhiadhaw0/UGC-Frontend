// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_self_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminSelfView _$AdminSelfViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminSelfView', json, ($checkedConvert) {
      final val = AdminSelfView(
        userId: $checkedConvert('userId', (v) => v as String?),
        email: $checkedConvert('email', (v) => v as String?),
        role: $checkedConvert(
          'role',
          (v) => $enumDecodeNullable(
            _$AdminRoleEnumMap,
            v,
            unknownValue: AdminRole.unknownDefaultOpenApi,
          ),
        ),
        sections: $checkedConvert(
          'sections',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminSelfViewToJson(AdminSelfView instance) =>
    <String, dynamic>{
      'userId': ?instance.userId,
      'email': ?instance.email,
      'role': ?_$AdminRoleEnumMap[instance.role],
      'sections': ?instance.sections,
    };

const _$AdminRoleEnumMap = {
  AdminRole.SUPER: 'SUPER',
  AdminRole.SUPPORT: 'SUPPORT',
  AdminRole.FINANCE: 'FINANCE',
  AdminRole.MODERATION: 'MODERATION',
  AdminRole.unknownDefaultOpenApi: 'unknown_default_open_api',
};
