//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'earnings_total.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EarningsTotal {
  /// Returns a new [EarningsTotal] instance.
  EarningsTotal({

     this.currency,

     this.inEscrow,

     this.released,

     this.platformFees,

     this.refunded,

     this.withheld,
  });

  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'inEscrow',
    required: false,
    includeIfNull: false,
  )


  final num? inEscrow;



  @JsonKey(
    
    name: r'released',
    required: false,
    includeIfNull: false,
  )


  final num? released;



  @JsonKey(
    
    name: r'platformFees',
    required: false,
    includeIfNull: false,
  )


  final num? platformFees;



  @JsonKey(
    
    name: r'refunded',
    required: false,
    includeIfNull: false,
  )


  final num? refunded;



  @JsonKey(
    
    name: r'withheld',
    required: false,
    includeIfNull: false,
  )


  final num? withheld;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EarningsTotal &&
      other.currency == currency &&
      other.inEscrow == inEscrow &&
      other.released == released &&
      other.platformFees == platformFees &&
      other.refunded == refunded &&
      other.withheld == withheld;

    @override
    int get hashCode =>
        currency.hashCode +
        inEscrow.hashCode +
        released.hashCode +
        platformFees.hashCode +
        refunded.hashCode +
        withheld.hashCode;

  factory EarningsTotal.fromJson(Map<String, dynamic> json) => _$EarningsTotalFromJson(json);

  Map<String, dynamic> toJson() => _$EarningsTotalToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

