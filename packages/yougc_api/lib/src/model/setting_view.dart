//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'setting_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SettingView {
  /// Returns a new [SettingView] instance.
  SettingView({

     this.key,

     this.value,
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is SettingView &&
      other.key == key &&
      other.value == value;

    @override
    int get hashCode =>
        key.hashCode +
        value.hashCode;

  factory SettingView.fromJson(Map<String, dynamic> json) => _$SettingViewFromJson(json);

  Map<String, dynamic> toJson() => _$SettingViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

