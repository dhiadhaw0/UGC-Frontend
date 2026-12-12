//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/support_status.dart';
import 'package:yougc_api/src/model/support_category.dart';
import 'package:yougc_api/src/model/user_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_summary.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketSummary {
  /// Returns a new [SupportTicketSummary] instance.
  SupportTicketSummary({

     this.id,

     this.category,

     this.status,

     this.subject,

     this.bookingId,

     this.createdAt,

     this.lastMessageAt,

     this.lastStaffReplyAt,

     this.requesterEmail,

     this.requesterType,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'category',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SupportCategory.unknownDefaultOpenApi,
  )


  final SupportCategory? category;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SupportStatus.unknownDefaultOpenApi,
  )


  final SupportStatus? status;



  @JsonKey(
    
    name: r'subject',
    required: false,
    includeIfNull: false,
  )


  final String? subject;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'lastMessageAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastMessageAt;



  @JsonKey(
    
    name: r'lastStaffReplyAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastStaffReplyAt;



  @JsonKey(
    
    name: r'requesterEmail',
    required: false,
    includeIfNull: false,
  )


  final String? requesterEmail;



  @JsonKey(
    
    name: r'requesterType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: UserType.unknownDefaultOpenApi,
  )


  final UserType? requesterType;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketSummary &&
      other.id == id &&
      other.category == category &&
      other.status == status &&
      other.subject == subject &&
      other.bookingId == bookingId &&
      other.createdAt == createdAt &&
      other.lastMessageAt == lastMessageAt &&
      other.lastStaffReplyAt == lastStaffReplyAt &&
      other.requesterEmail == requesterEmail &&
      other.requesterType == requesterType;

    @override
    int get hashCode =>
        id.hashCode +
        category.hashCode +
        status.hashCode +
        subject.hashCode +
        bookingId.hashCode +
        createdAt.hashCode +
        lastMessageAt.hashCode +
        lastStaffReplyAt.hashCode +
        requesterEmail.hashCode +
        requesterType.hashCode;

  factory SupportTicketSummary.fromJson(Map<String, dynamic> json) => _$SupportTicketSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

