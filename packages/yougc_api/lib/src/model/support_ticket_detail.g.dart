// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketDetail _$SupportTicketDetailFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SupportTicketDetail', json, ($checkedConvert) {
      final val = SupportTicketDetail(
        ticket: $checkedConvert(
          'ticket',
          (v) => v == null
              ? null
              : SupportTicketSummary.fromJson(v as Map<String, dynamic>),
        ),
        messages: $checkedConvert(
          'messages',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => SupportMessageView.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        canReply: $checkedConvert('canReply', (v) => v as bool?),
        canClose: $checkedConvert('canClose', (v) => v as bool?),
        canReopen: $checkedConvert('canReopen', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$SupportTicketDetailToJson(
  SupportTicketDetail instance,
) => <String, dynamic>{
  'ticket': ?instance.ticket?.toJson(),
  'messages': ?instance.messages?.map((e) => e.toJson()).toList(),
  'canReply': ?instance.canReply,
  'canClose': ?instance.canClose,
  'canReopen': ?instance.canReopen,
};
