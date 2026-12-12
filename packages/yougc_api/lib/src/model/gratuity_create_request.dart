//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/gratuity_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gratuity_create_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GratuityCreateRequest {
  /// Returns a new [GratuityCreateRequest] instance.
  GratuityCreateRequest({

    required  this.creatorId,

    required  this.kind,

    required  this.amount,

     this.message,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: true,
    includeIfNull: false,
  )


  final String creatorId;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  unknownEnumValue: GratuityKind.unknownDefaultOpenApi,
  )


  final GratuityKind kind;



          // minimum: 0.001
  @JsonKey(
    
    name: r'amount',
    required: true,
    includeIfNull: false,
  )


  final num amount;



  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GratuityCreateRequest &&
      other.creatorId == creatorId &&
      other.kind == kind &&
      other.amount == amount &&
      other.message == message;

    @override
    int get hashCode =>
        creatorId.hashCode +
        kind.hashCode +
        amount.hashCode +
        message.hashCode;

  factory GratuityCreateRequest.fromJson(Map<String, dynamic> json) => _$GratuityCreateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GratuityCreateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

