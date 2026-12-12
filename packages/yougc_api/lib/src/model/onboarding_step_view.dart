//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/onboarding_step.dart';
import 'package:json_annotation/json_annotation.dart';

part 'onboarding_step_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OnboardingStepView {
  /// Returns a new [OnboardingStepView] instance.
  OnboardingStepView({

     this.step,

     this.done,
  });

  @JsonKey(
    
    name: r'step',
    required: false,
    includeIfNull: false,
  unknownEnumValue: OnboardingStep.unknownDefaultOpenApi,
  )


  final OnboardingStep? step;



  @JsonKey(
    
    name: r'done',
    required: false,
    includeIfNull: false,
  )


  final bool? done;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OnboardingStepView &&
      other.step == step &&
      other.done == done;

    @override
    int get hashCode =>
        step.hashCode +
        done.hashCode;

  factory OnboardingStepView.fromJson(Map<String, dynamic> json) => _$OnboardingStepViewFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingStepViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

