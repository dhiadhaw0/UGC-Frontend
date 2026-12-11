//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/notification_channel.dart';
import 'package:json_annotation/json_annotation.dart';

part 'preference_item.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PreferenceItem {
  /// Returns a new [PreferenceItem] instance.
  PreferenceItem({

    required  this.channel,

    required  this.type,

    required  this.enabled,
  });

  @JsonKey(
    
    name: r'channel',
    required: true,
    includeIfNull: false,
  unknownEnumValue: NotificationChannel.unknownDefaultOpenApi,
  )


  final NotificationChannel channel;



  @JsonKey(
    
    name: r'type',
    required: true,
    includeIfNull: false,
  )


  final String type;



  @JsonKey(
    
    name: r'enabled',
    required: true,
    includeIfNull: false,
  )


  final bool enabled;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PreferenceItem &&
      other.channel == channel &&
      other.type == type &&
      other.enabled == enabled;

    @override
    int get hashCode =>
        channel.hashCode +
        type.hashCode +
        enabled.hashCode;

  factory PreferenceItem.fromJson(Map<String, dynamic> json) => _$PreferenceItemFromJson(json);

  Map<String, dynamic> toJson() => _$PreferenceItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

