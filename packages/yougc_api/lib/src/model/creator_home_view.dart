//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'creator_home_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorHomeView {
  /// Returns a new [CreatorHomeView] instance.
  CreatorHomeView({

     this.profileViewsLast7Days,

     this.estimatedValidationDays,
  });

  @JsonKey(
    
    name: r'profileViewsLast7Days',
    required: false,
    includeIfNull: false,
  )


  final int? profileViewsLast7Days;



  @JsonKey(
    
    name: r'estimatedValidationDays',
    required: false,
    includeIfNull: false,
  )


  final int? estimatedValidationDays;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorHomeView &&
      other.profileViewsLast7Days == profileViewsLast7Days &&
      other.estimatedValidationDays == estimatedValidationDays;

    @override
    int get hashCode =>
        profileViewsLast7Days.hashCode +
        estimatedValidationDays.hashCode;

  factory CreatorHomeView.fromJson(Map<String, dynamic> json) => _$CreatorHomeViewFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorHomeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

