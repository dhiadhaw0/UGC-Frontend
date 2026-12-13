// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_home_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandHomeView _$BrandHomeViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BrandHomeView', json, ($checkedConvert) {
      final val = BrandHomeView(
        todo: $checkedConvert(
          'todo',
          (v) => v == null
              ? null
              : BrandTodoCounts.fromJson(v as Map<String, dynamic>),
        ),
        nextDeadline: $checkedConvert(
          'nextDeadline',
          (v) => v == null
              ? null
              : HomeNextDeadline.fromJson(v as Map<String, dynamic>),
        ),
        escrow: $checkedConvert(
          'escrow',
          (v) => (v as List<dynamic>?)
              ?.map((e) => PerformanceMoney.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        escrowPayments: $checkedConvert(
          'escrowPayments',
          (v) => (v as num?)?.toInt(),
        ),
        liveCampaign: $checkedConvert(
          'liveCampaign',
          (v) => v == null
              ? null
              : HomeLiveCampaign.fromJson(v as Map<String, dynamic>),
        ),
        bestContent: $checkedConvert(
          'bestContent',
          (v) => v == null
              ? null
              : HomeBestContent.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BrandHomeViewToJson(BrandHomeView instance) =>
    <String, dynamic>{
      'todo': ?instance.todo?.toJson(),
      'nextDeadline': ?instance.nextDeadline?.toJson(),
      'escrow': ?instance.escrow?.map((e) => e.toJson()).toList(),
      'escrowPayments': ?instance.escrowPayments,
      'liveCampaign': ?instance.liveCampaign?.toJson(),
      'bestContent': ?instance.bestContent?.toJson(),
    };
