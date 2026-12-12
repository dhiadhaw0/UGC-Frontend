//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/retainer_cycle_view.dart';
import 'package:yougc_api/src/model/retainer_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'retainer_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RetainerView {
  /// Returns a new [RetainerView] instance.
  RetainerView({

     this.id,

     this.brandId,

     this.brandName,

     this.creatorId,

     this.creatorName,

     this.title,

     this.description,

     this.monthlyAmount,

     this.currency,

     this.deliveryDays,

     this.startDate,

     this.endDate,

     this.status,

     this.nextCycleOn,

     this.endedReason,

     this.createdAt,

     this.cycles,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'brandId',
    required: false,
    includeIfNull: false,
  )


  final String? brandId;



  @JsonKey(
    
    name: r'brandName',
    required: false,
    includeIfNull: false,
  )


  final String? brandName;



  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'creatorName',
    required: false,
    includeIfNull: false,
  )


  final String? creatorName;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'monthlyAmount',
    required: false,
    includeIfNull: false,
  )


  final num? monthlyAmount;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'deliveryDays',
    required: false,
    includeIfNull: false,
  )


  final int? deliveryDays;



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
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: RetainerStatus.unknownDefaultOpenApi,
  )


  final RetainerStatus? status;



  @JsonKey(
    
    name: r'nextCycleOn',
    required: false,
    includeIfNull: false,
  )


  final DateTime? nextCycleOn;



  @JsonKey(
    
    name: r'endedReason',
    required: false,
    includeIfNull: false,
  )


  final String? endedReason;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'cycles',
    required: false,
    includeIfNull: false,
  )


  final List<RetainerCycleView>? cycles;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RetainerView &&
      other.id == id &&
      other.brandId == brandId &&
      other.brandName == brandName &&
      other.creatorId == creatorId &&
      other.creatorName == creatorName &&
      other.title == title &&
      other.description == description &&
      other.monthlyAmount == monthlyAmount &&
      other.currency == currency &&
      other.deliveryDays == deliveryDays &&
      other.startDate == startDate &&
      other.endDate == endDate &&
      other.status == status &&
      other.nextCycleOn == nextCycleOn &&
      other.endedReason == endedReason &&
      other.createdAt == createdAt &&
      other.cycles == cycles;

    @override
    int get hashCode =>
        id.hashCode +
        brandId.hashCode +
        brandName.hashCode +
        creatorId.hashCode +
        creatorName.hashCode +
        title.hashCode +
        description.hashCode +
        monthlyAmount.hashCode +
        currency.hashCode +
        deliveryDays.hashCode +
        startDate.hashCode +
        endDate.hashCode +
        status.hashCode +
        nextCycleOn.hashCode +
        endedReason.hashCode +
        createdAt.hashCode +
        cycles.hashCode;

  factory RetainerView.fromJson(Map<String, dynamic> json) => _$RetainerViewFromJson(json);

  Map<String, dynamic> toJson() => _$RetainerViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

