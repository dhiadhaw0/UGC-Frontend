//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'offers_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OffersRequest {
  /// Returns a new [OffersRequest] instance.
  OffersRequest({

     this.campaignCreatorIds,
  });

  @JsonKey(
    
    name: r'campaignCreatorIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? campaignCreatorIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OffersRequest &&
      other.campaignCreatorIds == campaignCreatorIds;

    @override
    int get hashCode =>
        campaignCreatorIds.hashCode;

  factory OffersRequest.fromJson(Map<String, dynamic> json) => _$OffersRequestFromJson(json);

  Map<String, dynamic> toJson() => _$OffersRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

