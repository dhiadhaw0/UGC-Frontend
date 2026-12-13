//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'performance_money.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PerformanceMoney {
  /// Returns a new [PerformanceMoney] instance.
  PerformanceMoney({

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
    bool operator ==(Object other) => identical(this, other) || other is PerformanceMoney &&
      other.currency == currency &&
      other.amount == amount;

    @override
    int get hashCode =>
        currency.hashCode +
        amount.hashCode;

  factory PerformanceMoney.fromJson(Map<String, dynamic> json) => _$PerformanceMoneyFromJson(json);

  Map<String, dynamic> toJson() => _$PerformanceMoneyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

