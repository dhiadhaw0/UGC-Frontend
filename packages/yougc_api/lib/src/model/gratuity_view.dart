//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/gratuity_status.dart';
import 'package:yougc_api/src/model/gratuity_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gratuity_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GratuityView {
  /// Returns a new [GratuityView] instance.
  GratuityView({

     this.id,

     this.bookingId,

     this.creatorId,

     this.creatorName,

     this.kind,

     this.amount,

     this.currency,

     this.message,

     this.status,

     this.paidAt,

     this.createdAt,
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
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'creatorName',
    required: false,
    includeIfNull: false,
  )


  final String? creatorName;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: GratuityKind.unknownDefaultOpenApi,
  )


  final GratuityKind? kind;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'message',
    required: false,
    includeIfNull: false,
  )


  final String? message;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: GratuityStatus.unknownDefaultOpenApi,
  )


  final GratuityStatus? status;



  @JsonKey(
    
    name: r'paidAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? paidAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GratuityView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.creatorId == creatorId &&
      other.creatorName == creatorName &&
      other.kind == kind &&
      other.amount == amount &&
      other.currency == currency &&
      other.message == message &&
      other.status == status &&
      other.paidAt == paidAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        creatorId.hashCode +
        creatorName.hashCode +
        kind.hashCode +
        amount.hashCode +
        currency.hashCode +
        message.hashCode +
        status.hashCode +
        paidAt.hashCode +
        createdAt.hashCode;

  factory GratuityView.fromJson(Map<String, dynamic> json) => _$GratuityViewFromJson(json);

  Map<String, dynamic> toJson() => _$GratuityViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

