// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basket_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BasketRequest _$BasketRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BasketRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['members']);
      final val = BasketRequest(
        members: $checkedConvert(
          'members',
          (v) => (v as List<dynamic>)
              .map((e) => MemberSelection.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BasketRequestToJson(BasketRequest instance) =>
    <String, dynamic>{
      'members': instance.members.map((e) => e.toJson()).toList(),
    };
