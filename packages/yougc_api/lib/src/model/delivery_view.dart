//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/delivery_status.dart';
import 'package:yougc_api/src/model/delivery_file_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'delivery_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DeliveryView {
  /// Returns a new [DeliveryView] instance.
  DeliveryView({

     this.id,

     this.bookingId,

     this.creatorId,

     this.status,

     this.submittedAt,

     this.reviewedAt,

     this.reviewComment,

     this.revisionCount,

     this.maxRevisions,

     this.files,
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
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: DeliveryStatus.unknownDefaultOpenApi,
  )


  final DeliveryStatus? status;



  @JsonKey(
    
    name: r'submittedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? submittedAt;



  @JsonKey(
    
    name: r'reviewedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? reviewedAt;



  @JsonKey(
    
    name: r'reviewComment',
    required: false,
    includeIfNull: false,
  )


  final String? reviewComment;



  @JsonKey(
    
    name: r'revisionCount',
    required: false,
    includeIfNull: false,
  )


  final int? revisionCount;



  @JsonKey(
    
    name: r'maxRevisions',
    required: false,
    includeIfNull: false,
  )


  final int? maxRevisions;



  @JsonKey(
    
    name: r'files',
    required: false,
    includeIfNull: false,
  )


  final List<DeliveryFileView>? files;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DeliveryView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.creatorId == creatorId &&
      other.status == status &&
      other.submittedAt == submittedAt &&
      other.reviewedAt == reviewedAt &&
      other.reviewComment == reviewComment &&
      other.revisionCount == revisionCount &&
      other.maxRevisions == maxRevisions &&
      other.files == files;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        creatorId.hashCode +
        status.hashCode +
        submittedAt.hashCode +
        reviewedAt.hashCode +
        reviewComment.hashCode +
        revisionCount.hashCode +
        maxRevisions.hashCode +
        files.hashCode;

  factory DeliveryView.fromJson(Map<String, dynamic> json) => _$DeliveryViewFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

