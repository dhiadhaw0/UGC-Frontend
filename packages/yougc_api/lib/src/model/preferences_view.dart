//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/preference_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'preferences_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PreferencesView {
  /// Returns a new [PreferencesView] instance.
  PreferencesView({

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
    bool operator ==(Object other) => identical(this, other) || other is PreferencesView &&
      other.locale == locale &&
      other.items == items;

    @override
    int get hashCode =>
        locale.hashCode +
        items.hashCode;

  factory PreferencesView.fromJson(Map<String, dynamic> json) => _$PreferencesViewFromJson(json);

  Map<String, dynamic> toJson() => _$PreferencesViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

