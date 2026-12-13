//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'setting_entry.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SettingEntry {
  /// Returns a new [SettingEntry] instance.
  SettingEntry({

     this.key,

     this.value,

     this.description,

     this.updatedAt,
  });

  @JsonKey(
    
    name: r'key',
    required: false,
    includeIfNull: false,
  )


  final String? key;



  @JsonKey(
    
    name: r'value',
    required: false,
    includeIfNull: false,
  )


  final String? value;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SettingEntry &&
      other.key == key &&
      other.value == value &&
      other.description == description &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        key.hashCode +
        value.hashCode +
        description.hashCode +
        updatedAt.hashCode;

  factory SettingEntry.fromJson(Map<String, dynamic> json) => _$SettingEntryFromJson(json);

  Map<String, dynamic> toJson() => _$SettingEntryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

