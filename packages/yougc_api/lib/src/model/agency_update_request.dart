//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'agency_update_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyUpdateRequest {
  /// Returns a new [AgencyUpdateRequest] instance.
  AgencyUpdateRequest({

    required  this.name,

     this.description,

     this.accountManagerCreatorId,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'accountManagerCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? accountManagerCreatorId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyUpdateRequest &&
      other.name == name &&
      other.description == description &&
      other.accountManagerCreatorId == accountManagerCreatorId;

    @override
    int get hashCode =>
        name.hashCode +
        description.hashCode +
        accountManagerCreatorId.hashCode;

  factory AgencyUpdateRequest.fromJson(Map<String, dynamic> json) => _$AgencyUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyUpdateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

