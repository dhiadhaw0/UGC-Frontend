//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'public_stats_money.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublicStatsMoney {
  /// Returns a new [PublicStatsMoney] instance.
  PublicStatsMoney({

     this.currency,

     this.amount,
  });

  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublicStatsMoney &&
      other.currency == currency &&
      other.amount == amount;

    @override
    int get hashCode =>
        currency.hashCode +
        amount.hashCode;

  factory PublicStatsMoney.fromJson(Map<String, dynamic> json) => _$PublicStatsMoneyFromJson(json);

  Map<String, dynamic> toJson() => _$PublicStatsMoneyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

