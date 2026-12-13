//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/public_stats_money.dart';
import 'package:json_annotation/json_annotation.dart';

part 'public_stats_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublicStatsView {
  /// Returns a new [PublicStatsView] instance.
  PublicStatsView({

     this.verifiedCreators,

     this.deliveredProjects,

     this.securedFunds,
  });

  @JsonKey(
    
    name: r'verifiedCreators',
    required: false,
    includeIfNull: false,
  )


  final int? verifiedCreators;



  @JsonKey(
    
    name: r'deliveredProjects',
    required: false,
    includeIfNull: false,
  )


  final int? deliveredProjects;



  @JsonKey(
    
    name: r'securedFunds',
    required: false,
    includeIfNull: false,
  )


  final List<PublicStatsMoney>? securedFunds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublicStatsView &&
      other.verifiedCreators == verifiedCreators &&
      other.deliveredProjects == deliveredProjects &&
      other.securedFunds == securedFunds;

    @override
    int get hashCode =>
        verifiedCreators.hashCode +
        deliveredProjects.hashCode +
        securedFunds.hashCode;

  factory PublicStatsView.fromJson(Map<String, dynamic> json) => _$PublicStatsViewFromJson(json);

  Map<String, dynamic> toJson() => _$PublicStatsViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

