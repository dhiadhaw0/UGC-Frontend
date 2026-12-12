//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/support_category.dart';
import 'package:json_annotation/json_annotation.dart';

part 'support_ticket_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SupportTicketRequest {
  /// Returns a new [SupportTicketRequest] instance.
  SupportTicketRequest({

    required  this.category,

    required  this.subject,

    required  this.body,

     this.bookingId,
  });

  @JsonKey(
    
    name: r'category',
    required: true,
    includeIfNull: false,
  unknownEnumValue: SupportCategory.unknownDefaultOpenApi,
  )


  final SupportCategory category;



  @JsonKey(
    
    name: r'subject',
    required: true,
    includeIfNull: false,
  )


  final String subject;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SupportTicketRequest &&
      other.category == category &&
      other.subject == subject &&
      other.body == body &&
      other.bookingId == bookingId;

    @override
    int get hashCode =>
        category.hashCode +
        subject.hashCode +
        body.hashCode +
        bookingId.hashCode;

  factory SupportTicketRequest.fromJson(Map<String, dynamic> json) => _$SupportTicketRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SupportTicketRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

