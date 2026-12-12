//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/onboarding_step_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'onboarding_checklist.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OnboardingChecklist {
  /// Returns a new [OnboardingChecklist] instance.
  OnboardingChecklist({

     this.steps,

     this.doneCount,

     this.totalCount,

     this.complete,
  });

  @JsonKey(
    
    name: r'steps',
    required: false,
    includeIfNull: false,
  )


  final List<OnboardingStepView>? steps;



  @JsonKey(
    
    name: r'doneCount',
    required: false,
    includeIfNull: false,
  )


  final int? doneCount;



  @JsonKey(
    
    name: r'totalCount',
    required: false,
    includeIfNull: false,
  )


  final int? totalCount;



  @JsonKey(
    
    name: r'complete',
    required: false,
    includeIfNull: false,
  )


  final bool? complete;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OnboardingChecklist &&
      other.steps == steps &&
      other.doneCount == doneCount &&
      other.totalCount == totalCount &&
      other.complete == complete;

    @override
    int get hashCode =>
        steps.hashCode +
        doneCount.hashCode +
        totalCount.hashCode +
        complete.hashCode;

  factory OnboardingChecklist.fromJson(Map<String, dynamic> json) => _$OnboardingChecklistFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingChecklistToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

