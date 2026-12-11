//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/agency_share_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'agency_shares_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AgencySharesRequest {
  /// Returns a new [AgencySharesRequest] instance.
  AgencySharesRequest({

    required  this.shares,
  });

  @JsonKey(
    
    name: r'shares',
    required: true,
    includeIfNull: false,
  )


  final List<AgencyShareRequest> shares;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AgencySharesRequest &&
      other.shares == shares;

    @override
    int get hashCode =>
        shares.hashCode;

  factory AgencySharesRequest.fromJson(Map<String, dynamic> json) => _$AgencySharesRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AgencySharesRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

