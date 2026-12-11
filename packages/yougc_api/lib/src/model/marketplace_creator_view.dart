//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creator_tier.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'marketplace_creator_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MarketplaceCreatorView {
  /// Returns a new [MarketplaceCreatorView] instance.
  MarketplaceCreatorView({

     this.id,

     this.displayName,

     this.username,

     this.primaryRole,

     this.location,

     this.tier,

     this.ratingAvg,

     this.ratingCount,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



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
    
    name: r'primaryRole',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? primaryRole;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final String? location;



  @JsonKey(
    
    name: r'tier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreatorTier.unknownDefaultOpenApi,
  )


  final CreatorTier? tier;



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
    bool operator ==(Object other) => identical(this, other) || other is MarketplaceCreatorView &&
      other.id == id &&
      other.displayName == displayName &&
      other.username == username &&
      other.primaryRole == primaryRole &&
      other.location == location &&
      other.tier == tier &&
      other.ratingAvg == ratingAvg &&
      other.ratingCount == ratingCount;

    @override
    int get hashCode =>
        id.hashCode +
        displayName.hashCode +
        username.hashCode +
        primaryRole.hashCode +
        location.hashCode +
        tier.hashCode +
        ratingAvg.hashCode +
        ratingCount.hashCode;

  factory MarketplaceCreatorView.fromJson(Map<String, dynamic> json) => _$MarketplaceCreatorViewFromJson(json);

  Map<String, dynamic> toJson() => _$MarketplaceCreatorViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

