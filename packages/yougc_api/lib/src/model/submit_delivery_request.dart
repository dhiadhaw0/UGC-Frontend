//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/delivery_file_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'submit_delivery_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SubmitDeliveryRequest {
  /// Returns a new [SubmitDeliveryRequest] instance.
  SubmitDeliveryRequest({

    required  this.files,
  });

  @JsonKey(
    
    name: r'files',
    required: true,
    includeIfNull: false,
  )


  final List<DeliveryFileRequest> files;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SubmitDeliveryRequest &&
      other.files == files;

    @override
    int get hashCode =>
        files.hashCode;

  factory SubmitDeliveryRequest.fromJson(Map<String, dynamic> json) => _$SubmitDeliveryRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitDeliveryRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

