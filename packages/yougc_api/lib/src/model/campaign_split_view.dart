//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/split_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_split_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignSplitView {
  /// Returns a new [CampaignSplitView] instance.
  CampaignSplitView({

     this.id,

     this.campaignCreatorId,

     this.creatorId,

     this.amount,

     this.platformFee,

     this.status,

     this.releasedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;



  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'amount',
    required: false,
    includeIfNull: false,
  )


  final num? amount;



  @JsonKey(
    
    name: r'platformFee',
    required: false,
    includeIfNull: false,
  )


  final num? platformFee;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SplitStatus.unknownDefaultOpenApi,
  )


  final SplitStatus? status;



  @JsonKey(
    
    name: r'releasedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? releasedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignSplitView &&
      other.id == id &&
      other.campaignCreatorId == campaignCreatorId &&
      other.creatorId == creatorId &&
      other.amount == amount &&
      other.platformFee == platformFee &&
      other.status == status &&
      other.releasedAt == releasedAt;

    @override
    int get hashCode =>
        id.hashCode +
        campaignCreatorId.hashCode +
        creatorId.hashCode +
        amount.hashCode +
        platformFee.hashCode +
        status.hashCode +
        releasedAt.hashCode;

  factory CampaignSplitView.fromJson(Map<String, dynamic> json) => _$CampaignSplitViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignSplitViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

