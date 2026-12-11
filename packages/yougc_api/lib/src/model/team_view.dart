//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/proposal_source.dart';
import 'package:yougc_api/src/model/team_member_view.dart';
import 'package:yougc_api/src/model/budget_tier.dart';
import 'package:yougc_api/src/model/proposal_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'team_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TeamView {
  /// Returns a new [TeamView] instance.
  TeamView({

     this.id,

     this.briefId,

     this.name,

     this.description,

     this.totalCost,

     this.currency,

     this.budgetTier,

     this.moodboardUrl,

     this.score,

     this.status,

     this.generatedBy,

     this.members,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'briefId',
    required: false,
    includeIfNull: false,
  )


  final String? briefId;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final String? description;



  @JsonKey(
    
    name: r'totalCost',
    required: false,
    includeIfNull: false,
  )


  final num? totalCost;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



  @JsonKey(
    
    name: r'budgetTier',
    required: false,
    includeIfNull: false,
  unknownEnumValue: BudgetTier.unknownDefaultOpenApi,
  )


  final BudgetTier? budgetTier;



  @JsonKey(
    
    name: r'moodboardUrl',
    required: false,
    includeIfNull: false,
  )


  final String? moodboardUrl;



  @JsonKey(
    
    name: r'score',
    required: false,
    includeIfNull: false,
  )


  final num? score;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProposalStatus.unknownDefaultOpenApi,
  )


  final ProposalStatus? status;



  @JsonKey(
    
    name: r'generatedBy',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ProposalSource.unknownDefaultOpenApi,
  )


  final ProposalSource? generatedBy;



  @JsonKey(
    
    name: r'members',
    required: false,
    includeIfNull: false,
  )


  final List<TeamMemberView>? members;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TeamView &&
      other.id == id &&
      other.briefId == briefId &&
      other.name == name &&
      other.description == description &&
      other.totalCost == totalCost &&
      other.currency == currency &&
      other.budgetTier == budgetTier &&
      other.moodboardUrl == moodboardUrl &&
      other.score == score &&
      other.status == status &&
      other.generatedBy == generatedBy &&
      other.members == members;

    @override
    int get hashCode =>
        id.hashCode +
        briefId.hashCode +
        name.hashCode +
        description.hashCode +
        totalCost.hashCode +
        currency.hashCode +
        budgetTier.hashCode +
        moodboardUrl.hashCode +
        score.hashCode +
        status.hashCode +
        generatedBy.hashCode +
        members.hashCode;

  factory TeamView.fromJson(Map<String, dynamic> json) => _$TeamViewFromJson(json);

  Map<String, dynamic> toJson() => _$TeamViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

