//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/media_type.dart';
import 'package:yougc_api/src/model/file_scan_status.dart';
import 'package:yougc_api/src/model/deliverable_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'delivery_file_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DeliveryFileView {
  /// Returns a new [DeliveryFileView] instance.
  DeliveryFileView({

     this.id,

     this.fileUrl,

     this.fileType,

     this.mediaType,

     this.sizeBytes,

     this.uploadedAt,

     this.scanStatus,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'fileUrl',
    required: false,
    includeIfNull: false,
  )


  final String? fileUrl;



  @JsonKey(
    
    name: r'fileType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: DeliverableType.unknownDefaultOpenApi,
  )


  final DeliverableType? fileType;



  @JsonKey(
    
    name: r'mediaType',
    required: false,
    includeIfNull: false,
  unknownEnumValue: MediaType.unknownDefaultOpenApi,
  )


  final MediaType? mediaType;



  @JsonKey(
    
    name: r'sizeBytes',
    required: false,
    includeIfNull: false,
  )


  final int? sizeBytes;



  @JsonKey(
    
    name: r'uploadedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? uploadedAt;



  @JsonKey(
    
    name: r'scanStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: FileScanStatus.unknownDefaultOpenApi,
  )


  final FileScanStatus? scanStatus;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DeliveryFileView &&
      other.id == id &&
      other.fileUrl == fileUrl &&
      other.fileType == fileType &&
      other.mediaType == mediaType &&
      other.sizeBytes == sizeBytes &&
      other.uploadedAt == uploadedAt &&
      other.scanStatus == scanStatus;

    @override
    int get hashCode =>
        id.hashCode +
        fileUrl.hashCode +
        fileType.hashCode +
        mediaType.hashCode +
        sizeBytes.hashCode +
        uploadedAt.hashCode +
        scanStatus.hashCode;

  factory DeliveryFileView.fromJson(Map<String, dynamic> json) => _$DeliveryFileViewFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryFileViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

