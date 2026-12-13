//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'performance_month.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PerformanceMonth {
  /// Returns a new [PerformanceMonth] instance.
  PerformanceMonth({

     this.month,

     this.currency,

     this.amount,

     this.count,
  });

  @JsonKey(
    
    name: r'month',
    required: false,
    includeIfNull: false,
  )


  final String? month;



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



  @JsonKey(
    
    name: r'count',
    required: false,
    includeIfNull: false,
  )


  final int? count;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PerformanceMonth &&
      other.month == month &&
      other.currency == currency &&
      other.amount == amount &&
      other.count == count;

    @override
    int get hashCode =>
        month.hashCode +
        currency.hashCode +
        amount.hashCode +
        count.hashCode;

  factory PerformanceMonth.fromJson(Map<String, dynamic> json) => _$PerformanceMonthFromJson(json);

  Map<String, dynamic> toJson() => _$PerformanceMonthToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

