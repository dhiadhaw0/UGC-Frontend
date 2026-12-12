//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/sector.dart';
import 'package:yougc_api/src/model/case_study_view.dart';
import 'package:yougc_api/src/model/certification_view.dart';
import 'package:yougc_api/src/model/creator_badge.dart';
import 'package:yougc_api/src/model/creator_stats_view.dart';
import 'package:json_annotation/json_annotation.dart';

part 'creator_enrichment_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class CreatorEnrichmentView {
  /// Returns a new [CreatorEnrichmentView] instance.
  CreatorEnrichmentView({

     this.skills,

     this.languages,

     this.sectors,

     this.introVideoUrl,

     this.turnaroundDays,

     this.certifications,

     this.caseStudies,

     this.stats,

     this.badges,
  });

  @JsonKey(
    
    name: r'skills',
    required: false,
    includeIfNull: false,
  )


  final List<String>? skills;



  @JsonKey(
    
    name: r'languages',
    required: false,
    includeIfNull: false,
  )


  final List<String>? languages;



  @JsonKey(
    
    name: r'sectors',
    required: false,
    includeIfNull: false,
  )


  final List<Sector>? sectors;



  @JsonKey(
    
    name: r'introVideoUrl',
    required: false,
    includeIfNull: false,
  )


  final String? introVideoUrl;



  @JsonKey(
    
    name: r'turnaroundDays',
    required: false,
    includeIfNull: false,
  )


  final int? turnaroundDays;



  @JsonKey(
    
    name: r'certifications',
    required: false,
    includeIfNull: false,
  )


  final List<CertificationView>? certifications;



  @JsonKey(
    
    name: r'caseStudies',
    required: false,
    includeIfNull: false,
  )


  final List<CaseStudyView>? caseStudies;



  @JsonKey(
    
    name: r'stats',
    required: false,
    includeIfNull: false,
  )


  final CreatorStatsView? stats;



  @JsonKey(
    
    name: r'badges',
    required: false,
    includeIfNull: false,
  )


  final List<CreatorBadge>? badges;





    @override
    bool operator ==(Object other) => identical(this, other) || other is CreatorEnrichmentView &&
      other.skills == skills &&
      other.languages == languages &&
      other.sectors == sectors &&
      other.introVideoUrl == introVideoUrl &&
      other.turnaroundDays == turnaroundDays &&
      other.certifications == certifications &&
      other.caseStudies == caseStudies &&
      other.stats == stats &&
      other.badges == badges;

    @override
    int get hashCode =>
        skills.hashCode +
        languages.hashCode +
        sectors.hashCode +
        introVideoUrl.hashCode +
        turnaroundDays.hashCode +
        certifications.hashCode +
        caseStudies.hashCode +
        stats.hashCode +
        badges.hashCode;

  factory CreatorEnrichmentView.fromJson(Map<String, dynamic> json) => _$CreatorEnrichmentViewFromJson(json);

  Map<String, dynamic> toJson() => _$CreatorEnrichmentViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

