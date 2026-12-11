//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/earnings_total.dart';
import 'package:yougc_api/src/model/page_response_earning_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'earnings_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EarningsView {
  /// Returns a new [EarningsView] instance.
  EarningsView({

     this.totals,

     this.items,
  });

  @JsonKey(
    
    name: r'totals',
    required: false,
    includeIfNull: false,
  )


  final List<EarningsTotal>? totals;



  @JsonKey(
    
    name: r'items',
    required: false,
    includeIfNull: false,
  )


  final PageResponseEarningItem? items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EarningsView &&
      other.totals == totals &&
      other.items == items;

    @override
    int get hashCode =>
        totals.hashCode +
        items.hashCode;

  factory EarningsView.fromJson(Map<String, dynamic> json) => _$EarningsViewFromJson(json);

  Map<String, dynamic> toJson() => _$EarningsViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

