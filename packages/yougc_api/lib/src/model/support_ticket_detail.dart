//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/support_message_view.dart';
import 'package:yougc_api/src/model/support_ticket_summary.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_detail.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketDetail {
  /// Returns a new [SupportTicketDetail] instance.
  SupportTicketDetail({

     this.ticket,

     this.messages,

     this.canReply,

     this.canClose,

     this.canReopen,
  });

  @JsonKey(
    
    name: r'ticket',
    required: false,
    includeIfNull: false,
  )


  final SupportTicketSummary? ticket;



  @JsonKey(
    
    name: r'messages',
    required: false,
    includeIfNull: false,
  )


  final List<SupportMessageView>? messages;



  @JsonKey(
    
    name: r'canReply',
    required: false,
    includeIfNull: false,
  )


  final bool? canReply;



  @JsonKey(
    
    name: r'canClose',
    required: false,
    includeIfNull: false,
  )


  final bool? canClose;



  @JsonKey(
    
    name: r'canReopen',
    required: false,
    includeIfNull: false,
  )


  final bool? canReopen;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketDetail &&
      other.ticket == ticket &&
      other.messages == messages &&
      other.canReply == canReply &&
      other.canClose == canClose &&
      other.canReopen == canReopen;

    @override
    int get hashCode =>
        ticket.hashCode +
        messages.hashCode +
        canReply.hashCode +
        canClose.hashCode +
        canReopen.hashCode;

  factory SupportTicketDetail.fromJson(Map<String, dynamic> json) => _$SupportTicketDetailFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketDetailToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

