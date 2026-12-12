// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketSummary _$SupportTicketSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SupportTicketSummary', json, ($checkedConvert) {
  final val = SupportTicketSummary(
    id: $checkedConvert('id', (v) => v as String?),
    category: $checkedConvert(
      'category',
      (v) => $enumDecodeNullable(
        _$SupportCategoryEnumMap,
        v,
        unknownValue: SupportCategory.unknownDefaultOpenApi,
      ),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecodeNullable(
        _$SupportStatusEnumMap,
        v,
        unknownValue: SupportStatus.unknownDefaultOpenApi,
      ),
    ),
    subject: $checkedConvert('subject', (v) => v as String?),
    bookingId: $checkedConvert('bookingId', (v) => v as String?),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    lastMessageAt: $checkedConvert(
      'lastMessageAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    lastStaffReplyAt: $checkedConvert(
      'lastStaffReplyAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    requesterEmail: $checkedConvert('requesterEmail', (v) => v as String?),
    requesterType: $checkedConvert(
      'requesterType',
      (v) => $enumDecodeNullable(
        _$UserTypeEnumMap,
        v,
        unknownValue: UserType.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$SupportTicketSummaryToJson(
  SupportTicketSummary instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'category': ?_$SupportCategoryEnumMap[instance.category],
  'status': ?_$SupportStatusEnumMap[instance.status],
  'subject': ?instance.subject,
  'bookingId': ?instance.bookingId,
  'createdAt': ?instance.createdAt?.toIso8601String(),
  'lastMessageAt': ?instance.lastMessageAt?.toIso8601String(),
  'lastStaffReplyAt': ?instance.lastStaffReplyAt?.toIso8601String(),
  'requesterEmail': ?instance.requesterEmail,
  'requesterType': ?_$UserTypeEnumMap[instance.requesterType],
};

const _$SupportCategoryEnumMap = {
  SupportCategory.GENERAL: 'GENERAL',
  SupportCategory.PAYMENT: 'PAYMENT',
  SupportCategory.ACCOUNT: 'ACCOUNT',
  SupportCategory.TECHNICAL: 'TECHNICAL',
  SupportCategory.MEDIATION: 'MEDIATION',
  SupportCategory.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$SupportStatusEnumMap = {
  SupportStatus.OPEN: 'OPEN',
  SupportStatus.ANSWERED: 'ANSWERED',
  SupportStatus.CLOSED: 'CLOSED',
  SupportStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$UserTypeEnumMap = {
  UserType.BRAND: 'BRAND',
  UserType.CREATOR: 'CREATOR',
  UserType.ADMIN: 'ADMIN',
  UserType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
