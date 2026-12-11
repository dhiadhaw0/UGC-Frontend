//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:json_annotation/json_annotation.dart';

part 'creator_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorUpdate {
  /// Returns a new [CreatorUpdate] instance.
  CreatorUpdate({

    required  this.displayName,

    required  this.username,

     this.bio,

    required  this.primaryRole,

     this.secondaryRoles,

     this.location,

     this.country,

     this.budgetTier,

     this.rateMin,

     this.rateMax,

     this.currency,

    required  this.available,

     this.portfolioUrl,

     this.experienceYears,
  });

  @JsonKey(
    
    name: r'displayName',
    required: true,
    includeIfNull: false,
  )


  final String displayName;



  @JsonKey(
    
    name: r'username',
    required: true,
    includeIfNull: false,
  )


  final String username;



  @JsonKey(
    
    name: r'bio',
    required: false,
    includeIfNull: false,
  )


  final String? bio;



  @JsonKey(
    
    name: r'primaryRole',
    required: true,
    includeIfNull: false,
  unknownEnumValue: CreativeRole.unknownDefaultOpenApi,
  )


  final CreativeRole primaryRole;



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
    required: true,
    includeIfNull: false,
  )


  final bool available;



  @JsonKey(
    
    name: r'portfolioUrl',
    required: false,
    includeIfNull: false,
  )


  final String? portfolioUrl;



          // minimum: 0
          // maximum: 80
  @JsonKey(
    
    name: r'experienceYears',
    required: false,
    includeIfNull: false,
  )


  final int? experienceYears;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorUpdate &&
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
      other.experienceYears == experienceYears;

    @override
    int get hashCode =>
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
        experienceYears.hashCode;

  factory CreatorUpdate.fromJson(Map<String, dynamic> json) => _$CreatorUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

