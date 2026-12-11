//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/availability_entry.dart';
import 'package:json_annotation/json_annotation.dart';

part 'availability_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AvailabilityUpdate {
  /// Returns a new [AvailabilityUpdate] instance.
  AvailabilityUpdate({

    required  this.entries,
  });

  @JsonKey(
    
    name: r'entries',
    required: true,
    includeIfNull: false,
  )


  final List<AvailabilityEntry> entries;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AvailabilityUpdate &&
      other.entries == entries;

    @override
    int get hashCode =>
        entries.hashCode;

  factory AvailabilityUpdate.fromJson(Map<String, dynamic> json) => _$AvailabilityUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$AvailabilityUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

