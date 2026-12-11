//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'presigned_upload.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PresignedUpload {
  /// Returns a new [PresignedUpload] instance.
  PresignedUpload({

     this.uploadUrl,

     this.method,

     this.headers,

     this.storageKey,

     this.expiresAt,
  });

  @JsonKey(
    
    name: r'uploadUrl',
    required: false,
    includeIfNull: false,
  )


  final String? uploadUrl;



  @JsonKey(
    
    name: r'method',
    required: false,
    includeIfNull: false,
  )


  final String? method;



  @JsonKey(
    
    name: r'headers',
    required: false,
    includeIfNull: false,
  )


  final Map<String, String>? headers;



  @JsonKey(
    
    name: r'storageKey',
    required: false,
    includeIfNull: false,
  )


  final String? storageKey;



  @JsonKey(
    
    name: r'expiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PresignedUpload &&
      other.uploadUrl == uploadUrl &&
      other.method == method &&
      other.headers == headers &&
      other.storageKey == storageKey &&
      other.expiresAt == expiresAt;

    @override
    int get hashCode =>
        uploadUrl.hashCode +
        method.hashCode +
        headers.hashCode +
        storageKey.hashCode +
        expiresAt.hashCode;

  factory PresignedUpload.fromJson(Map<String, dynamic> json) => _$PresignedUploadFromJson(json);

  Map<String, dynamic> toJson() => _$PresignedUploadToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

