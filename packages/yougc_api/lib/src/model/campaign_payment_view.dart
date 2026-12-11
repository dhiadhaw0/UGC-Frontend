//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/payment_status.dart';
import 'package:yougc_api/src/model/campaign_split_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'campaign_payment_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CampaignPaymentView {
  /// Returns a new [CampaignPaymentView] instance.
  CampaignPaymentView({

     this.id,

     this.campaignId,

     this.amount,

     this.platformFee,

     this.currency,

     this.status,

     this.paidAt,

     this.escrowBalance,

     this.splits,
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
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: PaymentStatus.unknownDefaultOpenApi,
  )


  final PaymentStatus? status;



  @JsonKey(
    
    name: r'paidAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? paidAt;



  @JsonKey(
    
    name: r'escrowBalance',
    required: false,
    includeIfNull: false,
  )


  final num? escrowBalance;



  @JsonKey(
    
    name: r'splits',
    required: false,
    includeIfNull: false,
  )


  final List<CampaignSplitView>? splits;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CampaignPaymentView &&
      other.id == id &&
      other.campaignId == campaignId &&
      other.amount == amount &&
      other.platformFee == platformFee &&
      other.currency == currency &&
      other.status == status &&
      other.paidAt == paidAt &&
      other.escrowBalance == escrowBalance &&
      other.splits == splits;

    @override
    int get hashCode =>
        id.hashCode +
        campaignId.hashCode +
        amount.hashCode +
        platformFee.hashCode +
        currency.hashCode +
        status.hashCode +
        paidAt.hashCode +
        escrowBalance.hashCode +
        splits.hashCode;

  factory CampaignPaymentView.fromJson(Map<String, dynamic> json) => _$CampaignPaymentViewFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignPaymentViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

