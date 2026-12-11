//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/size_role_view.dart';
import 'package:yougc_api/src/model/campaign_size.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_size_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignSizeView {
  /// Returns a new [CampaignSizeView] instance.
  CampaignSizeView({

     this.id,

     this.size,

     this.minBudget,

     this.maxBudget,

     this.minPhotos,

     this.maxPhotos,

     this.minVideos,

     this.maxVideos,

     this.description,

     this.currency,

     this.roles,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'size',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignSize.unknownDefaultOpenApi,
  )


  final CampaignSize? size;



  @JsonKey(
    
    name: r'minBudget',
    required: false,
    includeIfNull: false,
  )


  final num? minBudget;



  @JsonKey(
    
    name: r'maxBudget',
    required: false,
    includeIfNull: false,
  )


  final num? maxBudget;



  @JsonKey(
    
    name: r'minPhotos',
    required: false,
    includeIfNull: false,
  )


  final int? minPhotos;



  @JsonKey(
    
    name: r'maxPhotos',
    required: false,
    includeIfNull: false,
  )


  final int? maxPhotos;



  @JsonKey(
    
    name: r'minVideos',
    required: false,
    includeIfNull: false,
  )


  final int? minVideos;



  @JsonKey(
    
    name: r'maxVideos',
    required: false,
    includeIfNull: false,
  )


  final int? maxVideos;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'roles',
    required: false,
    includeIfNull: false,
  )


  final List<SizeRoleView>? roles;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignSizeView &&
      other.id == id &&
      other.size == size &&
      other.minBudget == minBudget &&
      other.maxBudget == maxBudget &&
      other.minPhotos == minPhotos &&
      other.maxPhotos == maxPhotos &&
      other.minVideos == minVideos &&
      other.maxVideos == maxVideos &&
      other.description == description &&
      other.currency == currency &&
      other.roles == roles;

    @override
    int get hashCode =>
        id.hashCode +
        size.hashCode +
        minBudget.hashCode +
        maxBudget.hashCode +
        minPhotos.hashCode +
        maxPhotos.hashCode +
        minVideos.hashCode +
        maxVideos.hashCode +
        description.hashCode +
        currency.hashCode +
        roles.hashCode;

  factory CampaignSizeView.fromJson(Map<String, dynamic> json) => _$CampaignSizeViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignSizeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

