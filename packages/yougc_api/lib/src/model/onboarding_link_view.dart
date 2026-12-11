//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/payout_account_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'onboarding_link_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class OnboardingLinkView {
  /// Returns a new [OnboardingLinkView] instance.
  OnboardingLinkView({

     this.url,

     this.expiresAt,

     this.account,
  });

  @JsonKey(
    
    name: r'url',
    required: false,
    includeIfNull: false,
  )


  final String? url;



  @JsonKey(
    
    name: r'expiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiresAt;



  @JsonKey(
    
    name: r'account',
    required: false,
    includeIfNull: false,
  )


  final PayoutAccountView? account;





    @override
    bool operator ==(Object other) => identical(this, other) || other is OnboardingLinkView &&
      other.url == url &&
      other.expiresAt == expiresAt &&
      other.account == account;

    @override
    int get hashCode =>
        url.hashCode +
        expiresAt.hashCode +
        account.hashCode;

  factory OnboardingLinkView.fromJson(Map<String, dynamic> json) => _$OnboardingLinkViewFromJson(json);

  Map<String, dynamic> toJson() => _$OnboardingLinkViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

