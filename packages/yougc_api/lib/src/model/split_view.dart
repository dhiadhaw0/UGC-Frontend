//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/split_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'split_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SplitView {
  /// Returns a new [SplitView] instance.
  SplitView({

     this.id,

     this.creatorId,

     this.bookingMemberId,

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
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'bookingMemberId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingMemberId;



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
    bool operator ==(Object other) => identical(this, other) || other is SplitView &&
      other.id == id &&
      other.creatorId == creatorId &&
      other.bookingMemberId == bookingMemberId &&
      other.amount == amount &&
      other.platformFee == platformFee &&
      other.status == status &&
      other.releasedAt == releasedAt;

    @override
    int get hashCode =>
        id.hashCode +
        creatorId.hashCode +
        bookingMemberId.hashCode +
        amount.hashCode +
        platformFee.hashCode +
        status.hashCode +
        releasedAt.hashCode;

  factory SplitView.fromJson(Map<String, dynamic> json) => _$SplitViewFromJson(json);

  Map<String, dynamic> toJson() => _$SplitViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

