// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_home_support.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminHomeSupport _$AdminHomeSupportFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminHomeSupport', json, ($checkedConvert) {
      final val = AdminHomeSupport(
        ticketsAwaitingReply: $checkedConvert(
          'ticketsAwaitingReply',
          (v) => (v as num?)?.toInt(),
        ),
        mediationsOpen: $checkedConvert(
          'mediationsOpen',
          (v) => (v as num?)?.toInt(),
        ),
        averageFirstResponseHours: $checkedConvert(
          'averageFirstResponseHours',
          (v) => (v as num?)?.toDouble(),
        ),
        firstResponseSamples: $checkedConvert(
          'firstResponseSamples',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminHomeSupportToJson(AdminHomeSupport instance) =>
    <String, dynamic>{
      'ticketsAwaitingReply': ?instance.ticketsAwaitingReply,
      'mediationsOpen': ?instance.mediationsOpen,
      'averageFirstResponseHours': ?instance.averageFirstResponseHours,
      'firstResponseSamples': ?instance.firstResponseSamples,
    };
