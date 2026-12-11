// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuoteRequest _$QuoteRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('QuoteRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['creatorId', 'title', 'description'],
      );
      final val = QuoteRequest(
        creatorId: $checkedConvert('creatorId', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        description: $checkedConvert('description', (v) => v as String),
        budgetHint: $checkedConvert('budgetHint', (v) => v as num?),
      );
      return val;
    });

Map<String, dynamic> _$QuoteRequestToJson(QuoteRequest instance) =>
    <String, dynamic>{
      'creatorId': instance.creatorId,
      'title': instance.title,
      'description': instance.description,
      'budgetHint': ?instance.budgetHint,
    };
