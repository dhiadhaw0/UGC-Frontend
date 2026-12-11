//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/agency_member_status.dart';
import 'package:yougc_api/src/model/marketplace_creator_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'agency_member_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyMemberView {
  /// Returns a new [AgencyMemberView] instance.
  AgencyMemberView({

     this.memberId,

     this.creator,

     this.status,

     this.shareBps,

     this.owner,

     this.accountManager,

     this.joinedAt,
  });

  @JsonKey(
    
    name: r'memberId',
    required: false,
    includeIfNull: false,
  )


  final String? memberId;



  @JsonKey(
    
    name: r'creator',
    required: false,
    includeIfNull: false,
  )


  final MarketplaceCreatorView? creator;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: AgencyMemberStatus.unknownDefaultOpenApi,
  )


  final AgencyMemberStatus? status;



  @JsonKey(
    
    name: r'shareBps',
    required: false,
    includeIfNull: false,
  )


  final int? shareBps;



  @JsonKey(
    
    name: r'owner',
    required: false,
    includeIfNull: false,
  )


  final bool? owner;



  @JsonKey(
    
    name: r'accountManager',
    required: false,
    includeIfNull: false,
  )


  final bool? accountManager;



  @JsonKey(
    
    name: r'joinedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? joinedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyMemberView &&
      other.memberId == memberId &&
      other.creator == creator &&
      other.status == status &&
      other.shareBps == shareBps &&
      other.owner == owner &&
      other.accountManager == accountManager &&
      other.joinedAt == joinedAt;

    @override
    int get hashCode =>
        memberId.hashCode +
        creator.hashCode +
        status.hashCode +
        shareBps.hashCode +
        owner.hashCode +
        accountManager.hashCode +
        joinedAt.hashCode;

  factory AgencyMemberView.fromJson(Map<String, dynamic> json) => _$AgencyMemberViewFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyMemberViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

