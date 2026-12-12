//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'agency_payout_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyPayoutView {
  /// Returns a new [AgencyPayoutView] instance.
  AgencyPayoutView({

     this.id,

     this.bookingId,

     this.gross,

     this.platformFee,

     this.withholdingAmount,

     this.net,

     this.currency,

     this.releasedAt,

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
    
    name: r'gross',
    required: false,
    includeIfNull: false,
  )


  final num? gross;



  @JsonKey(
    
    name: r'platformFee',
    required: false,
    includeIfNull: false,
  )


  final num? platformFee;



  @JsonKey(
    
    name: r'withholdingAmount',
    required: false,
    includeIfNull: false,
  )


  final num? withholdingAmount;



  @JsonKey(
    
    name: r'net',
    required: false,
    includeIfNull: false,
  )


  final num? net;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'releasedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? releasedAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyPayoutView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.gross == gross &&
      other.platformFee == platformFee &&
      other.withholdingAmount == withholdingAmount &&
      other.net == net &&
      other.currency == currency &&
      other.releasedAt == releasedAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        gross.hashCode +
        platformFee.hashCode +
        withholdingAmount.hashCode +
        net.hashCode +
        currency.hashCode +
        releasedAt.hashCode +
        createdAt.hashCode;

  factory AgencyPayoutView.fromJson(Map<String, dynamic> json) => _$AgencyPayoutViewFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyPayoutViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

