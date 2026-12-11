//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/campaign_objective.dart';
import 'package:yougc_api/src/model/creator_campaign_status.dart';
import 'package:yougc_api/src/model/shipping_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'offer_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OfferView {
  /// Returns a new [OfferView] instance.
  OfferView({

     this.campaignCreatorId,

     this.campaignId,

     this.campaignName,

     this.brandName,

     this.objective,

     this.productType,

     this.tone,

     this.briefText,

     this.briefGuidelines,

     this.price,

     this.status,

     this.shipsProduct,

     this.startDate,

     this.endDate,

     this.offeredAt,

     this.offerExpiresAt,

     this.deliveryDeadline,

     this.shippingStatus,
  });

  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;



  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



  @JsonKey(
    
    name: r'campaignName',
    required: false,
    includeIfNull: false,
  )


  final String? campaignName;



  @JsonKey(
    
    name: r'brandName',
    required: false,
    includeIfNull: false,
  )


  final String? brandName;



  @JsonKey(
    
    name: r'objective',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CampaignObjective.unknownDefaultOpenApi,
  )


  final CampaignObjective? objective;



  @JsonKey(
    
    name: r'productType',
    required: false,
    includeIfNull: false,
  )


  final String? productType;



  @JsonKey(
    
    name: r'tone',
    required: false,
    includeIfNull: false,
  )


  final String? tone;



  @JsonKey(
    
    name: r'briefText',
    required: false,
    includeIfNull: false,
  )


  final String? briefText;



  @JsonKey(
    
    name: r'briefGuidelines',
    required: false,
    includeIfNull: false,
  )


  final String? briefGuidelines;



  @JsonKey(
    
    name: r'price',
    required: false,
    includeIfNull: false,
  )


  final num? price;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreatorCampaignStatus.unknownDefaultOpenApi,
  )


  final CreatorCampaignStatus? status;



  @JsonKey(
    
    name: r'shipsProduct',
    required: false,
    includeIfNull: false,
  )


  final bool? shipsProduct;



  @JsonKey(
    
    name: r'startDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? startDate;



  @JsonKey(
    
    name: r'endDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endDate;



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
    
    name: r'deliveryDeadline',
    required: false,
    includeIfNull: false,
  )


  final DateTime? deliveryDeadline;



  @JsonKey(
    
    name: r'shippingStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ShippingStatus.unknownDefaultOpenApi,
  )


  final ShippingStatus? shippingStatus;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OfferView &&
      other.campaignCreatorId == campaignCreatorId &&
      other.campaignId == campaignId &&
      other.campaignName == campaignName &&
      other.brandName == brandName &&
      other.objective == objective &&
      other.productType == productType &&
      other.tone == tone &&
      other.briefText == briefText &&
      other.briefGuidelines == briefGuidelines &&
      other.price == price &&
      other.status == status &&
      other.shipsProduct == shipsProduct &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.offeredAt == offeredAt &&
      other.offerExpiresAt == offerExpiresAt &&
      other.deliveryDeadline == deliveryDeadline &&
      other.shippingStatus == shippingStatus;

    @override
    int get hashCode =>
        campaignCreatorId.hashCode +
        campaignId.hashCode +
        campaignName.hashCode +
        brandName.hashCode +
        objective.hashCode +
        productType.hashCode +
        tone.hashCode +
        briefText.hashCode +
        briefGuidelines.hashCode +
        price.hashCode +
        status.hashCode +
        shipsProduct.hashCode +
        startDate.hashCode +
        endDate.hashCode +
        offeredAt.hashCode +
        offerExpiresAt.hashCode +
        deliveryDeadline.hashCode +
        shippingStatus.hashCode;

  factory OfferView.fromJson(Map<String, dynamic> json) => _$OfferViewFromJson(json);

  Map<String, dynamic> toJson() => _$OfferViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

