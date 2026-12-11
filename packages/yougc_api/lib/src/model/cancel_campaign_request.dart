//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'cancel_campaign_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CancelCampaignRequest {
  /// Returns a new [CancelCampaignRequest] instance.
  CancelCampaignRequest({

     this.reason,
  });

  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CancelCampaignRequest &&
      other.reason == reason;

    @override
    int get hashCode =>
        reason.hashCode;

  factory CancelCampaignRequest.fromJson(Map<String, dynamic> json) => _$CancelCampaignRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CancelCampaignRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

