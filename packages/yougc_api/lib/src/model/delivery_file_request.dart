//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/deliverable_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'delivery_file_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DeliveryFileRequest {
  /// Returns a new [DeliveryFileRequest] instance.
  DeliveryFileRequest({

    required  this.storageKey,

    required  this.fileType,
  });

  @JsonKey(
    
    name: r'storageKey',
    required: true,
    includeIfNull: false,
  )


  final String storageKey;



  @JsonKey(
    
    name: r'fileType',
    required: true,
    includeIfNull: false,
  unknownEnumValue: DeliverableType.unknownDefaultOpenApi,
  )


  final DeliverableType fileType;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DeliveryFileRequest &&
      other.storageKey == storageKey &&
      other.fileType == fileType;

    @override
    int get hashCode =>
        storageKey.hashCode +
        fileType.hashCode;

  factory DeliveryFileRequest.fromJson(Map<String, dynamic> json) => _$DeliveryFileRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryFileRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

