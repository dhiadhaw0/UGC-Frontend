//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'agency_create_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyCreateRequest {
  /// Returns a new [AgencyCreateRequest] instance.
  AgencyCreateRequest({

    required  this.name,

     this.description,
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyCreateRequest &&
      other.name == name &&
      other.description == description;

    @override
    int get hashCode =>
        name.hashCode +
        description.hashCode;

  factory AgencyCreateRequest.fromJson(Map<String, dynamic> json) => _$AgencyCreateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyCreateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

