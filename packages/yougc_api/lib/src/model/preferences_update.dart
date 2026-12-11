//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/preference_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'preferences_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PreferencesUpdate {
  /// Returns a new [PreferencesUpdate] instance.
  PreferencesUpdate({

     this.locale,

     this.items,
  });

  @JsonKey(
    
    name: r'locale',
    required: false,
    includeIfNull: false,
  )


  final String? locale;



  @JsonKey(
    
    name: r'items',
    required: false,
    includeIfNull: false,
  )


  final List<PreferenceItem>? items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PreferencesUpdate &&
      other.locale == locale &&
      other.items == items;

    @override
    int get hashCode =>
        locale.hashCode +
        items.hashCode;

  factory PreferencesUpdate.fromJson(Map<String, dynamic> json) => _$PreferencesUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$PreferencesUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

