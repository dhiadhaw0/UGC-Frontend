//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'confirm_shortlist_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ConfirmShortlistRequest {
  /// Returns a new [ConfirmShortlistRequest] instance.
  ConfirmShortlistRequest({

     this.creatorIds,
  });

  @JsonKey(
    
    name: r'creatorIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? creatorIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ConfirmShortlistRequest &&
      other.creatorIds == creatorIds;

    @override
    int get hashCode =>
        creatorIds.hashCode;

  factory ConfirmShortlistRequest.fromJson(Map<String, dynamic> json) => _$ConfirmShortlistRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ConfirmShortlistRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

