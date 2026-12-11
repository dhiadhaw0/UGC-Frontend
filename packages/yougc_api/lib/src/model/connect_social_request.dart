//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'connect_social_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ConnectSocialRequest {
  /// Returns a new [ConnectSocialRequest] instance.
  ConnectSocialRequest({

    required  this.accessToken,

     this.refreshToken,

     this.expiresInSeconds,
  });

  @JsonKey(
    
    name: r'accessToken',
    required: true,
    includeIfNull: false,
  )


  final String accessToken;



  @JsonKey(
    
    name: r'refreshToken',
    required: false,
    includeIfNull: false,
  )


  final String? refreshToken;



          // minimum: 1
  @JsonKey(
    
    name: r'expiresInSeconds',
    required: false,
    includeIfNull: false,
  )


  final int? expiresInSeconds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ConnectSocialRequest &&
      other.accessToken == accessToken &&
      other.refreshToken == refreshToken &&
      other.expiresInSeconds == expiresInSeconds;

    @override
    int get hashCode =>
        accessToken.hashCode +
        refreshToken.hashCode +
        expiresInSeconds.hashCode;

  factory ConnectSocialRequest.fromJson(Map<String, dynamic> json) => _$ConnectSocialRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ConnectSocialRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

