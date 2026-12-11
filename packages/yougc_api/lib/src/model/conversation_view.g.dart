// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversationView _$ConversationViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ConversationView', json, ($checkedConvert) {
  final val = ConversationView(
    id: $checkedConvert('id', (v) => v as String?),
    bookingId: $checkedConvert('bookingId', (v) => v as String?),
    ugcCampaignId: $checkedConvert('ugcCampaignId', (v) => v as String?),
    lastMessage: $checkedConvert(
      'lastMessage',
      (v) => v == null ? null : MessageView.fromJson(v as Map<String, dynamic>),
    ),
    unreadCount: $checkedConvert('unreadCount', (v) => (v as num?)?.toInt()),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    quoteId: $checkedConvert('quoteId', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$ConversationViewToJson(ConversationView instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'bookingId': ?instance.bookingId,
      'ugcCampaignId': ?instance.ugcCampaignId,
      'lastMessage': ?instance.lastMessage?.toJson(),
      'unreadCount': ?instance.unreadCount,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'quoteId': ?instance.quoteId,
    };
