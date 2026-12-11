//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/agency_member_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'agency_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyView {
  /// Returns a new [AgencyView] instance.
  AgencyView({

     this.id,

     this.name,

     this.description,

     this.ownerCreatorId,

     this.accountManagerCreatorId,

     this.ownedByMe,

     this.myShareBps,

     this.members,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'ownerCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? ownerCreatorId;



  @JsonKey(
    
    name: r'accountManagerCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? accountManagerCreatorId;



  @JsonKey(
    
    name: r'ownedByMe',
    required: false,
    includeIfNull: false,
  )


  final bool? ownedByMe;



  @JsonKey(
    
    name: r'myShareBps',
    required: false,
    includeIfNull: false,
  )


  final int? myShareBps;



  @JsonKey(
    
    name: r'members',
    required: false,
    includeIfNull: false,
  )


  final List<AgencyMemberView>? members;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyView &&
      other.id == id &&
      other.name == name &&
      other.description == description &&
      other.ownerCreatorId == ownerCreatorId &&
      other.accountManagerCreatorId == accountManagerCreatorId &&
      other.ownedByMe == ownedByMe &&
      other.myShareBps == myShareBps &&
      other.members == members &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        description.hashCode +
        ownerCreatorId.hashCode +
        accountManagerCreatorId.hashCode +
        ownedByMe.hashCode +
        myShareBps.hashCode +
        members.hashCode +
        createdAt.hashCode;

  factory AgencyView.fromJson(Map<String, dynamic> json) => _$AgencyViewFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

