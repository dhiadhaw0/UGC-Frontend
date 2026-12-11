//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/file_purpose.dart';
import 'package:yougc_api/src/model/file_scan_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'file_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FileView {
  /// Returns a new [FileView] instance.
  FileView({

     this.id,

     this.ownerId,

     this.storageKey,

     this.mimeType,

     this.sizeBytes,

     this.purpose,

     this.scanStatus,

     this.scanSignature,

     this.scanAttempts,

     this.scannedAt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'ownerId',
    required: false,
    includeIfNull: false,
  )


  final String? ownerId;



  @JsonKey(
    
    name: r'storageKey',
    required: false,
    includeIfNull: false,
  )


  final String? storageKey;



  @JsonKey(
    
    name: r'mimeType',
    required: false,
    includeIfNull: false,
  )


  final String? mimeType;



  @JsonKey(
    
    name: r'sizeBytes',
    required: false,
    includeIfNull: false,
  )


  final int? sizeBytes;



  @JsonKey(
    
    name: r'purpose',
    required: false,
    includeIfNull: false,
  unknownEnumValue: FilePurpose.unknownDefaultOpenApi,
  )


  final FilePurpose? purpose;



  @JsonKey(
    
    name: r'scanStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: FileScanStatus.unknownDefaultOpenApi,
  )


  final FileScanStatus? scanStatus;



  @JsonKey(
    
    name: r'scanSignature',
    required: false,
    includeIfNull: false,
  )


  final String? scanSignature;



  @JsonKey(
    
    name: r'scanAttempts',
    required: false,
    includeIfNull: false,
  )


  final int? scanAttempts;



  @JsonKey(
    
    name: r'scannedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? scannedAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is FileView &&
      other.id == id &&
      other.ownerId == ownerId &&
      other.storageKey == storageKey &&
      other.mimeType == mimeType &&
      other.sizeBytes == sizeBytes &&
      other.purpose == purpose &&
      other.scanStatus == scanStatus &&
      other.scanSignature == scanSignature &&
      other.scanAttempts == scanAttempts &&
      other.scannedAt == scannedAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        ownerId.hashCode +
        storageKey.hashCode +
        mimeType.hashCode +
        sizeBytes.hashCode +
        purpose.hashCode +
        scanStatus.hashCode +
        scanSignature.hashCode +
        scanAttempts.hashCode +
        scannedAt.hashCode +
        createdAt.hashCode;

  factory FileView.fromJson(Map<String, dynamic> json) => _$FileViewFromJson(json);

  Map<String, dynamic> toJson() => _$FileViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

