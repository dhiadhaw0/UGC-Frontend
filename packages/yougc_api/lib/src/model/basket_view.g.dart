// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BasketView _$BasketViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BasketView', json, ($checkedConvert) {
      final val = BasketView(
        team: $checkedConvert(
          'team',
          (v) =>
              v == null ? null : TeamView.fromJson(v as Map<String, dynamic>),
        ),
        briefBudget: $checkedConvert('briefBudget', (v) => v as num?),
        remaining: $checkedConvert('remaining', (v) => v as num?),
        withinBudget: $checkedConvert('withinBudget', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$BasketViewToJson(BasketView instance) =>
    <String, dynamic>{
      'team': ?instance.team?.toJson(),
      'briefBudget': ?instance.briefBudget,
      'remaining': ?instance.remaining,
      'withinBudget': ?instance.withinBudget,
    };
