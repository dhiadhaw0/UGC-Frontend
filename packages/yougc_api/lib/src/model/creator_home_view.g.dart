// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creator_home_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatorHomeView _$CreatorHomeViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreatorHomeView', json, ($checkedConvert) {
      final val = CreatorHomeView(
        profileViewsLast7Days: $checkedConvert(
          'profileViewsLast7Days',
          (v) => (v as num?)?.toInt(),
        ),
        estimatedValidationDays: $checkedConvert(
          'estimatedValidationDays',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$CreatorHomeViewToJson(CreatorHomeView instance) =>
    <String, dynamic>{
      'profileViewsLast7Days': ?instance.profileViewsLast7Days,
      'estimatedValidationDays': ?instance.estimatedValidationDays,
    };
