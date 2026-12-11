//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/deliverable_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ugc_deliverable_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UgcDeliverableRequest {
  /// Returns a new [UgcDeliverableRequest] instance.
  UgcDeliverableRequest({

    required  this.storageKey,

    required  this.type,
  });

  @JsonKey(
    
    name: r'storageKey',
    required: true,
    includeIfNull: false,
  )


  final String storageKey;



  @JsonKey(
    
    name: r'type',
    required: true,
    includeIfNull: false,
  unknownEnumValue: DeliverableType.unknownDefaultOpenApi,
  )


  final DeliverableType type;





    @override
    bool operator ==(Object other) => identical(this, other) || other is UgcDeliverableRequest &&
      other.storageKey == storageKey &&
      other.type == type;

    @override
    int get hashCode =>
        storageKey.hashCode +
        type.hashCode;

  factory UgcDeliverableRequest.fromJson(Map<String, dynamic> json) => _$UgcDeliverableRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UgcDeliverableRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

