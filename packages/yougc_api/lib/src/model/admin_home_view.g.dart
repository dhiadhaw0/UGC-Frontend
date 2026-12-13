// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeView _$AdminHomeViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeView', json, ($checkedConvert) {
      final val = AdminHomeView(
        role: $checkedConvert(
          'role',
          (v) => $enumDecodeNullable(
            _$AdminRoleEnumMap,
            v,
            unknownValue: AdminRole.unknownDefaultOpenApi,
          ),
        ),
        alerts: $checkedConvert(
          'alerts',
          (v) => v == null
              ? null
              : AdminHomeAlerts.fromJson(v as Map<String, dynamic>),
        ),
        finance: $checkedConvert(
          'finance',
          (v) => v == null
              ? null
              : AdminHomeFinance.fromJson(v as Map<String, dynamic>),
        ),
        moderation: $checkedConvert(
          'moderation',
          (v) => v == null
              ? null
              : AdminHomeModeration.fromJson(v as Map<String, dynamic>),
        ),
        support: $checkedConvert(
          'support',
          (v) => v == null
              ? null
              : AdminHomeSupport.fromJson(v as Map<String, dynamic>),
        ),
        growth: $checkedConvert(
          'growth',
          (v) => v == null
              ? null
              : AdminHomeGrowth.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeViewToJson(AdminHomeView instance) =>
    <String, dynamic>{
      'role': ?_$AdminRoleEnumMap[instance.role],
      'alerts': ?instance.alerts?.toJson(),
      'finance': ?instance.finance?.toJson(),
      'moderation': ?instance.moderation?.toJson(),
      'support': ?instance.support?.toJson(),
      'growth': ?instance.growth?.toJson(),
    };

const _$AdminRoleEnumMap = {
  AdminRole.SUPER: 'SUPER',
  AdminRole.SUPPORT: 'SUPPORT',
  AdminRole.FINANCE: 'FINANCE',
  AdminRole.MODERATION: 'MODERATION',
  AdminRole.unknownDefaultOpenApi: 'unknown_default_open_api',
};
