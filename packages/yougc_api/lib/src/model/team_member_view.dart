//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'team_member_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TeamMemberView {
  /// Returns a new [TeamMemberView] instance.
  TeamMemberView({

     this.creatorId,

     this.displayName,

     this.username,

     this.role,

     this.rate,

     this.location,

     this.ratingAvg,

     this.ratingCount,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'displayName',
    required: false,
    includeIfNull: false,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'username',
    required: false,
    includeIfNull: false,
  )


  final String? username;



  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? role;



  @JsonKey(
    
    name: r'rate',
    required: false,
    includeIfNull: false,
  )


  final num? rate;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final String? location;



  @JsonKey(
    
    name: r'ratingAvg',
    required: false,
    includeIfNull: false,
  )


  final num? ratingAvg;



  @JsonKey(
    
    name: r'ratingCount',
    required: false,
    includeIfNull: false,
  )


  final int? ratingCount;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TeamMemberView &&
      other.creatorId == creatorId &&
      other.displayName == displayName &&
      other.username == username &&
      other.role == role &&
      other.rate == rate &&
      other.location == location &&
      other.ratingAvg == ratingAvg &&
      other.ratingCount == ratingCount;

    @override
    int get hashCode =>
        creatorId.hashCode +
        displayName.hashCode +
        username.hashCode +
        role.hashCode +
        rate.hashCode +
        location.hashCode +
        ratingAvg.hashCode +
        ratingCount.hashCode;

  factory TeamMemberView.fromJson(Map<String, dynamic> json) => _$TeamMemberViewFromJson(json);

  Map<String, dynamic> toJson() => _$TeamMemberViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

