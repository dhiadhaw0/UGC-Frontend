// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_link_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnboardingLinkView _$OnboardingLinkViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OnboardingLinkView', json, ($checkedConvert) {
      final val = OnboardingLinkView(
        url: $checkedConvert('url', (v) => v as String?),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        account: $checkedConvert(
          'account',
          (v) => v == null
              ? null
              : PayoutAccountView.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$OnboardingLinkViewToJson(OnboardingLinkView instance) =>
    <String, dynamic>{
      'url': ?instance.url,
      'expiresAt': ?instance.expiresAt?.toIso8601String(),
      'account': ?instance.account?.toJson(),
    };
