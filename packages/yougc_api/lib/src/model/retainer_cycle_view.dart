//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'retainer_cycle_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RetainerCycleView {
  /// Returns a new [RetainerCycleView] instance.
  RetainerCycleView({

     this.dueOn,

     this.bookingId,
  });

  @JsonKey(
    
    name: r'dueOn',
    required: false,
    includeIfNull: false,
  )


  final DateTime? dueOn;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RetainerCycleView &&
      other.dueOn == dueOn &&
      other.bookingId == bookingId;

    @override
    int get hashCode =>
        dueOn.hashCode +
        bookingId.hashCode;

  factory RetainerCycleView.fromJson(Map<String, dynamic> json) => _$RetainerCycleViewFromJson(json);

  Map<String, dynamic> toJson() => _$RetainerCycleViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

