//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/availability_kind.dart';
import 'package:json_annotation/json_annotation.dart';

part 'availability_entry.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AvailabilityEntry {
  /// Returns a new [AvailabilityEntry] instance.
  AvailabilityEntry({

    required  this.startDate,

    required  this.endDate,

    required  this.kind,
  });

  @JsonKey(
    
    name: r'startDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime startDate;



  @JsonKey(
    
    name: r'endDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime endDate;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  unknownEnumValue: AvailabilityKind.unknownDefaultOpenApi,
  )


  final AvailabilityKind kind;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AvailabilityEntry &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.kind == kind;

    @override
    int get hashCode =>
        startDate.hashCode +
        endDate.hashCode +
        kind.hashCode;

  factory AvailabilityEntry.fromJson(Map<String, dynamic> json) => _$AvailabilityEntryFromJson(json);

  Map<String, dynamic> toJson() => _$AvailabilityEntryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

