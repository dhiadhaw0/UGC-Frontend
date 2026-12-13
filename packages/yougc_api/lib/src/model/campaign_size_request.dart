//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/size_role_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_size_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignSizeRequest {
  /// Returns a new [CampaignSizeRequest] instance.
  CampaignSizeRequest({

    required  this.minBudget,

    required  this.maxBudget,

     this.minPhotos,

     this.maxPhotos,

     this.minVideos,

     this.maxVideos,

     this.description,

     this.currency,

    required  this.roles,
  });

          // minimum: 0
  @JsonKey(
    
    name: r'minBudget',
    required: true,
    includeIfNull: false,
  )


  final num minBudget;



          // minimum: 0
  @JsonKey(
    
    name: r'maxBudget',
    required: true,
    includeIfNull: false,
  )


  final num maxBudget;



          // minimum: 0
          // maximum: 10000
  @JsonKey(
    
    name: r'minPhotos',
    required: false,
    includeIfNull: false,
  )


  final int? minPhotos;



          // minimum: 0
          // maximum: 10000
  @JsonKey(
    
    name: r'maxPhotos',
    required: false,
    includeIfNull: false,
  )


  final int? maxPhotos;



          // minimum: 0
          // maximum: 10000
  @JsonKey(
    
    name: r'minVideos',
    required: false,
    includeIfNull: false,
  )


  final int? minVideos;



          // minimum: 0
          // maximum: 10000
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
    required: true,
    includeIfNull: false,
  )


  final List<SizeRoleRequest> roles;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignSizeRequest &&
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
        minBudget.hashCode +
        maxBudget.hashCode +
        minPhotos.hashCode +
        maxPhotos.hashCode +
        minVideos.hashCode +
        maxVideos.hashCode +
        description.hashCode +
        currency.hashCode +
        roles.hashCode;

  factory CampaignSizeRequest.fromJson(Map<String, dynamic> json) => _$CampaignSizeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignSizeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

