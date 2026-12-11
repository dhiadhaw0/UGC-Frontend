//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/marketplace_creator_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'agency_public_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencyPublicView {
  /// Returns a new [AgencyPublicView] instance.
  AgencyPublicView({

     this.id,

     this.name,

     this.description,

     this.owner,

     this.accountManager,

     this.members,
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
    
    name: r'owner',
    required: false,
    includeIfNull: false,
  )


  final MarketplaceCreatorView? owner;



  @JsonKey(
    
    name: r'accountManager',
    required: false,
    includeIfNull: false,
  )


  final MarketplaceCreatorView? accountManager;



  @JsonKey(
    
    name: r'members',
    required: false,
    includeIfNull: false,
  )


  final List<MarketplaceCreatorView>? members;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencyPublicView &&
      other.id == id &&
      other.name == name &&
      other.description == description &&
      other.owner == owner &&
      other.accountManager == accountManager &&
      other.members == members;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        description.hashCode +
        owner.hashCode +
        accountManager.hashCode +
        members.hashCode;

  factory AgencyPublicView.fromJson(Map<String, dynamic> json) => _$AgencyPublicViewFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyPublicViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

