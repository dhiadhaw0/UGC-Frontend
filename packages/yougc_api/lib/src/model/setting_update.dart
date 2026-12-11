//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'setting_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SettingUpdate {
  /// Returns a new [SettingUpdate] instance.
  SettingUpdate({

    required  this.value,
  });

  @JsonKey(
    
    name: r'value',
    required: true,
    includeIfNull: false,
  )


  final String value;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SettingUpdate &&
      other.value == value;

    @override
    int get hashCode =>
        value.hashCode;

  factory SettingUpdate.fromJson(Map<String, dynamic> json) => _$SettingUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$SettingUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

