//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/creative_role.dart';
import 'package:yougc_api/src/model/verification_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_creator_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminCreatorView {
  /// Returns a new [AdminCreatorView] instance.
  AdminCreatorView({

     this.id,

     this.userId,

     this.displayName,

     this.username,

     this.primaryRole,

     this.country,

     this.budgetTier,

     this.rateMin,

     this.rateMax,

     this.currency,

     this.verificationStatus,

     this.withholdingExempt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'userId',
    required: false,
    includeIfNull: false,
  )


  final String? userId;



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
    
    name: r'verificationStatus',
    required: false,
    includeIfNull: false,
  unknownEnumValue: VerificationStatus.unknownDefaultOpenApi,
  )


  final VerificationStatus? verificationStatus;



  @JsonKey(
    
    name: r'withholdingExempt',
    required: false,
    includeIfNull: false,
  )


  final bool? withholdingExempt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminCreatorView &&
      other.id == id &&
      other.userId == userId &&
      other.displayName == displayName &&
      other.username == username &&
      other.primaryRole == primaryRole &&
      other.country == country &&
      other.budgetTier == budgetTier &&
      other.rateMin == rateMin &&
      other.rateMax == rateMax &&
      other.currency == currency &&
      other.verificationStatus == verificationStatus &&
      other.withholdingExempt == withholdingExempt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        userId.hashCode +
        displayName.hashCode +
        username.hashCode +
        primaryRole.hashCode +
        country.hashCode +
        budgetTier.hashCode +
        rateMin.hashCode +
        rateMax.hashCode +
        currency.hashCode +
        verificationStatus.hashCode +
        withholdingExempt.hashCode +
        createdAt.hashCode;

  factory AdminCreatorView.fromJson(Map<String, dynamic> json) => _$AdminCreatorViewFromJson(json);

  Map<String, dynamic> toJson() => _$AdminCreatorViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

