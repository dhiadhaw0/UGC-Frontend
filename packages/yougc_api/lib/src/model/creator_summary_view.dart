//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/creator_tier.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:yougc_api/src/model/verification_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'creator_summary_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorSummaryView {
  /// Returns a new [CreatorSummaryView] instance.
  CreatorSummaryView({

     this.id,

     this.displayName,

     this.username,

     this.primaryRole,

     this.secondaryRoles,

     this.location,

     this.country,

     this.budgetTier,

     this.rateMin,

     this.rateMax,

     this.currency,

     this.available,

     this.experienceYears,

     this.ratingAvg,

     this.ratingCount,

     this.tier,

     this.verificationStatus,

     this.coverUrl,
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
    
    name: r'coverUrl',
    required: false,
    includeIfNull: false,
  )


  final String? coverUrl;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorSummaryView &&
      other.id == id &&
      other.displayName == displayName &&
      other.username == username &&
      other.primaryRole == primaryRole &&
      other.secondaryRoles == secondaryRoles &&
      other.location == location &&
      other.country == country &&
      other.budgetTier == budgetTier &&
      other.rateMin == rateMin &&
      other.rateMax == rateMax &&
      other.currency == currency &&
      other.available == available &&
      other.experienceYears == experienceYears &&
      other.ratingAvg == ratingAvg &&
      other.ratingCount == ratingCount &&
      other.tier == tier &&
      other.verificationStatus == verificationStatus &&
      other.coverUrl == coverUrl;

    @override
    int get hashCode =>
        id.hashCode +
        displayName.hashCode +
        username.hashCode +
        primaryRole.hashCode +
        secondaryRoles.hashCode +
        location.hashCode +
        country.hashCode +
        budgetTier.hashCode +
        rateMin.hashCode +
        rateMax.hashCode +
        currency.hashCode +
        available.hashCode +
        experienceYears.hashCode +
        ratingAvg.hashCode +
        ratingCount.hashCode +
        tier.hashCode +
        verificationStatus.hashCode +
        coverUrl.hashCode;

  factory CreatorSummaryView.fromJson(Map<String, dynamic> json) => _$CreatorSummaryViewFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorSummaryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

