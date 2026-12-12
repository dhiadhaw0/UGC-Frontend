// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketRequest _$SupportTicketRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SupportTicketRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['category', 'subject', 'body']);
  final val = SupportTicketRequest(
    category: $checkedConvert(
      'category',
      (v) => $enumDecode(
        _$SupportCategoryEnumMap,
        v,
        unknownValue: SupportCategory.unknownDefaultOpenApi,
      ),
    ),
    subject: $checkedConvert('subject', (v) => v as String),
    body: $checkedConvert('body', (v) => v as String),
    bookingId: $checkedConvert('bookingId', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$SupportTicketRequestToJson(
  SupportTicketRequest instance,
) => <String, dynamic>{
  'category': _$SupportCategoryEnumMap[instance.category]!,
  'subject': instance.subject,
  'body': instance.body,
  'bookingId': ?instance.bookingId,
};

const _$SupportCategoryEnumMap = {
  SupportCategory.GENERAL: 'GENERAL',
  SupportCategory.PAYMENT: 'PAYMENT',
  SupportCategory.ACCOUNT: 'ACCOUNT',
  SupportCategory.TECHNICAL: 'TECHNICAL',
  SupportCategory.MEDIATION: 'MEDIATION',
  SupportCategory.unknownDefaultOpenApi: 'unknown_default_open_api',
};
