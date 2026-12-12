//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/usage_scope.dart';
import 'package:json_annotation/json_annotation.dart';

part 'contract_terms.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractTerms {
  /// Returns a new [ContractTerms] instance.
  ContractTerms({

    required  this.usageScopes,

     this.territoryCodes,

     this.perpetual,

     this.usageMonths,

    required  this.exclusivityMonths,

     this.exclusivityNote,
  });

  @JsonKey(
    
    name: r'usageScopes',
    required: true,
    includeIfNull: false,
  )


  final List<UsageScope> usageScopes;



  @JsonKey(
    
    name: r'territoryCodes',
    required: false,
    includeIfNull: false,
  )


  final List<String>? territoryCodes;



  @JsonKey(
    
    name: r'perpetual',
    required: false,
    includeIfNull: false,
  )


  final bool? perpetual;



          // minimum: 1
          // maximum: 600
  @JsonKey(
    
    name: r'usageMonths',
    required: false,
    includeIfNull: false,
  )


  final int? usageMonths;



          // minimum: 0
          // maximum: 120
  @JsonKey(
    
    name: r'exclusivityMonths',
    required: true,
    includeIfNull: false,
  )


  final int exclusivityMonths;



  @JsonKey(
    
    name: r'exclusivityNote',
    required: false,
    includeIfNull: false,
  )


  final String? exclusivityNote;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractTerms &&
      other.usageScopes == usageScopes &&
      other.territoryCodes == territoryCodes &&
      other.perpetual == perpetual &&
      other.usageMonths == usageMonths &&
      other.exclusivityMonths == exclusivityMonths &&
      other.exclusivityNote == exclusivityNote;

    @override
    int get hashCode =>
        usageScopes.hashCode +
        territoryCodes.hashCode +
        perpetual.hashCode +
        usageMonths.hashCode +
        exclusivityMonths.hashCode +
        exclusivityNote.hashCode;

  factory ContractTerms.fromJson(Map<String, dynamic> json) => _$ContractTermsFromJson(json);

  Map<String, dynamic> toJson() => _$ContractTermsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

