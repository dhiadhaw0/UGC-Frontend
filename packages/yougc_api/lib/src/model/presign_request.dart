//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'presign_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PresignRequest {
  /// Returns a new [PresignRequest] instance.
  PresignRequest({

    required  this.contentType,

    required  this.sizeBytes,
  });

  @JsonKey(
    
    name: r'contentType',
    required: true,
    includeIfNull: false,
  )


  final String contentType;



          // minimum: 1
  @JsonKey(
    
    name: r'sizeBytes',
    required: true,
    includeIfNull: false,
  )


  final int sizeBytes;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PresignRequest &&
      other.contentType == contentType &&
      other.sizeBytes == sizeBytes;

    @override
    int get hashCode =>
        contentType.hashCode +
        sizeBytes.hashCode;

  factory PresignRequest.fromJson(Map<String, dynamic> json) => _$PresignRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PresignRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

