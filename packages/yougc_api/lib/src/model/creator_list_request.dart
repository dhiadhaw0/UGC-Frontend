//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'creator_list_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorListRequest {
  /// Returns a new [CreatorListRequest] instance.
  CreatorListRequest({

    required  this.name,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorListRequest &&
      other.name == name;

    @override
    int get hashCode =>
        name.hashCode;

  factory CreatorListRequest.fromJson(Map<String, dynamic> json) => _$CreatorListRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorListRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

