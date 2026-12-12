//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/payout_mode.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payout_mode_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PayoutModeRequest {
  /// Returns a new [PayoutModeRequest] instance.
  PayoutModeRequest({

    required  this.mode,
  });

  @JsonKey(
    
    name: r'mode',
    required: true,
    includeIfNull: false,
  unknownEnumValue: PayoutMode.unknownDefaultOpenApi,
  )


  final PayoutMode mode;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PayoutModeRequest &&
      other.mode == mode;

    @override
    int get hashCode =>
        mode.hashCode;

  factory PayoutModeRequest.fromJson(Map<String, dynamic> json) => _$PayoutModeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutModeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

