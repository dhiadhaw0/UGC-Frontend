//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/availability_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'availability_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AvailabilityView {
  /// Returns a new [AvailabilityView] instance.
  AvailabilityView({

     this.startDate,

     this.endDate,

     this.kind,
  });

  @JsonKey(
    
    name: r'startDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startDate;



  @JsonKey(
    
    name: r'endDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endDate;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AvailabilityKind.unknownDefaultOpenApi,
  )


  final AvailabilityKind? kind;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AvailabilityView &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.kind == kind;

    @override
    int get hashCode =>
        startDate.hashCode +
        endDate.hashCode +
        kind.hashCode;

  factory AvailabilityView.fromJson(Map<String, dynamic> json) => _$AvailabilityViewFromJson(json);

  Map<String, dynamic> toJson() => _$AvailabilityViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

