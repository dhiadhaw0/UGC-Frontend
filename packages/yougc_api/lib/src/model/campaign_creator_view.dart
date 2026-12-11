//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/creator_campaign_status.dart';
import 'package:yougc_api/src/model/shipping_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_creator_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignCreatorView {
  /// Returns a new [CampaignCreatorView] instance.
  CampaignCreatorView({

     this.id,

     this.campaignId,

     this.creatorId,

     this.displayName,

     this.status,

     this.price,

     this.estimatedViews,

     this.brandFitScore,

     this.deliveryDeadline,

     this.offerQueuedAt,

     this.offeredAt,

     this.offerExpiresAt,

     this.respondedAt,

     this.replacedById,

     this.shippingStatus,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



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
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreatorCampaignStatus.unknownDefaultOpenApi,
  )


  final CreatorCampaignStatus? status;



  @JsonKey(
    
    name: r'price',
    required: false,
    includeIfNull: false,
  )


  final num? price;



  @JsonKey(
    
    name: r'estimatedViews',
    required: false,
    includeIfNull: false,
  )


  final int? estimatedViews;



  @JsonKey(
    
    name: r'brandFitScore',
    required: false,
    includeIfNull: false,
  )


  final double? brandFitScore;



  @JsonKey(
    
    name: r'deliveryDeadline',
    required: false,
    includeIfNull: false,
  )


  final DateTime? deliveryDeadline;



  @JsonKey(
    
    name: r'offerQueuedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? offerQueuedAt;



  @JsonKey(
    
    name: r'offeredAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? offeredAt;



  @JsonKey(
    
    name: r'offerExpiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? offerExpiresAt;



  @JsonKey(
    
    name: r'respondedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? respondedAt;



  @JsonKey(
    
    name: r'replacedById',
    required: false,
    includeIfNull: false,
  )


  final String? replacedById;



  @JsonKey(
    
    name: r'shippingStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ShippingStatus.unknownDefaultOpenApi,
  )


  final ShippingStatus? shippingStatus;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignCreatorView &&
      other.id == id &&
      other.campaignId == campaignId &&
      other.creatorId == creatorId &&
      other.displayName == displayName &&
      other.status == status &&
      other.price == price &&
      other.estimatedViews == estimatedViews &&
      other.brandFitScore == brandFitScore &&
      other.deliveryDeadline == deliveryDeadline &&
      other.offerQueuedAt == offerQueuedAt &&
      other.offeredAt == offeredAt &&
      other.offerExpiresAt == offerExpiresAt &&
      other.respondedAt == respondedAt &&
      other.replacedById == replacedById &&
      other.shippingStatus == shippingStatus;

    @override
    int get hashCode =>
        id.hashCode +
        campaignId.hashCode +
        creatorId.hashCode +
        displayName.hashCode +
        status.hashCode +
        price.hashCode +
        estimatedViews.hashCode +
        brandFitScore.hashCode +
        deliveryDeadline.hashCode +
        offerQueuedAt.hashCode +
        offeredAt.hashCode +
        offerExpiresAt.hashCode +
        respondedAt.hashCode +
        replacedById.hashCode +
        shippingStatus.hashCode;

  factory CampaignCreatorView.fromJson(Map<String, dynamic> json) => _$CampaignCreatorViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignCreatorViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

