//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/marketplace_creator_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'agency_invitation_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyInvitationView {
  /// Returns a new [AgencyInvitationView] instance.
  AgencyInvitationView({

     this.id,

     this.agencyId,

     this.agencyName,

     this.owner,

     this.invitedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'agencyId',
    required: false,
    includeIfNull: false,
  )


  final String? agencyId;



  @JsonKey(
    
    name: r'agencyName',
    required: false,
    includeIfNull: false,
  )


  final String? agencyName;



  @JsonKey(
    
    name: r'owner',
    required: false,
    includeIfNull: false,
  )


  final MarketplaceCreatorView? owner;



  @JsonKey(
    
    name: r'invitedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? invitedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyInvitationView &&
      other.id == id &&
      other.agencyId == agencyId &&
      other.agencyName == agencyName &&
      other.owner == owner &&
      other.invitedAt == invitedAt;

    @override
    int get hashCode =>
        id.hashCode +
        agencyId.hashCode +
        agencyName.hashCode +
        owner.hashCode +
        invitedAt.hashCode;

  factory AgencyInvitationView.fromJson(Map<String, dynamic> json) => _$AgencyInvitationViewFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyInvitationViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

