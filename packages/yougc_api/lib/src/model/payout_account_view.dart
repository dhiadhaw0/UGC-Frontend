//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/payout_onboarding_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'payout_account_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PayoutAccountView {
  /// Returns a new [PayoutAccountView] instance.
  PayoutAccountView({

     this.onboardingStatus,

     this.chargesEnabled,

     this.payoutsEnabled,

     this.detailsSubmitted,
  });

  @JsonKey(
    
    name: r'onboardingStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: PayoutOnboardingStatus.unknownDefaultOpenApi,
  )


  final PayoutOnboardingStatus? onboardingStatus;



  @JsonKey(
    
    name: r'chargesEnabled',
    required: false,
    includeIfNull: false,
  )


  final bool? chargesEnabled;



  @JsonKey(
    
    name: r'payoutsEnabled',
    required: false,
    includeIfNull: false,
  )


  final bool? payoutsEnabled;



  @JsonKey(
    
    name: r'detailsSubmitted',
    required: false,
    includeIfNull: false,
  )


  final bool? detailsSubmitted;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PayoutAccountView &&
      other.onboardingStatus == onboardingStatus &&
      other.chargesEnabled == chargesEnabled &&
      other.payoutsEnabled == payoutsEnabled &&
      other.detailsSubmitted == detailsSubmitted;

    @override
    int get hashCode =>
        onboardingStatus.hashCode +
        chargesEnabled.hashCode +
        payoutsEnabled.hashCode +
        detailsSubmitted.hashCode;

  factory PayoutAccountView.fromJson(Map<String, dynamic> json) => _$PayoutAccountViewFromJson(json);

  Map<String, dynamic> toJson() => _$PayoutAccountViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

