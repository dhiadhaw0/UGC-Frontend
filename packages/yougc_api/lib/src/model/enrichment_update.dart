//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/sector.dart';
import 'package:json_annotation/json_annotation.dart';

part 'enrichment_update.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EnrichmentUpdate {
  /// Returns a new [EnrichmentUpdate] instance.
  EnrichmentUpdate({

     this.skills,

     this.languages,

     this.sectors,

     this.introVideoUrl,

     this.turnaroundDays,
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



          // minimum: 1
          // maximum: 365
  @JsonKey(
    
    name: r'turnaroundDays',
    required: false,
    includeIfNull: false,
  )


  final int? turnaroundDays;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EnrichmentUpdate &&
      other.skills == skills &&
      other.languages == languages &&
      other.sectors == sectors &&
      other.introVideoUrl == introVideoUrl &&
      other.turnaroundDays == turnaroundDays;

    @override
    int get hashCode =>
        skills.hashCode +
        languages.hashCode +
        sectors.hashCode +
        introVideoUrl.hashCode +
        turnaroundDays.hashCode;

  factory EnrichmentUpdate.fromJson(Map<String, dynamic> json) => _$EnrichmentUpdateFromJson(json);

  Map<String, dynamic> toJson() => _$EnrichmentUpdateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

