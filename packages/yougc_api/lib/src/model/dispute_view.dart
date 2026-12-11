//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/dispute_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dispute_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DisputeView {
  /// Returns a new [DisputeView] instance.
  DisputeView({

     this.id,

     this.bookingId,

     this.openedBy,

     this.reason,

     this.status,

     this.resolution,

     this.resolvedAt,

     this.createdAt,

     this.campaignCreatorId,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



  @JsonKey(
    
    name: r'openedBy',
    required: false,
    includeIfNull: false,
  )


  final String? openedBy;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: DisputeStatus.unknownDefaultOpenApi,
  )


  final DisputeStatus? status;



  @JsonKey(
    
    name: r'resolution',
    required: false,
    includeIfNull: false,
  )


  final String? resolution;



  @JsonKey(
    
    name: r'resolvedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? resolvedAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'campaignCreatorId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignCreatorId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DisputeView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.openedBy == openedBy &&
      other.reason == reason &&
      other.status == status &&
      other.resolution == resolution &&
      other.resolvedAt == resolvedAt &&
      other.createdAt == createdAt &&
      other.campaignCreatorId == campaignCreatorId;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        openedBy.hashCode +
        reason.hashCode +
        status.hashCode +
        resolution.hashCode +
        resolvedAt.hashCode +
        createdAt.hashCode +
        campaignCreatorId.hashCode;

  factory DisputeView.fromJson(Map<String, dynamic> json) => _$DisputeViewFromJson(json);

  Map<String, dynamic> toJson() => _$DisputeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

