//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/shortlist_entry.dart';
import 'package:json_annotation/json_annotation.dart';

part 'shortlist_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ShortlistView {
  /// Returns a new [ShortlistView] instance.
  ShortlistView({

     this.campaignId,

     this.expectedCreators,

     this.entries,

     this.totalPriceOfTop,

     this.scoredBy,

     this.modelVersion,
  });

  @JsonKey(
    
    name: r'campaignId',
    required: false,
    includeIfNull: false,
  )


  final String? campaignId;



  @JsonKey(
    
    name: r'expectedCreators',
    required: false,
    includeIfNull: false,
  )


  final int? expectedCreators;



  @JsonKey(
    
    name: r'entries',
    required: false,
    includeIfNull: false,
  )


  final List<ShortlistEntry>? entries;



  @JsonKey(
    
    name: r'totalPriceOfTop',
    required: false,
    includeIfNull: false,
  )


  final num? totalPriceOfTop;



  @JsonKey(
    
    name: r'scoredBy',
    required: false,
    includeIfNull: false,
  )


  final String? scoredBy;



  @JsonKey(
    
    name: r'modelVersion',
    required: false,
    includeIfNull: false,
  )


  final String? modelVersion;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ShortlistView &&
      other.campaignId == campaignId &&
      other.expectedCreators == expectedCreators &&
      other.entries == entries &&
      other.totalPriceOfTop == totalPriceOfTop &&
      other.scoredBy == scoredBy &&
      other.modelVersion == modelVersion;

    @override
    int get hashCode =>
        campaignId.hashCode +
        expectedCreators.hashCode +
        entries.hashCode +
        totalPriceOfTop.hashCode +
        scoredBy.hashCode +
        modelVersion.hashCode;

  factory ShortlistView.fromJson(Map<String, dynamic> json) => _$ShortlistViewFromJson(json);

  Map<String, dynamic> toJson() => _$ShortlistViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

