//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/message_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'conversation_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ConversationView {
  /// Returns a new [ConversationView] instance.
  ConversationView({

     this.id,

     this.bookingId,

     this.ugcCampaignId,

     this.lastMessage,

     this.unreadCount,

     this.createdAt,

     this.quoteId,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'ugcCampaignId',
    required: false,
    includeIfNull: false,
  )


  final String? ugcCampaignId;



  @JsonKey(
    
    name: r'lastMessage',
    required: false,
    includeIfNull: false,
  )


  final MessageView? lastMessage;



  @JsonKey(
    
    name: r'unreadCount',
    required: false,
    includeIfNull: false,
  )


  final int? unreadCount;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'quoteId',
    required: false,
    includeIfNull: false,
  )


  final String? quoteId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ConversationView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.ugcCampaignId == ugcCampaignId &&
      other.lastMessage == lastMessage &&
      other.unreadCount == unreadCount &&
      other.createdAt == createdAt &&
      other.quoteId == quoteId;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        ugcCampaignId.hashCode +
        lastMessage.hashCode +
        unreadCount.hashCode +
        createdAt.hashCode +
        quoteId.hashCode;

  factory ConversationView.fromJson(Map<String, dynamic> json) => _$ConversationViewFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

