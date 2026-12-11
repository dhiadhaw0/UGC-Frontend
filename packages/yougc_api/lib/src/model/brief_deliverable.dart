//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/social_platform.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brief_deliverable.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BriefDeliverable {
  /// Returns a new [BriefDeliverable] instance.
  BriefDeliverable({

    required  this.format,

     this.count,

     this.durationSeconds,

     this.platform,
  });

  @JsonKey(
    
    name: r'format',
    required: true,
    includeIfNull: false,
  )


  final String format;



          // minimum: 1
  @JsonKey(
    
    name: r'count',
    required: false,
    includeIfNull: false,
  )


  final int? count;



          // minimum: 1
  @JsonKey(
    
    name: r'durationSeconds',
    required: false,
    includeIfNull: false,
  )


  final int? durationSeconds;



  @JsonKey(
    
    name: r'platform',
    required: false,
    includeIfNull: false,
  unknownEnumValue: SocialPlatform.unknownDefaultOpenApi,
  )


  final SocialPlatform? platform;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BriefDeliverable &&
      other.format == format &&
      other.count == count &&
      other.durationSeconds == durationSeconds &&
      other.platform == platform;

    @override
    int get hashCode =>
        format.hashCode +
        count.hashCode +
        durationSeconds.hashCode +
        platform.hashCode;

  factory BriefDeliverable.fromJson(Map<String, dynamic> json) => _$BriefDeliverableFromJson(json);

  Map<String, dynamic> toJson() => _$BriefDeliverableToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

