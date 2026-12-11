//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/connection_status.dart';
import 'package:yougc_api/src/model/social_platform.dart';
import 'package:json_annotation/json_annotation.dart';

part 'social_connection_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SocialConnectionView {
  /// Returns a new [SocialConnectionView] instance.
  SocialConnectionView({

     this.platform,

     this.status,

     this.expiresAt,

     this.lastSyncedAt,
  });

  @JsonKey(
    
    name: r'platform',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SocialPlatform.unknownDefaultOpenApi,
  )


  final SocialPlatform? platform;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ConnectionStatus.unknownDefaultOpenApi,
  )


  final ConnectionStatus? status;



  @JsonKey(
    
    name: r'expiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiresAt;



  @JsonKey(
    
    name: r'lastSyncedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastSyncedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SocialConnectionView &&
      other.platform == platform &&
      other.status == status &&
      other.expiresAt == expiresAt &&
      other.lastSyncedAt == lastSyncedAt;

    @override
    int get hashCode =>
        platform.hashCode +
        status.hashCode +
        expiresAt.hashCode +
        lastSyncedAt.hashCode;

  factory SocialConnectionView.fromJson(Map<String, dynamic> json) => _$SocialConnectionViewFromJson(json);

  Map<String, dynamic> toJson() => _$SocialConnectionViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

