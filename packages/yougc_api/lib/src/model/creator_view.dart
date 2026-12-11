//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/portfolio_item_view.dart';
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/creator_tier.dart';
import 'package:yougc_api/src/model/availability_view.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:yougc_api/src/model/verification_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'creator_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorView {
  /// Returns a new [CreatorView] instance.
  CreatorView({

     this.id,

     this.displayName,

     this.username,

     this.bio,

     this.primaryRole,

     this.secondaryRoles,

     this.location,

     this.country,

     this.budgetTier,

     this.rateMin,

     this.rateMax,

     this.currency,

     this.available,

     this.portfolioUrl,

     this.experienceYears,

     this.ratingAvg,

     this.ratingCount,

     this.tier,

     this.verificationStatus,

     this.portfolio,

     this.availability,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'displayName',
    required: false,
    includeIfNull: false,
  )


  final String? displayName;



  @JsonKey(
    
    name: r'username',
    required: false,
    includeIfNull: false,
  )


  final String? username;



  @JsonKey(
    
    name: r'bio',
    required: false,
    includeIfNull: false,
  )


  final String? bio;



  @JsonKey(
    
    name: r'primaryRole',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole? primaryRole;



  @JsonKey(
    
    name: r'secondaryRoles',
    required: false,
    includeIfNull: false,
  )


  final List<CreativeRole>? secondaryRoles;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final String? location;



  @JsonKey(
    
    name: r'country',
    required: false,
    includeIfNull: false,
  )


  final String? country;



  @JsonKey(
    
    name: r'budgetTier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BudgetTier.unknownDefaultOpenApi,
  )


  final BudgetTier? budgetTier;



  @JsonKey(
    
    name: r'rateMin',
    required: false,
    includeIfNull: false,
  )


  final num? rateMin;



  @JsonKey(
    
    name: r'rateMax',
    required: false,
    includeIfNull: false,
  )


  final num? rateMax;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'available',
    required: false,
    includeIfNull: false,
  )


  final bool? available;



  @JsonKey(
    
    name: r'portfolioUrl',
    required: false,
    includeIfNull: false,
  )


  final String? portfolioUrl;



  @JsonKey(
    
    name: r'experienceYears',
    required: false,
    includeIfNull: false,
  )


  final int? experienceYears;



  @JsonKey(
    
    name: r'ratingAvg',
    required: false,
    includeIfNull: false,
  )


  final num? ratingAvg;



  @JsonKey(
    
    name: r'ratingCount',
    required: false,
    includeIfNull: false,
  )


  final int? ratingCount;



  @JsonKey(
    
    name: r'tier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: CreatorTier.unknownDefaultOpenApi,
  )


  final CreatorTier? tier;



  @JsonKey(
    
    name: r'verificationStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: VerificationStatus.unknownDefaultOpenApi,
  )


  final VerificationStatus? verificationStatus;



  @JsonKey(
    
    name: r'portfolio',
    required: false,
    includeIfNull: false,
  )


  final List<PortfolioItemView>? portfolio;



  @JsonKey(
    
    name: r'availability',
    required: false,
    includeIfNull: false,
  )


  final List<AvailabilityView>? availability;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorView &&
      other.id == id &&
      other.displayName == displayName &&
      other.username == username &&
      other.bio == bio &&
      other.primaryRole == primaryRole &&
      other.secondaryRoles == secondaryRoles &&
      other.location == location &&
      other.country == country &&
      other.budgetTier == budgetTier &&
      other.rateMin == rateMin &&
      other.rateMax == rateMax &&
      other.currency == currency &&
      other.available == available &&
      other.portfolioUrl == portfolioUrl &&
      other.experienceYears == experienceYears &&
      other.ratingAvg == ratingAvg &&
      other.ratingCount == ratingCount &&
      other.tier == tier &&
      other.verificationStatus == verificationStatus &&
      other.portfolio == portfolio &&
      other.availability == availability;

    @override
    int get hashCode =>
        id.hashCode +
        displayName.hashCode +
        username.hashCode +
        bio.hashCode +
        primaryRole.hashCode +
        secondaryRoles.hashCode +
        location.hashCode +
        country.hashCode +
        budgetTier.hashCode +
        rateMin.hashCode +
        rateMax.hashCode +
        currency.hashCode +
        available.hashCode +
        portfolioUrl.hashCode +
        experienceYears.hashCode +
        ratingAvg.hashCode +
        ratingCount.hashCode +
        tier.hashCode +
        verificationStatus.hashCode +
        portfolio.hashCode +
        availability.hashCode;

  factory CreatorView.fromJson(Map<String, dynamic> json) => _$CreatorViewFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

