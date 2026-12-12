//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/earning_source.dart';
import 'package:yougc_api/src/model/split_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'earning_item.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EarningItem {
  /// Returns a new [EarningItem] instance.
  EarningItem({

     this.splitId,

     this.source_,

     this.bookingId,

     this.campaignId,

     this.campaignName,

     this.status,

     this.amount,

     this.platformFee,

     this.withholdingAmount,

     this.netAmount,

     this.currency,

     this.releasedAt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'splitId',
    required: false,
    includeIfNull: false,
  )


  final String? splitId;



  @JsonKey(
    
    name: r'source',
    required: false,
    includeIfNull: false,
  unknownEnumValue: EarningSource.unknownDefaultOpenApi,
  )


  final EarningSource? source_;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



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
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SplitStatus.unknownDefaultOpenApi,
  )


  final SplitStatus? status;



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
    
    name: r'withholdingAmount',
    required: false,
    includeIfNull: false,
  )


  final num? withholdingAmount;



  @JsonKey(
    
    name: r'netAmount',
    required: false,
    includeIfNull: false,
  )


  final num? netAmount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'releasedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? releasedAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EarningItem &&
      other.splitId == splitId &&
      other.source_ == source_ &&
      other.bookingId == bookingId &&
      other.campaignId == campaignId &&
      other.campaignName == campaignName &&
      other.status == status &&
      other.amount == amount &&
      other.platformFee == platformFee &&
      other.withholdingAmount == withholdingAmount &&
      other.netAmount == netAmount &&
      other.currency == currency &&
      other.releasedAt == releasedAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        splitId.hashCode +
        source_.hashCode +
        bookingId.hashCode +
        campaignId.hashCode +
        campaignName.hashCode +
        status.hashCode +
        amount.hashCode +
        platformFee.hashCode +
        withholdingAmount.hashCode +
        netAmount.hashCode +
        currency.hashCode +
        releasedAt.hashCode +
        createdAt.hashCode;

  factory EarningItem.fromJson(Map<String, dynamic> json) => _$EarningItemFromJson(json);

  Map<String, dynamic> toJson() => _$EarningItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

