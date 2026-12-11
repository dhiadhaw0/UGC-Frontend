//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/member_selection.dart';
import 'package:json_annotation/json_annotation.dart';

part 'curated_team_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CuratedTeamRequest {
  /// Returns a new [CuratedTeamRequest] instance.
  CuratedTeamRequest({

    required  this.name,

     this.description,

     this.moodboardUrl,

    required  this.members,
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
    
    name: r'moodboardUrl',
    required: false,
    includeIfNull: false,
  )


  final String? moodboardUrl;



  @JsonKey(
    
    name: r'members',
    required: true,
    includeIfNull: false,
  )


  final List<MemberSelection> members;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CuratedTeamRequest &&
      other.name == name &&
      other.description == description &&
      other.moodboardUrl == moodboardUrl &&
      other.members == members;

    @override
    int get hashCode =>
        name.hashCode +
        description.hashCode +
        moodboardUrl.hashCode +
        members.hashCode;

  factory CuratedTeamRequest.fromJson(Map<String, dynamic> json) => _$CuratedTeamRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CuratedTeamRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

