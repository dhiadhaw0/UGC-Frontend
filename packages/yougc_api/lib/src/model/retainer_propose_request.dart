//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'retainer_propose_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RetainerProposeRequest {
  /// Returns a new [RetainerProposeRequest] instance.
  RetainerProposeRequest({

    required  this.creatorId,

    required  this.title,

     this.description,

    required  this.monthlyAmount,

     this.deliveryDays,

    required  this.startDate,

     this.endDate,
  });

  @JsonKey(
    
    name: r'creatorId',
    required: true,
    includeIfNull: false,
  )


  final String creatorId;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



          // minimum: 0.001
  @JsonKey(
    
    name: r'monthlyAmount',
    required: true,
    includeIfNull: false,
  )


  final num monthlyAmount;



          // minimum: 1
          // maximum: 365
  @JsonKey(
    
    name: r'deliveryDays',
    required: false,
    includeIfNull: false,
  )


  final int? deliveryDays;



  @JsonKey(
    
    name: r'startDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime startDate;



  @JsonKey(
    
    name: r'endDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? endDate;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RetainerProposeRequest &&
      other.creatorId == creatorId &&
      other.title == title &&
      other.description == description &&
      other.monthlyAmount == monthlyAmount &&
      other.deliveryDays == deliveryDays &&
      other.startDate == startDate &&
      other.endDate == endDate;

    @override
    int get hashCode =>
        creatorId.hashCode +
        title.hashCode +
        description.hashCode +
        monthlyAmount.hashCode +
        deliveryDays.hashCode +
        startDate.hashCode +
        endDate.hashCode;

  factory RetainerProposeRequest.fromJson(Map<String, dynamic> json) => _$RetainerProposeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RetainerProposeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

